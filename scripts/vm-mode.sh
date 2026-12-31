# VM-Modus ein/aus: niri lädt eine Kopie der Config ohne Mod-Kürzel,
# damit Super in der VM ankommt. Nur Mod+Escape bleibt beim Host.
CONFIG="$HOME/.config/niri/config.kdl"
VMCONFIG="$XDG_RUNTIME_DIR/niri-vm-mode.kdl"

if [ -e "$VMCONFIG" ]; then
  niri msg action load-config-file --path "$CONFIG"
  rm "$VMCONFIG"
  notify-send "VM-Modus aus" "Super steuert wieder den Host"
else
  sed -E '/^[[:space:]]*Mod\+Escape/b; /^[[:space:]]*Mod\+/d' "$CONFIG" >"$VMCONFIG"
  niri msg action load-config-file --path "$VMCONFIG"
  notify-send "VM-Modus an" "Super geht an die VM, zurück mit Super+Escape"
fi
