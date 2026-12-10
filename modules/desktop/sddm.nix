{
  flake.modules.nixos.sddm =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      sddmTheme = "astronaut";
      sddm-astronaut = pkgs.sddm-astronaut.override {
        embeddedTheme = "${sddmTheme}";
        themeConfig = {
          PartialBlur = "false";
          FormPosition = "center"; # left, center, right
        };
      };
      sddmDependencies = [
        sddm-astronaut
        pkgs.kdePackages.qtsvg # Sddm Dependency
        pkgs.kdePackages.qtmultimedia # Sddm Dependency
        pkgs.kdePackages.qtvirtualkeyboard # Sddm Dependency
      ];
    in
    {
      services.displayManager = {
        sddm = {
          enable = true;
          wayland.enable = true;
          enableHidpi = true;
          autoNumlock = true;
          package = lib.mkForce pkgs.kdePackages.sddm;
          extraPackages = sddmDependencies;
          settings.Theme.CursorTheme = "Bibata-Modern-Classic";
          theme = "sddm-astronaut-theme";
        };
      };

      environment.systemPackages = sddmDependencies;
    };
}
