#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ "$(uname -sm)" == "Darwin arm64" ]] || { echo "Requires Apple Silicon"; exit 1; }
export DIEHAO_EDITION=community MACOSX_DEPLOYMENT_TARGET=13.0
unset DIEHAO_SERVER_URL DIEHAO_PRO_PUBLIC_KEY_B64 MAAM_RELAY_URL
npm ci
npm run build
node scripts/fetch-sing-box.mjs --targets aarch64-apple-darwin
npm run tauri -- build --bundles app --config src-tauri/tauri.desktop.conf.json --ci
app="src-tauri/target/release/bundle/macos/AInvest Workspace.app"
[[ "$(plutil -extract CFBundleIdentifier raw "$app/Contents/Info.plist")" == ai.metape.ainvest.workspace ]]
test -x "$app/Contents/MacOS/sing-box"
codesign --force --deep --sign - "$app"
codesign --verify --deep --strict "$app"
stage="$(mktemp -d)"
ditto "$app" "$stage/AInvest Workspace.app"
ln -s /Applications "$stage/Applications"
dmg=AInvest-Workspace-arm64.dmg
hdiutil create -ov -volname "AInvest Workspace" -srcfolder "$stage" -format UDZO "$dmg"
hdiutil verify "$dmg"
shasum -a 256 "$dmg" | tee SHA256SUMS.txt
