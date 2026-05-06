{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland.settings = {
    "$mod" = "SUPER";

    bind = [
      "$mod, Return, exec, wezterm" "$mod, D, exec, rofi -show drun"
      "$mod, E, exec, nautilus" "$mod, B, exec, firefox"
      "$mod, Q, killactive" "$mod, F, fullscreen" "$mod, Space, togglefloating"

      "$mod, H, movefocus, l" "$mod, L, movefocus, r" "$mod, K, movefocus, u" "$mod, J, movefocus, d"
      "$mod SHIFT, H, movewindow, l" "$mod SHIFT, L, movewindow, r"

      "$mod, 1, workspace, 1" "$mod, 2, workspace, 2" "$mod, 3, workspace, 3"
      "$mod, 4, workspace, 4" "$mod, 5, workspace, 5" "$mod, 6, workspace, 6"
      "$mod, 7, workspace, 7" "$mod, 8, workspace, 8" "$mod, 9, workspace, 9"

      "$mod SHIFT, 1, movetoworkspace, 1" "$mod SHIFT, 2, movetoworkspace, 2"
      "$mod SHIFT, 3, movetoworkspace, 3" "$mod SHIFT, 4, movetoworkspace, 4"
      "$mod SHIFT, 5, movetoworkspace, 5"

      ", Print, exec, hephaestus-shot area" "SHIFT, Print, exec, hephaestus-shot full"
      "$mod, Print, exec, hephaestus-record"
      "$mod, W, exec, apollo-wall random" "$mod, G, exec, ares-game" "$mod, Z, exec, zeus-zen"
      "$mod, V, exec, cliphist list | rofi -dmenu | cliphist decode | wl-copy"
      "$mod, Escape, exec, hyprlock"
    ];

    bindm = [ "$mod, mouse:272, movewindow" "$mod, mouse:273, resizewindow" ];
    bindl = [ ", XF86AudioMute, exec, pamixer -t" ", XF86AudioPlay, exec, playerctl play-pause" ];
    bindle = [ ", XF86AudioRaiseVolume, exec, pamixer -i 5" ", XF86AudioLowerVolume, exec, pamixer -d 5" ];
  };
}