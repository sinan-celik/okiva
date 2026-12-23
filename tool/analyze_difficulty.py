"""Compute graph-based difficulty signals for every packaged level.
This analysis does not alter levels or saved player progress.
"""
import json, math, statistics
from pathlib import Path
from collections import Counter

ROOT=Path(__file__).resolve().parent.parent/'assets/levels'

def sub(a,b):return a[0]-b[0],a[1]-b[1]
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def seg(p):return ((p['x'],p['y']), (p['x']+p['dx']*(p['length']-1),p['y']+p['dy']*(p['length']-1)))
def distance(p,a,b):
 v=sub(b,a);den=dot(v,v);t=max(0,min(1,dot(sub(p,a),v)/den)) if den else 0
 return math.dist(p,(a[0]+t*v[0],a[1]+t*v[1]))
def touches(a,b,c,d):
 r=sub(b,a);s=sub(d,c);den=cross(r,s)
 if abs(den)>1e-10:
  t=cross(sub(c,a),s)/den;u=cross(sub(c,a),r)/den
  if 0<=t<=1 and 0<=u<=1:return True
 return min(distance(a,c,d),distance(b,c,d),distance(c,a,b),distance(d,a,b))<.22-1e-8
def blocks(p,q,n):
 a,b=seg(p);travel=n+p['length']+2
 return touches(a,(b[0]+p['dx']*travel,b[1]+p['dy']*travel),*seg(q))

def metrics(level):
 pieces=level['pieces'];n=level['size'];count=len(pieces)
 blockers=[{j for j,q in enumerate(pieces) if j!=i and blocks(p,q,n)} for i,p in enumerate(pieces)]
 links=sum(map(len,blockers));legal=sum(not b for b in blockers)
 # Longest dependency chain in the acyclic portion of the graph.
 visiting=set();memo={};cycles=0
 def depth(i):
  nonlocal cycles
  if i in memo:return memo[i]
  if i in visiting:
   cycles+=1;return 0
  visiting.add(i)
  result=1+max((depth(j) for j in blockers[i]),default=0)
  visiting.remove(i);memo[i]=result
  return result
 chain=max((depth(i) for i in range(count)),default=0)
 diag=sum(abs(p['dx'])+abs(p['dy'])==2 for p in pieces)/count
 branching=legal/count
 # Normalized diagnostic score, not a calibrated player difficulty prediction.
 score=round(10*links/count+2.5*chain+5*(1-branching)+2*diag,2)
 mechanics=level.get('mechanics') or {}
 return dict(id=level['id'],board=n,arrows=count,legalFirstMoves=legal,
             blockingLinks=links,dependencyDepth=chain,cycles=cycles,
             diagonalShare=round(diag,3),score=score,
             breakActions=len(mechanics.get('breakableStones',[]))*2,
             rotateActions=len(mechanics.get('rotatableArrows',[])))

def main():
 levels=[]
 for file in sorted(ROOT.glob('pack_[0-9][0-9][0-9].json')):
  levels.extend(json.loads(file.read_text(encoding='utf-8'))['levels'])
 results=[metrics(l) for l in levels]
 report={'version':2,'method':'static blocker graph; estimated break/rotation effort; not human calibrated',
         'levels':results,'groups':[]}
 for start in range(1,len(results)+1,100):
  group=results[start-1:start+99]
  report['groups'].append(dict(range=f'{start}-{start+len(group)-1}',
    meanScore=round(statistics.mean(x['score'] for x in group),2),
    meanLegalFirstMoves=round(statistics.mean(x['legalFirstMoves'] for x in group),2),
    meanDepth=round(statistics.mean(x['dependencyDepth'] for x in group),2)))
 (ROOT/'difficulty_report.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
 print(json.dumps(report['groups'],indent=2))
if __name__=='__main__':main()
