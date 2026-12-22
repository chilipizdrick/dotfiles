{lib, ...}: let
  nvim = "nvim-open.desktop";
  zathura = "org.pwmt.zathura.desktop";
  onlyoffice = "onlyoffice-desktopeditors.desktop";
  helium = "helium.desktop";
  imv = "imv.desktop";
  mpv = "mpv.desktop";

  bind = app: types: lib.genAttrs types (_: app);

  nvimTypes = [
    "text/plain"
    "application/octet-stream"
    "application/x-zerosize"
    "inode/x-empty"

    "text/markdown"
    "text/csv"
    "text/tab-separated-values"

    "text/x-python"
    "text/x-script.python"
    "text/x-nix"
    "text/x-lua"
    "text/x-rust"
    "text/x-c"
    "text/x-csrc"
    "text/x-chdr"
    "text/x-c++"
    "text/x-c++src"
    "text/x-c++hdr"
    "text/x-java"
    "text/x-makefile"
    "text/x-shellscript"
    "application/x-shellscript"
    "application/json"
    "application/toml"
    "application/x-yaml"
    "text/yaml"
    "application/xml"
    "text/xml"
    "text/css"
    "text/javascript"
    "application/javascript"
    "text/x-typst"
    "text/x-tex"
    "text/x-diff"
    "text/x-patch"
    "text/x-log"
  ];

  msOfficeTypes = [
    "application/msword"
    "application/msword-template"
    "application/vnd.ms-word.document.macroEnabled.12"
    "application/vnd.ms-word.template.macroEnabled.12"
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
    "application/vnd.openxmlformats-officedocument.wordprocessingml.template"
    "application/rtf"
    "text/rtf"

    "application/vnd.ms-excel"
    "application/vnd.ms-excel.sheet.macroEnabled.12"
    "application/vnd.ms-excel.sheet.binary.macroEnabled.12"
    "application/vnd.ms-excel.template.macroEnabled.12"
    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
    "application/vnd.openxmlformats-officedocument.spreadsheetml.template"

    "application/vnd.ms-powerpoint"
    "application/vnd.ms-powerpoint.presentation.macroEnabled.12"
    "application/vnd.ms-powerpoint.slideshow.macroEnabled.12"
    "application/vnd.ms-powerpoint.template.macroEnabled.12"
    "application/vnd.openxmlformats-officedocument.presentationml.presentation"
    "application/vnd.openxmlformats-officedocument.presentationml.slideshow"
    "application/vnd.openxmlformats-officedocument.presentationml.template"

    "application/vnd.ms-xpsdocument"
    "application/vnd.ms-visio.drawing.main+xml"
    "application/vnd.ms-visio.drawing.macroEnabled.main+xml"
    "application/vnd.ms-visio.stencil.main+xml"
    "application/vnd.ms-visio.stencil.macroEnabled.main+xml"
    "application/vnd.ms-visio.template.main+xml"
    "application/vnd.ms-visio.template.macroEnabled.main+xml"
  ];
in {
  xdg.desktopEntries.nvim-open = {
    name = "Neovim";
    exec = "alacritty -e nvim %F";
    icon = "nvim";
    terminal = false;
    noDisplay = true;
    mimeType = nvimTypes;
  };

  xdg.mimeApps = {
    enable = true;

    associations.removed = {
      "text/plain" = onlyoffice;
      "text/markdown" = onlyoffice;
      "text/csv" = onlyoffice;
      "text/tab-separated-values" = onlyoffice;
      "application/pdf" = onlyoffice;
    };

    defaultApplications =
      (bind nvim nvimTypes)
      // (bind onlyoffice msOfficeTypes)
      // {
        "x-scheme-handler/terminal" = "Alacritty.desktop";

        "x-scheme-handler/http" = helium;
        "x-scheme-handler/https" = helium;
        "x-scheme-handler/about" = helium;
        "x-scheme-handler/unknown" = helium;

        "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
        "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";

        "x-scheme-handler/spotify" = "spotify.desktop";

        "inode/directory" = "dev.noctalia.luciole.desktop";

        "application/pdf" = zathura;

        "image/png" = imv;
        "image/jpg" = imv;
        "image/jpeg" = imv;
        "image/webp" = imv;
        "image/gif" = imv;
        "image/svg+xml" = imv;

        "video/mp4" = mpv;
        "video/x-matroska" = mpv;
        "video/mkv" = mpv;
        "video/webm" = mpv;
        "video/x-msvideo" = mpv;
        "video/avi" = mpv;
        "audio/aac" = mpv;
        "audio/mpeg" = mpv;
        "audio/ogg" = mpv;
        "audio/wav" = mpv;
        "audio/flac" = mpv;
        "audio/m4a" = mpv;
        "audio/opus" = mpv;
        "audio/mp3" = mpv;
        "audio/webm" = mpv;
      };
  };

  xdg.terminal-exec = {
    enable = true;
    settings = {
      default = ["Alacritty.desktop"];
    };
  };
}
