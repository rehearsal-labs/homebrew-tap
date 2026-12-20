#!/usr/bin/env bash
set -euo pipefail
# Validate without executing Ruby downloaded from another repository.
dir=$1
tag=$2
[[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
cd "$dir"
test "$(grep -c '^[[:space:]]*url ' roomkey.rb)" = 4
test "$(grep -c '^[[:space:]]*sha256 ' roomkey.rb)" = 4
grep -Fxq "  version \"${tag#v}\"" roomkey.rb
check_hash() {
  local expected
  expected=$(awk -v name="$1" '$2 == name {print $1}' SHA256SUMS)
  [[ "$expected" =~ ^[0-9a-f]{64}$ ]]
  printf '%s  %s\n' "$expected" "$1" | shasum -a 256 -c -
}
check_hash roomkey.rb
for target in darwin-arm64 darwin-x64 linux-arm64 linux-x64; do
  file="roomkey-$target.tar.gz"
  check_hash "$file"
  url="https://github.com/rehearsal-labs/roomkey/releases/download/$tag/$file"
  hash=$(shasum -a 256 "$file" | cut -d ' ' -f1)
  awk -v url="\"$url\"" -v hash="\"$hash\"" '
    $1 == "url" && $2 == url { getline; if ($1 == "sha256" && $2 == hash) found=1 }
    END { exit !found }
  ' roomkey.rb
done
ruby -c roomkey.rb
