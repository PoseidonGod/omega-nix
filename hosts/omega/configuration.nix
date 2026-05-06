{ config, pkgs, inputs, ... }:

{
  boot = {
    loader = { systemd-boot.enable = true; efi.canTouchEfiVariables = true; };
    kernelPackages = pkgs.linuxPackages_cachyos;
    kernelParams = [ "nvidia_drm.modeset=1" "nvidia_drm.fbdev=1" "nowatchdog" "mitigations=off" "preempt=full" ];
    initrd.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];
  };

  networking = { hostName = "omega"; networkmanager.enable = true; };

  users.users.omega = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "gamemode" "input" ];
    shell = pkgs.zsh;
  };

  programs = { zsh.enable = true; dconf.enable = true; hyprland = { enable = true; xwayland.enable = true; }; };

  services = {
    xserver.enable = false;
    greetd = { enable = true; settings.default_session = { command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --remember --cmd Hyprland"; user = "greeter"; }; };
    dbus.enable = true;
  };

  xdg.portal = { enable = true; extraPortals = [ pkgs.xdg-desktop-portal-hyprland ]; };

  environment.sessionVariables = {
    XDG_SESSION_TYPE = "wayland"; XDG_CURRENT_DESKTOP = "Hyprland";
    LIBVA_DRIVER_NAME = "nvidia"; __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    GBM_BACKEND = "nvidia-drm"; NVD_BACKEND = "direct"; WLR_NO_HARDWARE_CURSORS = "1";
    QT_QPA_PLATFORM = "wayland"; GDK_BACKEND = "wayland,x11";
    MOZ_ENABLE_WAYLAND = "1"; NIXOS_OZONE_WL = "1";
  };

  environment.systemPackages = with pkgs; [
    git wget curl unzip ripgrep fd btop neofetch
    wl-clipboard cliphist grim slurp swappy wf-recorder libnotify xdg-utils
  ];

  nix = {
    settings = { experimental-features = [ "nix-command" "flakes" ]; auto-optimise-store = true; };
    gc = { automatic = true; dates = "weekly"; options = "--delete-older-than 7d"; };
  };

  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "24.05";
}