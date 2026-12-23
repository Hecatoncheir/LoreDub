#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $(uname -sm) == 'Linux x86_64' ]]
version=$(awk '/^version: / {split($2,a,"+"); print a[1]}' pubspec.yaml)
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
[[ -z ${RELEASE_TAG:-} || $RELEASE_TAG == "v$version" ]] || { echo 'Тег и версия расходятся.' >&2; exit 1; }

# В рабочей копии с FVM используем ту же версию SDK, что и в CI.
if [[ -x .fvm/flutter_sdk/bin/flutter ]]; then
  export PATH="$PWD/.fvm/flutter_sdk/bin:$PATH"
fi
flutter pub get
flutter build linux --release --no-pub
scripts/prepare_linux_runtime.sh
bundle="$PWD/build/linux/x64/release/bundle"
cache="$PWD/build/linux-tools"
mkdir -p dist
file="LoreDub-$version-linux-x64.run"
archive=$(mktemp "$cache/archive.XXXXXXXX")
trap 'rm -f -- "$archive" "dist/$file.part"' EXIT
tar --exclude=kernel_blob.bin --exclude=__pycache__ --exclude='*.pyc' -cf - LICENSE -C "$bundle" lore_dub data lib \
  -C "$cache" runtime | gzip -1 > "$archive"
digest=$(sha256sum "$archive")
line=$(( $(wc -l < installer/linux.sh) + 1 ))
sed -e "s/@LINE@/$line/g" -e "s/@SHA256@/${digest%% *}/g" installer/linux.sh > "dist/$file.part"
cat "$archive" >> "dist/$file.part"
chmod 755 "dist/$file.part"
"dist/$file.part" --check
mv -f "dist/$file.part" "dist/$file"
(cd dist && sha256sum "$file" > "$file.sha256")
echo "dist/$file"
