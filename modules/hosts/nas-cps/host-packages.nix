{
  flake.modules.nixos.nas-cps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [

    ];
  };
}
