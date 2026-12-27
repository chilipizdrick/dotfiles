{
  services.mpris-proxy.enable = true;

  home = {
    sessionPath = ["$HOME/.local/bin" "$HOME/.cargo/bin"];
    stateVersion = "26.05";
  };
}
