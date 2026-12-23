#!/usr/bin/env python3
"""Configure Play Games project ID in generated Android files. No fake IDs."""
from pathlib import Path
import re,sys
if len(sys.argv)!=2 or not re.fullmatch(r'[0-9]+',sys.argv[1]):
 raise SystemExit('Usage: python tool/configure_play_games.py NUMERIC_PROJECT_ID')
manifest=Path('android/app/src/main/AndroidManifest.xml')
if not manifest.exists():raise SystemExit('Run flutter create first')
s=manifest.read_text(encoding='utf-8')
tag='<meta-data android:name="com.google.android.gms.games.APP_ID" android:value="@string/game_services_project_id" />'
pattern=r'<meta-data\s+android:name="com\.google\.android\.gms\.games\.APP_ID"[^>]*/>'
if re.search(pattern,s):s=re.sub(pattern,tag,s)
else:s=re.sub(r'(<application\b[^>]*>)',lambda m:m.group(1)+'\n        '+tag,s,count=1)
manifest.write_text(s, encoding='utf-8')
resource=Path('android/app/src/main/res/values/games-ids.xml');resource.parent.mkdir(parents=True,exist_ok=True)
resource.write_text('<?xml version="1.0" encoding="utf-8"?>\n<resources><string name="game_services_project_id" translatable="false">'+sys.argv[1]+'</string></resources>\n', encoding='utf-8')
print('Play Games project configured')
