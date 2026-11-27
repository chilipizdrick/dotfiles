{pkgs, ...}: {
  programs.mpv = {
    enable = true;
    config.gpu-context = "wayland";
    bindings = {
      "Ctrl+s" = "seek 89 exact";
      "Ctrl+Shift+s" = "seek -89 exact";
    };
    scripts = [pkgs.mpvScripts.mpris];
  };
}
