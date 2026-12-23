"""Fast source/doc consistency checks, complementary to flutter analyze."""
from pathlib import Path
from urllib.parse import unquote
import json, re
root = Path(__file__).resolve().parents[1]
expected_generated = 'lib/core/localization/generated/app_localizations.dart'
missing_imports = []
for dart in root.rglob('*.dart'):
    for imp in re.findall(r"import\s+'([^']+)'", dart.read_text(encoding='utf-8')):
        if not imp.startswith('.'): continue
        target = (dart.parent / imp).resolve()
        if not target.exists() and target != root / expected_generated:
            missing_imports.append((str(dart.relative_to(root)), imp))
assert not missing_imports, f'Missing Dart imports: {missing_imports}'
keys = set(json.loads((root / 'l10n/app_en.arb').read_text(encoding='utf-8')))
missing_keys = set()
for dart in (root / 'lib').rglob('*.dart'):
    text = dart.read_text(encoding='utf-8')
    if 'AppLocalizations' in text:
        missing_keys.update(set(re.findall(r'\bt\.([A-Za-z][A-Za-z0-9_]*)', text)) - keys)
assert not missing_keys, f'Unknown localization keys: {missing_keys}'
missing_links = []
for md in [root / 'README.md', root / 'AGENTS.md', *(root / 'docs').rglob('*.md')]:
    matches = re.findall(r'\]\((?:<([^>]+)>|([^)]*))\)', md.read_text(encoding='utf-8'))
    for angle_link, plain_link in matches:
        link = unquote(angle_link or plain_link).split('#', 1)[0]
        if link.startswith(('https:', 'http:', 'mailto:', 'sandbox:', 'ca:')): continue
        if not (md.parent / link).exists(): missing_links.append((str(md.relative_to(root)), link))
assert not missing_links, f'Broken Markdown links: {missing_links}'
print('PASS: relative imports (except generated l10n), localization references, Markdown links')
