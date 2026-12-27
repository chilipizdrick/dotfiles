{
  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    powerManagement.enable = true;
    open = true;
    nvidiaSettings = false;
  };
}
