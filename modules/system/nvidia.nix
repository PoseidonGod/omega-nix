{ config, pkgs, ... }:

{
  hardware.opengl = {
    enable = true; driSupport = true; driSupport32Bit = true;
    extraPackages = with pkgs; [ nvidia-vaapi-driver vaapiVdpau libvdpau-va-gl ];
    extraPackages32 = with pkgs.pkgsi686Linux; [ nvidia-vaapi-driver ];
  };

  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    modesetting.enable = true;
    powerManagement.enable = true;
    nvidiaSettings = true;
    # LAPTOPS OPTIMUS - descomenta y usa: lspci | grep VGA
    # prime.offload = { enable = true; enableOffloadCmd = true; };
    # prime.intelBusId = "PCI:0:2:0"; prime.nvidiaBusId = "PCI:1:0:0";
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  environment.systemPackages = with pkgs; [ nvtopPackages.nvidia vulkan-tools glxinfo libva-utils ];
}