"""Offline consistency check: source dictionary, ARB, no English drafts in 28 keys."""
import json,re
from pathlib import Path
root=Path(__file__).resolve().parent.parent
source=(root/'lib/core/localization/strings.dart').read_text(encoding='utf-8')
all_files=sorted((root/'l10n').glob('app_*.arb'))
assert len(all_files)==30
files=[f for f in all_files if f.stem.removeprefix('app_') not in {'fa','sw','uk','fil','ro'}]
assert len(files)==25
base=json.loads((root/'l10n/app_en.arb').read_text(encoding='utf-8'))
base_keys={key for key in base if not key.startswith('@')}
new_keys=['pathAlreadyClear','winTitle','winBody','noLivesTitle','noLivesBody','restart','watchAd','tapTarget','progressError','musicDetail','effectsDetail','storageNotice','achievementFirst','achievementFirstDetail','achievementWarmup','achievementWarmupDetail','achievementMaster','achievementMasterDetail','achievementPersistent','achievementPersistentDetail','achievementFourHundred','achievementFourHundredDetail','achievementSixHundred','achievementSixHundredDetail','achievementMoves','achievementMovesDetail','achievementHints','achievementHintsDetail']
for file in files:
 lang=file.stem.removeprefix('app_')
 data=json.loads(file.read_text(encoding='utf-8'))
 assert {k for k in data if not k.startswith('@')}==base_keys,(lang,'key inventory differs from English')
 start=source.index("'%s': {"%lang)
 end=source.index('},',start)+2
 block=source[start:end]
 for key in new_keys:
  assert key in data,(lang,key)
  assert data[key].strip(),(lang,key)
  assert lang=='en' or data[key]!=base[key],(lang,key,'English draft remains')
  match=re.search(r"'%s'\s*:\s*'((?:\\.|[^'\\])*)'"%key,block)
  assert match,(lang,key,'missing in runtime')
  runtime=match.group(1).replace('\\n','\n').replace("\\'", "'")
  assert runtime==data[key],(lang,key,'runtime differs from ARB')
 assert '{level}' in data['winBody']
for file in all_files:
 lang=file.stem.removeprefix('app_')
 data=json.loads(file.read_text(encoding='utf-8'))
 for key in ('analyticsConsentTitle','analyticsConsentDetail'):
  assert key in data and data[key].strip(),(lang,key,'missing translation')
  assert lang=='en' or data[key]!=base[key],(lang,key,'English draft remains')
print(
    f'OK: {len(files)} languages, {len(new_keys)} formerly provisional strings synced; '
    f'telemetry consent copy translated in {len(all_files)} locales'
)
