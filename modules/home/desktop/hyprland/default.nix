{
  pkgs,
  inputs',
  self',
  ...
}: {
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    systemd.enable = false;
    extraConfig = builtins.readFile ./config.lua;
  };

  home.sessionVariables = {
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
    NIXOS_OZONE_WL = "1";
  };

  home.packages = [
    pkgs.hyprpicker
    pkgs.libnotify
    pkgs.procps
    pkgs.uwsm
    pkgs.wl-clipboard
    pkgs.luciole

    inputs'.wroomer.packages.wroomer-wayland
    self'.packages.daemonologist
  ];
}
