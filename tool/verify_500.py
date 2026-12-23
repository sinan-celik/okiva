#!/usr/bin/env python3
"""Independent replay of 500 generated level solutions against board geometry."""
import json
from pathlib import Path
from generate_500 import overlap,blocks
ROOT=Path(__file__).resolve().parents[1]
records=json.loads((ROOT/'assets/levels/validation_1001_1500.json').read_text(encoding='utf-8'))['levels']
proof={r['level']:r for r in records}
seen=set(); group_count=0; arrow_count=0
for pack in range(11,16):
 data=json.loads((ROOT/'assets/levels'/f'pack_{pack:03d}.json').read_text(encoding='utf-8'))
 assert data['version']==6 and len(data['levels'])==100
 for lv in data['levels']:
  id=lv['id']; assert 1001<=id<=1500 and id not in seen
  seen.add(id); size=lv['size']; assert size in (11,12)
  pieces=lv['pieces']; arrow_count+=len(pieces)
  ids={p['id'] for p in pieces}; assert len(ids)==len(pieces)
  for p in pieces:
   assert 2<=p['length']<=8 and (p['dx'] or p['dy'])
   for t in range(p['length']):
    assert 0<=p['x']+t*p['dx']<size and 0<=p['y']+t*p['dy']<size
  for i,p in enumerate(pieces):
   for q in pieces[i+1:]: assert not overlap(p,q),(id,p,q)
  groups=lv['mechanics'].get('chainGroups',[]);group_count+=len(groups)
  members=[x for g in groups for x in g]
  assert all(len(g)==2 and g[0]!=g[1] for g in groups)
  assert len(members)==len(set(members)) and set(members)<=ids
  frozen=set(lv['mechanics'].get('frozenArrows',[]));assert frozen<=ids
  rem={p['id']:p for p in pieces};thawed=set()
  moves=proof[id]['solution']
  for move in moves:
   group=move['remove'];assert group and all(x in rem for x in group)
   for x in move['thaw']:
    assert x in group and x in frozen
    thawed.add(x)
   assert all(x not in frozen or x in thawed for x in group)
   if len(group)==2: assert group in groups
   else:assert group[0] not in members
   for x in group:
    p=rem[x]
    assert not any(y not in group and blocks(p,q,size) for y,q in rem.items()),(id,group,x)
   for x in group:rem.pop(x)
  assert not rem,(id,list(rem))
assert seen==set(range(1001,1501))
print(f'PASS: {len(seen)} unique levels; {arrow_count} arrows; {group_count} synchronized groups; every stored solution replayed')
