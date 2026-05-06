{ config, pkgs, ... }:

{
  services.dunst = {
    enable = true;
    settings = {
      global = {
        width = 350;
        height = 150;
        offset = "15x50";
        origin = "top-right";
        transparency = 10;
        frame_color = "#89b4fa";
        frame_width = 2;
        corner_radius = 12;
        font = "Inter 11";
        padding = 15;
        horizontal_padding = 15;
        icon_position = "left";
        max_icon_size = 64;
        separator_color = "frame";
      };

      urgency_low = {
        background = "#1e1e2e";
        foreground = "#cdd6f4";
        timeout = 5;
      };

      urgency_normal = {
        background = "#1e1e2e";
        foreground = "#cdd6f4";
        timeout = 10;
      };

      urgency_critical = {
        background = "#1e1e2e";
        foreground = "#f38ba8";
        frame_color = "#f38ba8";
        timeout = 0;
      };
    };
  };
}