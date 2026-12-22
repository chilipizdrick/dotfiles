{inputs, ...}: {
  imports = [
    inputs.happ-nix.nixosModules.default
  ];

  programs.happ = {
    enable = true;
    tunMode.enable = true;
  };
}
