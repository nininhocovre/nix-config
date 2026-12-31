{
  self,
  inputs,
  pkgs,
  ...
}:
{
  flake.modules.nixos.system =
    { config, ... }:
    let
      vars = config.hostVariables;
    in
    {
      # imports = [ inputs.nix-index-database.nixosModules.nix-index ];
      imports = [ inputs.self.modules.nixos.nix-build ];

      programs = {
        # nix-index-database.comma.enable = true;
        gnupg.agent = {
          enable = true;
          enableSSHSupport = true;
        };
      };
      services.xserver = {
        enable = false;
        excludePackages = with pkgs; [ xterm ];
        exportConfiguration = true; # Make sure /etc/X11/xkb is populated so localectl works correctly
        xkb = {
          layout = "us";
          variant = "intl";
        };
      };
      time.timeZone = "America/Sao_Paulo";
      i18n.defaultLocale = "en_US.UTF-8";
      i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_US.UTF-8";
        LC_IDENTIFICATION = "en_US.UTF-8";
        LC_MEASUREMENT = "en_US.UTF-8";
        LC_MONETARY = "en_US.UTF-8";
        LC_NAME = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_PAPER = "en_US.UTF-8";
        LC_TELEPHONE = "en_US.UTF-8";
        LC_TIME = "en_US.UTF-8";
      };
      environment.variables = {
        templates = "${self}/dev-shells";
        NIXOS_OZONE_WL = "1";

        # These are the defaults, and xdg.enable does set them, but due to load
        # order, they're not set before environment.variables are set, which could
        # cause race conditions.
        XDG_CACHE_HOME = "$HOME/.cache";
        XDG_CONFIG_HOME = "$HOME/.config";
        XDG_DATA_HOME = "$HOME/.local/share";
        XDG_BIN_HOME = "$HOME/.local/bin";
      };

      console.keyMap = "us-acentos";
    };
}
