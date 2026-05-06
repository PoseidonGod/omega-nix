{ config, pkgs, ... }:

{
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true; alsa.enable = true; alsa.support32Bit = true;
    pulse.enable = true; jack.enable = true;
    extraConfig.pipewire."context.properties" = { "default.clock.rate" = 48000; "default.clock.quantum" = 512; };
    wireplumber.enable = true;
  };

  environment.systemPackages = with pkgs; [ pavucontrol pamixer playerctl helvum ];
}