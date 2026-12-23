"""Check ARB key parity and placeholder consistency without Flutter SDK."""
import json
from pathlib import Path
root=Path(__file__).resolve().parent.parent/'l10n'
files=sorted(root.glob('app_*.arb'))
assert len(files)==30, f'Expected 30 ARB files, got {len(files)}'
sets={f.name:{k for k in json.loads(f.read_text(encoding='utf-8')) if not k.startswith('@')} for f in files}
base=sets['app_en.arb']
for name,keys in sets.items():
 assert keys==base,(name,'missing',base-keys,'extra',keys-base)
for f in files:
 data=json.loads(f.read_text(encoding='utf-8'))
 for key in ('winBody',):
  assert '{level}' in data[key],(f.name,key)
print(f'OK: {len(files)} locales, {len(base)} matching keys')
