# 🔱 OMEGA - NixOS Gaming Rice

Elite Hyprland rice optimizado para gaming con Nvidia.

## 🚀 Instalación

### 1. Instala NixOS
Usa el ISO oficial: https://nixos.org/download

### 2. Clona el repositorio
```bash
git clone https://github.com/TU-USUARIO/omega-nix.git ~/omega-nix
cd ~/omega-nix
```

### 3. Genera tu hardware.nix
```bash
sudo nixos-generate-config --show-hardware-config > hosts/omega/hardware.nix
```

### 4. Ajusta la configuración
- `hosts/omega/hardware.nix` - UUIDs de tus discos
- `modules/system/locale.nix` - Tu timezone y keyboard layout
- `modules/system/nvidia.nix` - Si tienes laptop, configura PRIME

### 5. Construye el sistema
```bash
sudo nixos-rebuild switch --flake .#omega
```

### 6. Reinicia y disfruta
```bash
reboot
```

## ⌨️ Keybinds Principales

| Keybind | Acción |
|---------|--------|
| `Super + Return` | Terminal (WezTerm) |
| `Super + D` | Launcher (Rofi) |
| `Super + Q` | Cerrar ventana |
| `Super + F` | Fullscreen |
| `Super + G` | Toggle GameMode (ARES) |
| `Super + Z` | Toggle Zen Mode (ZEUS) |
| `Super + W` | Wallpaper aleatorio (APOLLO) |
| `Print` | Screenshot área |
| `Super + Print` | Grabar pantalla |
| `Super + 1-9` | Cambiar workspace |

## 📁 Estructura

```
omega-nix/
├── flake.nix                 # Entry point
├── hosts/omega/              # Configuración del host
│   ├── configuration.nix
│   └── hardware.nix
├── modules/
│   ├── system/               # Nvidia, audio, fonts
│   └── gaming/               # Steam, gamemode, performance
└── home/                     # Home Manager (dotfiles)
    ├── hyprland/             # Window manager
    ├── eww/                  # Widgets/Bar
    ├── rofi/                 # Launcher
    └── ...
```

## 🎮 Gaming Features

- ✅ Kernel CachyOS (máximo rendimiento)
- ✅ Nvidia optimizado para Wayland
- ✅ Steam + Proton-GE
- ✅ GameMode con toggle rápido
- ✅ MangoHud overlay
- ✅ Ananicy-cpp (prioridades automáticas)
- ✅ BBR congestion control
- ✅ Zram swap

## 🔱 Comandos Útiles

```bash
# Reconstruir sistema
rebuild

# Actualizar flake + rebuild
update

# Limpiar generaciones viejas
clean

# Recargar Hyprland
hr
```

Hecho con ⚡ por un Dios del Gaming.
