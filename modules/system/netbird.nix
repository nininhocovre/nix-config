{ lib, ... }: {
  flake.modules.nixos.netbird = { pkgs, config, ... }: {
    options = {
      local.netbird.use-ui = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Installs the netbird ui";
      };
    };

    config =
      let
        package = if (config.local.netbird.use-ui) then pkgs.netbird-ui else pkgs.netbird;
      in
      {
        services.netbird.enable = true;
        environment.systemPackages = [ package ];
      };
  };
}
