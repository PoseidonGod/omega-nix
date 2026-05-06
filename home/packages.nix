{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    firefox chromium nautilus file-roller mpv imv spotify discord vesktop
    vscode neovim lazygit obs-studio gimp
    eza bat fzf zoxide ripgrep fd jq htop btop fastfetch cpufetch cmatrix
  ];
}