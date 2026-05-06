{ config, pkgs, ... }:

let
  screenshot = pkgs.writeShellScriptBin "hephaestus-shot" ''
    DIR="$HOME/Pictures/Screenshots"; mkdir -p "$DIR"
    FILE="$DIR/$(date +%Y%m%d_%H%M%S).png"
    case "$1" in
      full) grim "$FILE" ;; area) grim -g "$(slurp)" "$FILE" ;; *) grim -g "$(slurp)" "$FILE" ;;
    esac
    wl-copy < "$FILE"; notify-send "📸 Screenshot" "$FILE"
  '';

  screenrecord = pkgs.writeShellScriptBin "hephaestus-record" ''
    PID="/tmp/wf-recorder.pid"; DIR="$HOME/Videos"; mkdir -p "$DIR"
    if [ -f "$PID" ]; then kill $(cat "$PID"); rm "$PID"; notify-send "🎬 Stopped"
    else wf-recorder -g "$(slurp)" -f "$DIR/$(date +%Y%m%d_%H%M%S).mp4" & echo $! > "$PID"; notify-send "🎬 Recording"; fi
  '';

  wallpaper = pkgs.writeShellScriptBin "apollo-wall" ''
    WALLS="$HOME/Pictures/Wallpapers/Omega"
    [ "$1" = "random" ] && swww img "$(find "$WALLS" -type f | shuf -n1)" --transition-type grow
  '';

  gamemode = pkgs.writeShellScriptBin "ares-game" ''
    if gamemoded -s | grep -q "active"; then
      gamemoded -r; hyprctl keyword decoration:blur:enabled true; hyprctl keyword animations:enabled true
      notify-send "⚔️ ARES" "Gaming OFF"
    else
      gamemoded -d; hyprctl keyword decoration:blur:enabled false; hyprctl keyword animations:enabled false
      notify-send "⚔️ ARES" "Gaming ON"
    fi
  '';

  zenmode = pkgs.writeShellScriptBin "zeus-zen" ''
    S="/tmp/zen"
    if [ -f "$S" ]; then
      hyprctl keyword general:gaps_in 5; hyprctl keyword general:gaps_out 10
      hyprctl keyword decoration:rounding 12; eww open bar; rm "$S"
    else
      hyprctl keyword general:gaps_in 0; hyprctl keyword general:gaps_out 0
      hyprctl keyword decoration:rounding 0; eww close bar; touch "$S"
    fi
  '';

in { home.packages = [ screenshot screenrecord wallpaper gamemode zenmode ]; }