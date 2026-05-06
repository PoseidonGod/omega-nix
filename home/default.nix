{ config, pkgs, inputs, ... }:

{
  imports = [ ./hyprland ./eww ./rofi ./wezterm ./dunst ./scripts.nix ./packages.nix ./shell.nix ];

  home = { username = "omega"; homeDirectory = "/home/omega"; stateVersion = "24.05"; };
  programs.home-manager.enable = true;

  xdg = { enable = true; userDirs = { enable = true; createDirectories = true; }; };

  home.pointerCursor = { name = "Bibata-Modern-Classic"; package = pkgs.bibata-cursors; size = 24; gtk.enable = true; };

  gtk = {
    enable = true;
    theme = { name = "Catppuccin-Mocha-Standard-Blue-Dark"; package = pkgs.catppuccin-gtk.override { accents = [ "blue" ]; variant = "mocha"; }; };
    iconTheme = { name = "Papirus-Dark"; package = pkgs.papirus-icon-theme; };
  };

  qt = { enable = true; platformTheme.name = "gtk"; style.name = "kvantum"; };
}