"""Add levels 401-500 without modifying existing packs. Score challenge candidates."""
import importlib.util,json,random,hashlib,statistics
from pathlib import Path
root=Path(__file__).resolve().parent.parent
spec=importlib.util.spec_from_file_location('generator',Path(__file__).parent/'generate_levels.py')
g=importlib.util.module_from_spec(spec);spec.loader.exec_module(g)

pool=g.candidates(8)
levels=[];seen=set()
for level_id in range(401,501):
 rng=random.Random(550000+level_id*1777)
 target=12+(level_id-401)//25
 best=None;best_score=-1e9
 for attempt in range(65):
  options=pool.copy();rng.shuffle(options)
  selected=[]
  for p in options:
   if len(selected)==target:break
   if all(not g.overlaps(p,q) for q in selected):
    selected.append(dict(p,id=len(selected)+1))
  if len(selected)!=target:continue
  key=tuple(sorted((p['x'],p['y'],p['dx'],p['dy'],p['length']) for p in selected))
  if key in seen or not g.solution(selected,8):continue
  blockers=[sum(g.blocks(p,q,8) for q in selected if q is not p) for p in selected]
  legal=sum(b==0 for b in blockers)
  # More blocked arrows, fewer immediate legal moves, and diagonals encourage challenge.
  score=sum(blockers)*2 - legal*3 + sum(abs(p['dx'])+abs(p['dy'])==2 for p in selected)*.4
  if score>best_score:
   best_score=score;best=(selected,key,legal,sum(blockers))
 if best is None:raise RuntimeError(f'No valid level {level_id}')
 selected,key,legal,links=best
 seen.add(key)
 levels.append(dict(id=level_id,size=8,pieces=selected,difficulty=dict(
  score=round(best_score,2),initialMoves=legal,blockingLinks=links)))
path=root/'assets/levels/pack_005.json'
path.write_text(json.dumps({'version':5,'levels':levels},separators=(',',':')),encoding='utf-8')
report_path=root/'assets/levels/validation_report.json'
report=json.loads(report_path.read_text(encoding='utf-8'))
report['total']=500
report['packs'].append(dict(pack=5,levels=100,board=8,
 min_arrows=min(len(x['pieces']) for x in levels),
 max_arrows=max(len(x['pieces']) for x in levels),
 mean_initial_moves=round(statistics.mean(x['difficulty']['initialMoves'] for x in levels),2),
 mean_blocking_links=round(statistics.mean(x['difficulty']['blockingLinks'] for x in levels),2),
 solvable=True,sha256=hashlib.sha256(path.read_bytes()).hexdigest()))
report_path.write_text(json.dumps(report,indent=2),encoding='utf-8')
print(report['packs'][-1])
