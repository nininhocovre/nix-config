{
  flake.modules.nixos.nvidia =
    {
      lib,
      pkgs,
      config,
      ...
    }:
    let
      nvidiaDriverChannel = config.boot.kernelPackages.nvidiaPackages.stable; # stable, latest, beta, etc.
    in
    {

      # Load nvidia driver for Xorg and Wayland
      services.xserver.videoDrivers = [ "nvidia" ]; # or "nvidiaLegacy470", etc.
      # boot.kernelParams = lib.optionals (lib.elem "nvidia" config.services.xserver.videoDrivers) [
      #   "nvidia-drm.modeset=1"
      #   "nvidia_drm.fbdev=1"

      #   "nvidia.NVreg_RegistryDwords=RmEnableAggressiveVblank=1" # Experimental: reduce latency
      # ];
      hardware = {
        nvidia = {
          open = true;
          nvidiaPersistenced = true;
          nvidiaSettings = true;
          powerManagement.enable = true; # Fixes sleep/suspend

          modesetting.enable = true; # Modesetting is required.

          package = nvidiaDriverChannel;
        };
        graphics = {
          enable = true;
          # package = nvidiaDriverChannel;
          enable32Bit = true;
          extraPackages = with pkgs; [
            nvidia-vaapi-driver
            libva-vdpau-driver
            # libvdpau-va-gl
          ];
        };
      };
      nixpkgs.config = {
        nvidia.acceptLicense = true;
      };
      environment.systemPackages = with pkgs; [
        vdpauinfo
        libva-utils
      ];
    };
}
