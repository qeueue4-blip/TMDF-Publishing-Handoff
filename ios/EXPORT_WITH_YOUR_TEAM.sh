#!/bin/bash
set -euo pipefail
if [[ $# -ne 2 ]]; then
  echo "Usage: bash EXPORT_WITH_YOUR_TEAM.sh /path/to/TMDF.xcarchive APPLETEAMID" >&2
  exit 2
fi
archive_path="$1"
publisher_team="$2"
if [[ ! -d "$archive_path/Products/Applications/Runner.app" ]]; then
  echo "TMDF archive not found: $archive_path" >&2
  exit 2
fi
if [[ ! "$publisher_team" =~ ^[A-Z0-9]{10}$ ]]; then
  echo "Provide the publisher's 10-character Apple Developer Team ID." >&2
  exit 2
fi
export_dir="$PWD/TMDF-AppStore-export"
options_path="$(mktemp -t tmdf-export-options)"
trap 'rm -f "$options_path"' EXIT
python3 - "$options_path" "$publisher_team" <<'PYTHON'
import plistlib,sys
with open(sys.argv[1], 'wb') as f:
    plistlib.dump({
      'method':'app-store-connect',
      'destination':'export',
      'teamID':sys.argv[2],
      'signingStyle':'automatic',
      'manageAppVersionAndBuildNumber':False,
      'uploadSymbols':False,
    }, f)
PYTHON
xcodebuild -exportArchive -archivePath "$archive_path" -exportPath "$export_dir" -exportOptionsPlist "$options_path" -allowProvisioningUpdates
echo "If export succeeded, validate and upload the resulting IPA using Xcode/Transporter. Export does not submit the app for review."
