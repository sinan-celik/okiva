#!/usr/bin/env python3
"""Independent OKIVA level solver. No third-party dependencies.

Mirror of PuzzleGame collision and action rules including synchronized pairs.
Usage: python3 tool/solve_chain_levels.py assets/levels/pack_001.json
Exit 0 if all solved; 1 if unsolvable/invalid; 2 if inconclusive.
"""
import argparse
import json
import math
import sys
from functools import lru_cache
from pathlib import Path

CLEARANCE = 0.22


def sub(a, b): return (a[0]-b[0], a[1]-b[1])
def add(a, b): return (a[0]+b[0], a[1]+b[1])
def mul(a, t): return (a[0]*t, a[1]*t)
def dot(a, b): return a[0]*b[0]+a[1]*b[1]
def cross(a, b): return a[0]*b[1]-a[1]*b[0]


def point_distance(p, a, b):
    v = sub(b, a)
    denom = dot(v, v)
    if denom < 1e-12: return math.sqrt(dot(sub(p,a), sub(p,a)))
    t = max(0., min(1., dot(sub(p,a), v)/denom))
    d = sub(p, add(a, mul(v,t)))
    return math.sqrt(dot(d,d))


def touches(a,b,c,d):
    r, s = sub(b,a), sub(d,c)
    denominator = cross(r,s)
    if abs(denominator) > 1e-10:
        t, u = cross(sub(c,a),s)/denominator, cross(sub(c,a),r)/denominator
        if 0 <= t <= 1 and 0 <= u <= 1: return True
    distance = min(point_distance(a,c,d),point_distance(b,c,d),point_distance(c,a,b),point_distance(d,a,b))
    return distance < CLEARANCE - 1e-8


def segment(p):
    a = (p['x'],p['y'])
    b = (p['x']+p['dx']*(p['length']-1),p['y']+p['dy']*(p['length']-1))
    return a,b


def blocked_by_arrow(p, q, size):
    tail, head = segment(p)
    c,d = segment(q)
    return touches(tail, add(head, mul((p['dx'],p['dy']),size+p['length']+2)),c,d)


def blocked_by_stone(p, stone, size):
    _, head = segment(p)
    direction = (p['dx'],p['dy'])
    delta = sub(stone,head)
    if dot(delta,direction) <= 0: return False
    return point_distance(stone,head,add(head,mul(direction,size*2))) < CLEARANCE


def reversed_piece(p):
    x,y = segment(p)[1]
    return dict(p,x=x,y=y,dx=-p['dx'],dy=-p['dy'])


class LevelError(ValueError): pass
class BudgetExceeded(RuntimeError): pass


