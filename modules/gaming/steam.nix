{ config, pkgs, ... }:

{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    extraCompatPackages = with pkgs; [ proton-ge-bin ];
  };

  environment.sessionVariables.STEAM_EXTRA_COMPAT_TOOLS_PATHS = "$HOME/.steam/root/compatibilitytools.d";

  environment.systemPackages = with pkgs; [
    lutris heroic bottles wineWowPackages.staging winetricks
    protonup-qt protontricks mangohud goverlay antimicrox gamescope
  ];

  hardware.steam-hardware.enable = true;
  hardware.xpadneo.enable = true;
  hardware.xone.enable = true;
}