{lib, ...}: {
  nixpkgs.config = {
    allowUnfreePredicate = pkg:
      builtins.elem (lib.getName pkg) [
        "b43-firmware"
        "broadcom-bt-firmware"
        "brother-udev-rule-type1"
        "brscan4"
        "brscan4-etc-files"
        "corefonts"
        "facetimehd-calibration"
        "facetimehd-firmware"
        "nvidia-x11"
        "steam"
        "steam-unwrapped"
        "xone-dongle-firmware"
      ];
  };

  nix = {
    settings = {
      warn-dirty = false;
      auto-optimise-store = true;
      keep-outputs = false;
      experimental-features = ["nix-command" "flakes"];
      trusted-users = ["alex"];
    };
    channel.enable = false;
  };
}
