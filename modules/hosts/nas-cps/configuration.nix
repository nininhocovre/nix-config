{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.nixosConfigurations.nas-cps = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      inputs.self.modules.nixos.nas-cps
    ];
  };

  flake.modules.nixos.nas-cps = {
    imports = with inputs.self.modules.nixos; [
      nasCpsHardware

      ugreen-nas

      boot
      hardware
      users
      system

      docker

      services
      packages
      security

      intel

      bash
      zsh
      starship

      fonts

      network
      syncthing
      netbird

      nh

      kitty
      nixvim
      yazi
      tmux
      direnv
      lazygit
      fastfetch
      btop
    ];

    networking.hostName = "nas-cps";

    nixpkgs.config.allowUnfree = true;
    system.stateVersion = "25.11"; # Do not change!
  };
}
