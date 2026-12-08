#!/usr/bin/env bash
# Grava o firmware do Corne (nice!nano) no Linux.
# Uso: ./flash.sh [arquivo.zip]   (sem argumento, usa o .zip mais novo da home)
set -euo pipefail

ZIP="${1:-$(ls -t "$HOME"/*.zip 2>/dev/null | head -n1 || true)}"
[ -n "$ZIP" ] && [ -f "$ZIP" ] || { echo "Nenhum .zip em ~. Passe o caminho: ./flash.sh arquivo.zip"; exit 1; }

DIR="$(mktemp -d)"
trap 'rm -rf "$DIR"' EXIT
unzip -q -o "$ZIP" -d "$DIR"
echo "Firmware: $ZIP"

flash() { # $1 = left|right
  local uf2
  uf2="$(find "$DIR" -iname "*corne_$1*.uf2" | head -n1)"
  [ -n "$uf2" ] || { echo "Nao achei corne_$1 no zip."; exit 1; }

  echo
  echo ">>> Conecte a metade $1 por USB e de DUPLO TOQUE no reset."
  read -rp "    Enter quando o drive NICENANO aparecer... " _

  local mnt=""
  for _ in $(seq 1 15); do
    mnt="$(lsblk -nrpo LABEL,MOUNTPOINT 2>/dev/null | awk '$1=="NICENANO" && $2!="" {print $2; exit}')"
    if [ -z "$mnt" ]; then
      udisksctl mount -b /dev/disk/by-label/NICENANO >/dev/null 2>&1 || true
    fi
    [ -n "$mnt" ] && break
    sleep 1
  done
  [ -n "$mnt" ] || { echo "NICENANO nao montou. Monte pelo gerenciador de arquivos e rode de novo."; exit 1; }

  echo "    Gravando $(basename "$uf2") em $mnt"
  cp "$uf2" "$mnt/" || true   # o drive some ao terminar; erro no fim e normal
  sync 2>/dev/null || true
  echo "    OK, metade $1 gravada."
}

flash left
flash right
echo
echo "Pronto. Se nao reconectar: Conf > BT_CLR e pareie de novo no PC."
