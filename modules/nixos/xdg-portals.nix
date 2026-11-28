{
  xdg.portal = {
    enable = true;
    config.common = {
      default = ["gtk"];
      "org.freedesktop.impl.portal.FileChooser" = ["luciole" "gtk"];
      "org.freedesktop.impl.portal.ScreenCast" = ["hyprland"];
      "org.freedesktop.impl.portal.Screenshot" = ["hyprland"];
      "org.freedesktop.impl.portal.GlobalShortcuts" = ["hyprland"];
      "org.freedesktop.impl.portal.InputCapture" = ["hyprland"];
    };
  };
}
