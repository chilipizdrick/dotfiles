{
  pkgs,
  lib,
  ...
}: {
  time.timeZone = "Europe/Moscow";

  programs.fish.enable = true;

  services.gvfs.enable = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  services.gnome.gnome-keyring.enable = true;
  programs.nix-ld.enable = true;
  security.polkit.enable = true;

  # Allow discovery of connected monitors
  hardware.i2c.enable = true;

  # Limit max size of systemd journal
  services.journald.settings.Journal.SystemMaxUse = "500M";

  services.speechd.enable = lib.mkForce false;

  # Disable NixOS manual and such
  documentation.enable = false;

  system.stateVersion = "26.05";
}
