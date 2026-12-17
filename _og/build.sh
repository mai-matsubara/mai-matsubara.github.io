#!/bin/sh
# Renders og.png (1200x630) and apple-touch-icon.png (180x180) with headless Chrome.
set -e
cd "$(dirname "$0")/.."
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
  --window-size=1200,630 --screenshot="$PWD/og.png" "file://$PWD/_og/og-card.html"
cat > _og/icon.html <<'EOF'
<!DOCTYPE html><html><body style="margin:0;width:180px;height:180px;overflow:hidden;background:#14284b">
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64" width="180" height="180" style="display:block"><rect width="64" height="64" fill="#14284b"/><text x="32" y="39" text-anchor="middle" font-family="Georgia, serif" font-size="24" fill="#fff">MM</text><rect x="21" y="45" width="22" height="3.5" rx="1.75" fill="#f2b01e"/></svg></body></html>
EOF
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
  --window-size=180,180 --screenshot="$PWD/apple-touch-icon.png" "file://$PWD/_og/icon.html"
rm _og/icon.html
