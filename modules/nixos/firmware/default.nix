{
  hardware.bluetooth.enable = true;

  services.libinput.enable = true;

  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.backend = "iwd";
  networking.wireless.iwd.settings.Settings.AutoConnect = false;
  systemd.services.NetworkManager-wait-online.enable = false;

  hardware.enableAllFirmware = true;
}
