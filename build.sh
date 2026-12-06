#!/bin/zsh
# Builds Peek and installs it to ~/Applications.
set -e
cd "${0:A:h}"
app=build/Peek.app
rm -rf build && mkdir -p $app/Contents/MacOS
swiftc -swift-version 5 -O -target arm64-apple-macos15.0 main.swift -o $app/Contents/MacOS/Peek
cat > $app/Contents/Info.plist <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleIdentifier</key><string>local.peek.app</string>
<key>CFBundleName</key><string>Peek</string>
<key>CFBundleExecutable</key><string>Peek</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>1.0</string>
<key>CFBundleVersion</key><string>1</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
<key>LSUIElement</key><true/>
<key>NSMicrophoneUsageDescription</key><string>Peek listens only while you speak a question.</string>
<key>NSSpeechRecognitionUsageDescription</key><string>Peek turns your spoken question into text on this Mac.</string>
</dict></plist>
P
# A fixed signing key keeps the app's identity, so macOS keeps its permission across updates.
name="Peek Local Signing"
keychain=~/Library/Keychains/login.keychain-db
if ! security find-certificate -c "$name" $keychain >/dev/null 2>&1; then
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  pass=$(/usr/bin/openssl rand -hex 16)
  cat > $tmp/c.cnf <<C
[req]
distinguished_name=d
x509_extensions=e
prompt=no
[d]
CN=$name
[e]
basicConstraints=critical,CA:false
keyUsage=critical,digitalSignature
extendedKeyUsage=critical,codeSigning
C
  /usr/bin/openssl req -x509 -newkey rsa:2048 -nodes -days 3650 -config $tmp/c.cnf -keyout $tmp/k.pem -out $tmp/c.pem 2>/dev/null
  /usr/bin/openssl pkcs12 -export -inkey $tmp/k.pem -in $tmp/c.pem -name "$name" -out $tmp/i.p12 -passout pass:$pass
  security import $tmp/i.p12 -k $keychain -P $pass -T /usr/bin/codesign
fi
codesign -s "$name" --force $app
codesign --verify --strict $app
pkill -x Peek || true
while pgrep -x Peek >/dev/null; do sleep 0.2; done # The old copy must let go of the shortcuts first.
mkdir -p ~/Applications
rm -rf ~/Applications/Peek.app
cp -R $app ~/Applications/
echo "Installed ~/Applications/Peek.app"
