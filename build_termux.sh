#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter is not installed or not in PATH. See README_TERMUX_AR.md."
  exit 1
fi

if [ ! -d android ]; then
  flutter create --platforms=android --org com.shadowacademy .
fi

python3 - <<'PY'
from pathlib import Path
p = Path('android/app/src/main/AndroidManifest.xml')
if p.exists():
    s = p.read_text()
    permission = '    <uses-permission android:name="android.permission.INTERNET" />\n'
    if 'android.permission.INTERNET' not in s:
        s = s.replace('<application', permission + '    <application', 1)
    s = s.replace('android:label="shadow_academy"', 'android:label="SHADOW ACADEMY"')
    p.write_text(s)
PY

flutter pub get
flutter analyze
flutter build apk --release
APK="build/app/outputs/flutter-apk/app-release.apk"
if [ ! -f "$APK" ]; then
  echo "Build finished but APK was not found at: $APK"
  exit 1
fi
cp "$APK" ./SHADOW_ACADEMY.apk
printf '\nAPK created: %s/SHADOW_ACADEMY.apk\n' "$PWD"
if [ -d /sdcard/Download ]; then
  cp ./SHADOW_ACADEMY.apk /sdcard/Download/SHADOW_ACADEMY.apk || true
  echo "Copied to /sdcard/Download/SHADOW_ACADEMY.apk when storage access is available."
fi
