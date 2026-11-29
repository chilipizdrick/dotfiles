{pkgs, ...}: {
  nixpkgs.overlays = [
    (final: prev: {
      brscan4 = prev.brscan4.overrideAttrs (old: {
        passthru =
          (old.passthru or {})
          // {
            saneBackendNames = ["brother4"];
          };
      });
    })
  ];

  services.printing.enable = true;
  services.printing.drivers = [pkgs.brlaser];
  environment.systemPackages = [pkgs.simple-scan];

  hardware.sane = {
    enable = true;
    brscan4.enable = true;
    disabledDefaultBackends = ["v4l"];
  };
}