def solve(level, max_states=200000):
    pieces = level['pieces']
    size = level['size']
    ids = [p['id'] for p in pieces]
    if len(ids) != len(set(ids)): raise LevelError('duplicate arrow id')
    by_id = {p['id']:p for p in pieces}
    index = {id_:i for i,id_ in enumerate(ids)}
    mechanics = level.get('mechanics') or {}
    groups = [tuple(g) for g in mechanics.get('chainGroups',[])]
    legacy = {int(k):v for k,v in mechanics.get('linkedArrows',{}).items()}
    used=set()
    for g in groups:
        if len(g)!=2 or g[0]==g[1] or any(x not in index or x in used for x in g):
            raise LevelError('invalid synchronized chain group')
        if any(x in legacy or x in legacy.values() for x in g):
            raise LevelError('chain group overlaps legacy dependency')
        used.update(g)
    if any(x not in index or y not in index for x,y in legacy.items()):
        raise LevelError('invalid legacy link')
    frozen=set(mechanics.get('frozenArrows',[]))
    rotatable=set(mechanics.get('rotatableArrows',[]))
    if not frozen.issubset(index) or not rotatable.issubset(index):
        raise LevelError('unknown frozen or rotating arrow')
    stones=[tuple(x) for x in mechanics.get('stones',[])]
    breakables=[tuple(x) for x in mechanics.get('breakableStones',[])]
    if len(set(stones+breakables))!=len(stones+breakables):
        raise LevelError('duplicate stone')
    for p in pieces:
        if p['length'] < 2 or p['length'] > 8 or max(abs(p['dx']),abs(p['dy'])) > 1 or not (p['dx'] or p['dy']):
            raise LevelError('invalid arrow geometry')
        for t in range(p['length']):
            x,y=p['x']+t*p['dx'],p['y']+t*p['dy']
            if not (0<=x<size and 0<=y<size): raise LevelError('arrow outside board')
    occupied={(p['x']+t*p['dx'],p['y']+t*p['dy']) for p in pieces for t in range(p['length'])}
    if any(not (0<=x<size and 0<=y<size) or (x,y) in occupied for x,y in stones+breakables):
        raise LevelError('invalid stone position')
    for i,p in enumerate(pieces):
        for q in pieces[i+1:]:
            if touches(*segment(p),*segment(q)): raise LevelError('overlapping arrows')
    key,lock=mechanics.get('keyArrow'),mechanics.get('lockedArrow')
    group_for={id_:g for g in groups for id_ in g}
    full=(1<<len(ids))-1
    visited=0
    active=set()

    @lru_cache(maxsize=None)
    def search(remaining,thawed,cracked,destroyed,rotated):
        nonlocal visited
        visited+=1
        if visited>max_states: raise BudgetExceeded()
        if remaining==0: return ()
        state=(remaining,thawed,cracked,destroyed,rotated)
        if state in active: return None
        active.add(state)
        try:
            return explore(remaining,thawed,cracked,destroyed,rotated)
        finally:
            active.remove(state)

    def explore(remaining,thawed,cracked,destroyed,rotated):
        current={id_:reversed_piece(p) if rotated & (1<<index[id_]) else p
                 for id_,p in by_id.items() if remaining & (1<<index[id_])}
        def present(id_): return id_ in current
        def can_exit(id_,moving):
            if not present(id_) or (id_ in frozen and not (thawed & (1<<index[id_]))): return False
            if id_==lock and present(key): return False
            if present(legacy.get(id_)): return False
            p=current[id_]
            if any(blocked_by_stone(p,s,size) for s in stones): return False
            if any(not (destroyed & (1<<i)) and blocked_by_stone(p,s,size) for i,s in enumerate(breakables)):
                return False
            return not any(qid not in moving and blocked_by_arrow(p,q,size) for qid,q in current.items())
        for id_ in current:
            if id_ in frozen and not (thawed & (1<<index[id_])):
                answer=search(remaining,thawed | (1<<index[id_]),cracked,destroyed,rotated)
                if answer is not None: return (('thaw',id_),)+answer
        for i,s in enumerate(breakables):
            bit=1<<i
            if destroyed & bit: continue
            if cracked & bit:
                answer=search(remaining,thawed,cracked,destroyed|bit,rotated)
            else:
                answer=search(remaining,thawed,cracked|bit,destroyed,rotated)
            if answer is not None: return (('break',i),)+answer
        for id_ in current:
            g=group_for.get(id_,(id_,))
            if id_!=g[0]: continue
            moving=set(g)
            if all(can_exit(x,moving) for x in g):
                mask=sum(1<<index[x] for x in g)
                answer=search(remaining & ~mask,thawed & ~mask,cracked,destroyed,rotated & ~mask)
                if answer is not None: return (('move',*g),)+answer
        # UI rotates only when blocked; a second rotation back is a redundant cycle.
        for id_ in current:
            if id_ in rotatable and not (id_ in frozen and not (thawed & (1<<index[id_]))) and not all(can_exit(x,set(group_for.get(id_,(id_,)))) for x in group_for.get(id_,(id_,))):
                bit=1<<index[id_]
                answer=search(remaining,thawed,cracked,destroyed,rotated ^ bit)
                if answer is not None: return (('rotate',id_),)+answer
        return None
    try:
        answer=search(full,0,0,0,0)
    except BudgetExceeded:
        return {'status':'timeout','states':visited,'steps':None}
    return {'status':'solved' if answer is not None else 'unsolvable',
            'states':visited,'steps':[list(x) for x in answer] if answer is not None else None}


def main(argv=None):
    ap=argparse.ArgumentParser()
    ap.add_argument('files',nargs='+',type=Path)
    ap.add_argument('--max-states',type=int,default=200000)
    ap.add_argument('--json',action='store_true')
    args=ap.parse_args(argv)
    results=[]
    for file in args.files:
        doc=json.loads(file.read_text(encoding='utf-8'))
        levels=doc.get('levels',[doc]) if isinstance(doc,dict) else doc
        for level in levels:
            try: result=solve(level,args.max_states)
            except (LevelError,KeyError,TypeError,ValueError) as exc:
                result={'status':'invalid','error':str(exc)}
            results.append({'file':str(file),'level':level.get('id'),**result})
    if args.json: print(json.dumps(results,ensure_ascii=False,indent=2))
    else:
        for r in results: print(f"{r['file']} level {r['level']}: {r['status']} ({r.get('states',0)} states)")
    if any(r['status'] in ('invalid','unsolvable') for r in results):return 1
    if any(r['status']=='timeout' for r in results):return 2
    return 0

if __name__=='__main__':sys.exit(main())
