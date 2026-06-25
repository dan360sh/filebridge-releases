#!/bin/bash
set -e

REPO="dan360sh/filebridge-releases"

if [ "$(id -u)" -ne 0 ]; then
  echo "Р—Р°РїСѓСЃС‚РёС‚Рµ РѕС‚ root: curl -fsSL ... | sudo bash"
  exit 1
fi

echo "РџРѕР»СѓС‡Р°СЋ РїРѕСЃР»РµРґРЅСЋСЋ РІРµСЂСЃРёСЋ..."
RELEASE_JSON=$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest")
DEB_URL=$(echo "$RELEASE_JSON" | grep '"browser_download_url"' | grep '\.deb' | head -1 | sed 's/.*"browser_download_url": *"\(.*\)".*/\1/')
VERSION=$(echo "$RELEASE_JSON" | grep '"tag_name"' | head -1 | sed 's/.*"tag_name": *"\(.*\)".*/\1/')

if [ -z "$DEB_URL" ]; then
  echo "РќРµ СѓРґР°Р»РѕСЃСЊ РЅР°Р№С‚Рё .deb РІ СЂРµР»РёР·Рµ."
  exit 1
fi

echo "РЈСЃС‚Р°РЅР°РІР»РёРІР°СЋ FileBridge $VERSION..."
TMP=$(mktemp /tmp/filebridge-XXXXXX.deb)
curl -fsSL -o "$TMP" "$DEB_URL"
dpkg -i "$TMP"
rm -f "$TMP"

echo ""
echo "Р“РѕС‚РѕРІРѕ! Р—Р°РїСѓСЃС‚РёС‚Рµ: sudo filebridge-server start"
