#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
set -euo pipefail

payload() { tail -n +@LINE@ -- "$0"; }

verify() {
  local sum
  sum=$(payload | sha256sum)
  if [[ ${sum%% *} != '@SHA256@' ]]; then
    echo 'Контрольная сумма не совпала. Скачайте установщик заново.' >&2
    exit 1
  fi
}

unpack() {
  payload | tar -xzf - --no-same-owner -C "$1"
  test -x "$1/lore_dub"
}

install_app() {
  local data="${XDG_DATA_HOME:-$HOME/.local/share}" id=io.github.hecatoncheir.lore_dub
  local root="$data/LoreDub" desktop="$data/applications/$id.desktop"
  local icons="$data/icons/hicolor/512x512/apps"
  mkdir -p "$data/applications" "$icons"
  if [[ -e "$root" && ! -f "$root/.loredub-install" ]] || [[ -L "$root" ]]; then
    echo "Каталог $root занят. Установка остановлена." >&2
    exit 1
  fi
  stage=$(mktemp -d "$data/.loredub.XXXXXXXX")
  trap 'rm -rf -- "$stage"' EXIT
  mkdir "$stage/app"
  unpack "$stage/app"
  touch "$stage/app/.loredub-install"
  if [[ -e "$root" ]]; then mv -T "$root" "$stage/previous"; fi
  if ! mv -T "$stage/app" "$root"; then
    if [[ -e "$stage/previous" ]]; then mv -T "$stage/previous" "$root"; fi
    exit 1
  fi
  install -m644 "$root/data/flutter_assets/assets/branding/loredub-icon.png" "$icons/$id.png"
  local command
  command=$(printf '%s' "$root/lore_dub" | sed 's/[%]/%%/g; s/["$`\\]/\\\\&/g')
  cat > "$desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=LoreDub
Exec="$command"
Icon=$id
Categories=AudioVideo;Audio;
Terminal=false
StartupWMClass=$id
DESKTOP
  echo "LoreDub установлен. Запуск из меню приложений или командой \"$root/lore_dub\""
}

case "${1:---install}" in
  --check) verify; echo 'Архив цел.' ;;
  --extract)
    [[ $# == 2 ]] || { echo 'Укажите новый каталог.' >&2; exit 2; }
    verify
    mkdir -- "$2"
    unpack "$2" ;;
  --install)
    [[ $(uname -sm) == 'Linux x86_64' ]] || { echo 'Нужен Linux x86_64.' >&2; exit 1; }
    verify
    install_app ;;
  --help) echo "Использование: $0 [--install | --check | --extract КАТАЛОГ]" ;;
  *) echo "Неизвестный параметр. Выполните $0 --help" >&2; exit 2 ;;
esac
exit 0
