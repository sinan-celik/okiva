#!/usr/bin/env python3
"""Apply the AdMob application ID to a generated Flutter AndroidManifest.xml.
Usage: python tool/configure_android_admob.py [APP_ID]
No argument uses Google's official TEST application ID.
"""
from pathlib import Path
import sys,re
app_id=sys.argv[1] if len(sys.argv)>1 else 'ca-app-pub-3940256099942544~3347511713'
if not re.fullmatch(r'ca-app-pub-\d{16}~\d{10}',app_id):
 raise SystemExit('Invalid AdMob app ID (requires ~ separator)')
f=Path('android/app/src/main/AndroidManifest.xml')
if not f.exists():raise SystemExit('Run flutter create --platforms=android first')
s=f.read_text(encoding='utf-8')
tag='<meta-data android:name="com.google.android.gms.ads.APPLICATION_ID" android:value="'+app_id+'" />'
pattern=r'<meta-data\s+android:name="com\.google\.android\.gms\.ads\.APPLICATION_ID"[^>]*/>'
if re.search(pattern,s):s=re.sub(pattern,tag,s)
else:
 if '<application' not in s:raise SystemExit('Missing <application>')
 s=re.sub(r'(<application\b[^>]*>)',r'\1\n        '+tag,s,count=1)
f.write_text(s, encoding='utf-8')
print('Configured Android AdMob app ID:',app_id)
