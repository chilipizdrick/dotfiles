{pkgs, ...}: {
  home.sessionVariables.PLASMA_INTEGRATION_USE_PORTAL = "1";
  systemd.user.sessionVariables.PLASMA_INTEGRATION_USE_PORTAL = "1";

  qt = {
    enable = true;
    platformTheme = {
      name = "kde";
      package = pkgs.kdePackages.plasma-integration;
    };
    style = {
      name = "breeze";
      package = pkgs.kdePackages.breeze;
    };
  };
}
