{
  pkgs,
  inputs',
  self',
  ...
}: {
  programs.carapace.enable = true;
  programs.command-not-found.enable = false;
  programs.eza.enable = true;
  programs.fzf.enable = true;
  programs.prismlauncher.enable = true;
  # programs.zed-editor.enable = true;

  home.packages = [
    pkgs.coppwr
    pkgs.easyeffects
    pkgs.imv
    pkgs.qbittorrent
    pkgs.ripdrag
    pkgs.telegram-desktop

    inputs'.hijacker.packages.hijacker
    self'.packages.helium-browser

    (pkgs.symlinkJoin {
      name = "onlyoffice-desktopeditors";
      paths = [pkgs.onlyoffice-desktopeditors];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/onlyoffice-desktopeditors \
          --add-flags "--system-title-bar"
      '';
    })
  ];
}
