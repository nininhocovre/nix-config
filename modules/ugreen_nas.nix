{ inputs, ... }: {
  flake.modules.nixos.ugreen-nas = { ... }: {

    imports = [ inputs.ugreen-leds.nixosModules.default ];

    services.ugreen-leds = {
      enable = true;
      kernelModule.enable = true;
      probeLeds.enable = true;
      diskMonitor = {
        enable = true;
        checkZpool = false;
      };
      networkMonitor = {
        enable = true;
        interfaces = [ "enp2s0" ];
      };
    };
  };
}
