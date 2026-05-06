{ config, pkgs, ... }:

{
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      (nerdfonts.override { fonts = [ "JetBrainsMono" "FiraCode" "Iosevka" ]; })
      inter lexend rubik material-design-icons font-awesome noto-fonts-cjk noto-fonts-emoji
    ];
    fontconfig.defaultFonts = {
      serif = [ "Noto Serif" ]; sansSerif = [ "Inter" ];
      monospace = [ "JetBrainsMono Nerd Font" ]; emoji = [ "Noto Color Emoji" ];
    };
  };
}