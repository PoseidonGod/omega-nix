{ config, pkgs, ... }:

{
  imports = [ ./keybinds.nix ./rules.nix ];

  wayland.windowManager.hyprland = {
    enable = true;
    settings = {
      monitor = [ ", preferred, auto, 1" ];

      exec-once = [
        "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1"
        "swww-daemon"
        "sleep 1 && swww img ~/Pictures/Wallpapers/Omega/default.jpg --transition-type grow"
        "eww daemon && eww open bar"
        "wl-paste --type text --watch cliphist store"
        "dunst"
      ];

      general = {
        gaps_in = 5; gaps_out = 10; border_size = 2;
        "col.active_border" = "rgba(89b4faee) rgba(cba6f7ee) 45deg";
        "col.inactive_border" = "rgba(313244aa)";
        layout = "dwindle"; resize_on_border = true;
      };

      decoration = {
        rounding = 12;
        blur = { enabled = true; size = 8; passes = 3; new_optimizations = true; };
        drop_shadow = true; shadow_range = 20;
      };

      animations = {
        enabled = true;
        bezier = [ "wind, 0.05, 0.9, 0.1, 1.05" "overshot, 0.05, 0.9, 0.1, 1.1" ];
        animation = [ "windows, 1, 6, wind, slide" "fade, 1, 10, default" "workspaces, 1, 5, overshot, slidevert" ];
      };

      dwindle = { pseudotile = true; preserve_split = true; };
      input = { kb_layout = "es"; follow_mouse = 1; touchpad.natural_scroll = true; };
      gestures = { workspace_swipe = true; };
      misc = { disable_hyprland_logo = true; vfr = true; vrr = 1; };
    };
  };

  home.packages = with pkgs; [ swww hyprpicker hyprshot hypridle hyprlock ];
}