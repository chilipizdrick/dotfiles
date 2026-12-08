{
  boot.kernelParams = ["quiet" "systemd.show_status=auto" "rd.udev.log_level=3"];
  boot.consoleLogLevel = 3;

  boot.loader = {
    timeout = 0;
    efi.canTouchEfiVariables = true;
    systemd-boot = {
      enable = true;
      editor = true;
      configurationLimit = 3;
    };
  };
}
