{pkgs, ...}: {
  services.tailscale = {
    enable = true;
    useRoutingFeatures = "client";
  };

  home-manager.users.alex = {
    services.tailscale-systray = {
      enable = true;
      theme = "dark:nobg";
    };
  };

  environment.systemPackages = [pkgs.tailscale];
}
