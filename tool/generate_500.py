#!/usr/bin/env python3
"""Deterministic generation and verification of OKIVA level IDs 1001..1500."""
import json, math, random, hashlib
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
DIRECTIONS=[(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1),(1,-1),(-1,1)]

def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def mul(a,k):return (a[0]*k,a[1]*k)
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def point_distance(p,a,b):
 v=sub(b,a);d=dot(v,v)
 if d<1e-12:return math.sqrt(dot(sub(p,a),sub(p,a)))
 t=max(0,min(1,dot(sub(p,a),v)/d));w=sub(p,add(a,mul(v,t)))
 return math.sqrt(dot(w,w))
def touches(a,b,c,d):
 r=sub(b,a);s=sub(d,c);den=cross(r,s)
 if abs(den)>1e-10:
  t=cross(sub(c,a),s)/den;u=cross(sub(c,a),r)/den
  if 0<=t<=1 and 0<=u<=1:return True
 return min(point_distance(a,c,d),point_distance(b,c,d),point_distance(c,a,b),point_distance(d,a,b))<.22-1e-8

def seg(p):return ((p['x'],p['y']),(p['x']+p['dx']*(p['length']-1),p['y']+p['dy']*(p['length']-1)))
def overlap(p,q):return touches(*seg(p),*seg(q))
def blocks(p,q,size):
 a,b=seg(p);c,d=seg(q)
 return touches(a,add(b,mul((p['dx'],p['dy']),size+p['length']+2)),c,d)
def free(p,rem,size):return not any(q['id']!=p['id'] and blocks(p,q,size) for q in rem)

def simulate(level):
 pieces={p['id']:p for p in level['pieces']};size=level['size']
 groups=[tuple(g) for g in level['mechanics'].get('chainGroups',[])]
 frozen=set(level['mechanics'].get('frozenArrows',[]))
 steps=[];depth=0;start_options=0
 while pieces:
  moves=[]
  grouped={id for g in groups for id in g}
  for g in groups:
   if all(id in pieces for id in g) and all(free(pieces[id], [q for q in pieces.values() if q['id'] not in g],size) for id in g):moves.append(g)
  for id,p in pieces.items():
   if id not in grouped and free(p,list(pieces.values()),size):moves.append((id,))
  if not steps:start_options=len(moves)
  if not moves:return None
  # Choose group if available, otherwise a deterministic low-ID move.
  move=sorted(moves,key=lambda g:(-len(g),g))[0]
  for id in move:pieces.pop(id)
  steps.append({'remove':list(move),'thaw':[id for id in move if id in frozen]})
  depth+=1
 return {'moves':steps,'steps':depth,'firstChoices':start_options}

def candidate(id,rng):
 size=11 if id<=1250 else 12
 target=13+(id-1001)//100+ rng.randrange(3)
 pieces=[]
 for _ in range(1800):
  if len(pieces)>=target:break
  dx,dy=rng.choice(DIRECTIONS);length=rng.choice([2,2,3,3,4])
  x=rng.randrange(size);y=rng.randrange(size)
  if not all(0<=x+dx*t<size and 0<=y+dy*t<size for t in range(length)):continue
  p={'id':len(pieces)+1,'x':x,'y':y,'dx':dx,'dy':dy,'length':length}
  if any(overlap(p,q) for q in pieces):continue
  pieces.append(p)
 if len(pieces)<target:return None
 level={'id':id,'size':size,'pieces':pieces,'mechanics':{}}
 # A chain is only assigned to two simultaneously movable arrows in the initial state.
 if id%3!=1:
  movable=[p['id'] for p in pieces if free(p,pieces,size)]
  groups=[]
  if len(movable)>=2:
   groups.append(movable[:2]);movable=movable[2:]
  if id>=1300 and id%5==0 and len(movable)>=2:groups.append(movable[:2])
  if groups:level['mechanics']['chainGroups']=groups
 # Frozen arrows need one legal thaw action, which cannot make a level unsolvable.
 if id%4==0:
  level['mechanics']['frozenArrows']=[pieces[0]['id']]
 if id%7==0 and len(pieces)>7:
  level['mechanics'].setdefault('frozenArrows',[]).append(pieces[7]['id'])
 solution=simulate(level)
 if not solution:return None
 if solution['firstChoices']>8 or solution['firstChoices']<1:return None
 return level,solution

def build():
 packs={i:[] for i in range(11,16)};records=[];fingerprints=set()
 for id in range(1001,1501):
  found=False
  for attempt in range(1000):
   rng=random.Random(804230+id*997+attempt*1000003)
   result=candidate(id,rng)
   if not result:continue
   level,solution=result
   signature=json.dumps({'size':level['size'],'pieces':[(p['x'],p['y'],p['dx'],p['dy'],p['length']) for p in level['pieces']]},sort_keys=True)
   if signature in fingerprints:continue
   fingerprints.add(signature)
   pack=11+(id-1001)//100
   packs[pack].append(level)
   records.append({'level':id,'size':level['size'],'arrows':len(level['pieces']),'chainGroups':len(level['mechanics'].get('chainGroups',[])),'firstChoices':solution['firstChoices'],'steps':solution['steps'],'solution':solution['moves']})
   found=True;break
  if not found:raise RuntimeError(f'could not generate solvable level {id}')
 for i,levels in packs.items():
  (ROOT/'assets/levels'/f'pack_{i:03d}.json').write_text(json.dumps({'version':6,'levels':levels},ensure_ascii=False,separators=(',',':')),encoding='utf-8')
 (ROOT/'assets/levels/validation_1001_1500.json').write_text(json.dumps({'generator':'generate_500.py','verified':len(records),'levels':records},ensure_ascii=False,separators=(',',':')),encoding='utf-8')
 print('generated',len(records),'levels',sum(x['chainGroups'] for x in records),'chain groups','arrows',sum(x['arrows'] for x in records),'average steps',round(sum(x['steps'] for x in records)/len(records),2))
 return records

if __name__=='__main__':build()
