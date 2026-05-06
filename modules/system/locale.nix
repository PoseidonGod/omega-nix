{ config, pkgs, ... }:

{
  time.timeZone = "Europe/Madrid";  # Cambia a tu zona horaria
  i18n.defaultLocale = "es_ES.UTF-8";
  console.keyMap = "es";  # Cambia a tu layout de teclado
}