{
  services.mpris-proxy.enable = true;

  home = {
    username = "alex";
    homeDirectory = "/home/alex";
    sessionPath = ["$HOME/.local/bin" "$HOME/.cargo/bin"];
  };

  systemd.user.startServices = "sd-switch";

  home.stateVersion = "26.05";
}
