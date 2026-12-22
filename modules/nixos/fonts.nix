{pkgs, ...}: {
  fonts = {
    fontconfig.enable = true;
    fontDir.enable = true;
    enableDefaultPackages = true;
    packages = [
      pkgs.corefonts
      pkgs.inter
      pkgs.jetbrains-mono
      pkgs.liberation_ttf
      pkgs.nerd-fonts.jetbrains-mono
      pkgs.noto-fonts
      pkgs.noto-fonts-cjk-sans
      pkgs.noto-fonts-color-emoji
      pkgs.open-sans
    ];
  };
}
