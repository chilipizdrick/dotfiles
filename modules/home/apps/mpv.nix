{pkgs, ...}: {
  programs.mpv = {
    enable = true;
    bindings = {
      "Ctrl+s" = "seek 89 exact";
      "Ctrl+Shift+s" = "seek -89 exact";
    };
    scripts = [pkgs.mpvScripts.mpris];
  };

  xdg.configFile."mpv/mpv.conf".text = ''
    ao=pipewire
    audio-device=auto
    gpu-context=wayland
  '';
}
