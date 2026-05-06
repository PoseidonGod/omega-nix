{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland.settings = {
    windowrulev2 = [
      "float, class:^(pavucontrol)$" "float, class:^(imv)$" "float, title:^(Open File)$"
      "fullscreen, class:^(steam_app_.*)$" "immediate, class:^(steam_app_.*)$"
      "noblur, class:^(steam_app_.*)$"
      "workspace 2, class:^(firefox)$" "workspace 3, class:^(code)$"
      "workspace 4, class:^(discord)$" "workspace 5, class:^(steam)$"
      "opacity 0.95, class:^(wezterm)$"
    ];
    layerrule = [ "blur, rofi" "blur, eww" ];
  };
}