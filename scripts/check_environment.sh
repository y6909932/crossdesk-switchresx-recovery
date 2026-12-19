#!/bin/zsh
set -euo pipefail

printf 'CrossDesk version: '
/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' /Applications/CrossDesk.app/Contents/Info.plist 2>/dev/null || echo 'not installed'
printf 'SwitchResX version: '
/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' /Applications/SwitchResX.app/Contents/Info.plist 2>/dev/null || echo 'not installed'
printf '\nDisplay summary:\n'
system_profiler SPDisplaysDataType 2>/dev/null | grep -E 'Resolution|Refresh Rate|Display Type|Chipset Model' || true
printf '\nDefault gateway latency:\n'
gateway=$(route -n get default 2>/dev/null | awk '/gateway:/{print $2; exit}')
if [[ -n "${gateway:-}" ]]; then
  ping -c 5 -W 1000 "$gateway" || true
else
  echo 'No default gateway detected'
fi
