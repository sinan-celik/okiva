"""Deterministic geometric puzzle generator, 400 levels, 4 packs.
Only standard Python 3 library required. Re-run to regenerate all packs.
"""
import hashlib
import json
import math
import random
from functools import lru_cache
from pathlib import Path

DIRECTIONS=((1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1),(1,-1),(-1,1))

def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def segment(p):return ((p['x'],p['y']),(p['x']+p['dx']*(p['length']-1),p['y']+p['dy']*(p['length']-1)))
def pd(p,a,b):
 v=sub(b,a);d=dot(v,v);t=max(0,min(1,dot(sub(p,a),v)/d)) if d else 0
 return math.dist(p,(a[0]+t*v[0],a[1]+t*v[1]))
def touches(a,b,c,d):
 r=sub(b,a);s=sub(d,c);den=cross(r,s)
 if abs(den)>1e-10:
  t=cross(sub(c,a),s)/den;u=cross(sub(c,a),r)/den
  if 0<=t<=1 and 0<=u<=1:return True
 return min(pd(a,c,d),pd(b,c,d),pd(c,a,b),pd(d,a,b))<.22-1e-8
def overlaps(a,b):return touches(*segment(a),*segment(b))
def blocks(a,b,n):
 start,end=segment(a);t=n+a['length']+2
 return touches(start,(end[0]+a['dx']*t,end[1]+a['dy']*t),*segment(b))
def solution(pieces,n):
 m=len(pieces)
 blockers=[sum(1<<j for j,q in enumerate(pieces) if i!=j and blocks(p,q,n)) for i,p in enumerate(pieces)]
 @lru_cache(None)
 def visit(mask):
  if mask==0:return True
  for i in range(m):
   bit=1<<i
   if mask&bit and not mask&blockers[i] and visit(mask^bit):return True
  return False
 return visit((1<<m)-1)
def candidates(n):
 result=[]
 for dx,dy in DIRECTIONS:
  for length in range(2,5):
   for y in range(n):
    for x in range(n):
     end=(x+dx*(length-1),y+dy*(length-1))
     if 0<=end[0]<n and 0<=end[1]<n:
      result.append(dict(x=x,y=y,dx=dx,dy=dy,length=length))
 return result

def generate():
 root=Path(__file__).resolve().parent.parent/'assets/levels'
 seen=set();packs=[]
 for pack_index in range(4):
  n=6 if pack_index==0 else 7
  pool=candidates(n)
  levels=[]
  for level_id in range(pack_index*100+1,pack_index*100+101):
   rng=random.Random(40226+level_id*31337)
   # First 100: 5-9 arrows. 101-400: 8-12 arrows (feasible prototype density).
   target=(5+(level_id-1)//20) if n==6 else 8+((level_id-101)//60)
   target=min(target,12)
   for attempt in range(1000):
    selected=[]
    # Shuffle candidate list once per attempt; avoid allocating many candidate arrays.
    options=pool.copy();rng.shuffle(options)
    for p in options:
     if len(selected)==target:break
     if all(not overlaps(p,q) for q in selected):
      selected.append(dict(p,id=len(selected)+1))
    if len(selected)!=target:continue
    key=(n,tuple(sorted((p['x'],p['y'],p['dx'],p['dy'],p['length']) for p in selected)))
    if key in seen:continue
    if solution(selected,n):
     seen.add(key)
     levels.append(dict(id=level_id,size=n,pieces=selected))
     break
   else:raise RuntimeError(f'Unable to generate level {level_id} with {target} arrows')
  path=root/f'pack_{pack_index+1:03d}.json'
  path.write_text(json.dumps({'version':4,'levels':levels},separators=(',',':')),encoding='utf-8')
  report={'pack':pack_index+1,'levels':len(levels),'board':n,
          'min_arrows':min(len(l['pieces']) for l in levels),
          'max_arrows':max(len(l['pieces']) for l in levels),
          'solvable':True,'sha256':hashlib.sha256(path.read_bytes()).hexdigest()}
  packs.append(report)
  print(report,flush=True)
 (root/'validation_report.json').write_text(json.dumps({'total':400,'packs':packs},indent=2),encoding='utf-8')
if __name__=='__main__':generate()
