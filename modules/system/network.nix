{
  flake.modules.nixos.network =
    { config, pkgs, ... }:
    let
      hostname = config.hostVariables.hostname;
    in
    {
      networking = {
        networkmanager.enable = true;
        # wireless.enable = true; # Enables wireless support via wpa_supplicant.

        firewall = {
          enable = true;
          allowedTCPPorts = [
            22 # SSH (Secure Shell) - remote access
            # 80 # HTTP - web traffic
            # 443 # HTTPS - encrypted web traffic
          ];
          allowedUDPPorts = [
            # 59010 # Custom application port
          ];
        };
      };

      environment.systemPackages = with pkgs; [
        iproute2
      ];
    };
}
