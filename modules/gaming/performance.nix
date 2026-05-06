{ config, pkgs, ... }:

{
  services.ananicy = { enable = true; package = pkgs.ananicy-cpp; rulesProvider = pkgs.ananicy-rules-cachyos; };
  services.earlyoom = { enable = true; freeMemThreshold = 5; enableNotifications = true; };
  services.irqbalance.enable = true;
  services.fstrim.enable = true;

  zramSwap = { enable = true; algorithm = "zstd"; memoryPercent = 50; };

  boot.kernel.sysctl = {
    "vm.swappiness" = 10; "vm.vfs_cache_pressure" = 50;
    "net.ipv4.tcp_fastopen" = 3; "net.ipv4.tcp_congestion_control" = "bbr";
    "fs.inotify.max_user_watches" = 524288;
  };

  boot.kernelModules = [ "tcp_bbr" ];
  services.dbus.implementation = "broker";

  security.pam.loginLimits = [
    { domain = "*"; type = "soft"; item = "nofile"; value = "1048576"; }
    { domain = "@gamemode"; type = "soft"; item = "nice"; value = "-20"; }
  ];
}