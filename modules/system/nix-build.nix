{
  inputs,
  ...
}:
{
  flake.modules.nixos.nix-build =
    { lib, ... }:
    {
      imports = [ inputs.ncro.nixosModules.ncro ];

      nix = {
        settings = {
          download-buffer-size = 200000000;
          #auto-optimise-store = true; # May make rebuilds longer but less size
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          use-xdg-base-directories = false;
          warn-dirty = false;
          keep-outputs = true;
          keep-derivations = true;
        };
        optimise.automatic = true;
      };

      services.ncro = {
        enable = true;
        port = 8081;
        # openFirewall = true;
        settings = {
          fallback_cache = {
            url = "https://cache.nixos.org";
            public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
          };
          upstreams = [
            {
              url = "https://cache.nixos.org";
              priority = 10;
              public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
            }
            {
              url = "https://hyprland.cachix.org";
              priority = 20;
              public_key = "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=";
            }

            {
              url = "https://noctalia.cachix.org";
              priority = 20;
              public_key = "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=";
            }

            {
              url = "https://nix-community.cachix.org";
              priority = 30;
              public_key = "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=";
            }
            {
              url = "https://cachix.cachix.org";
              priority = 30;
              public_key = "cachix.cachix.org-1:eWNHQldwUO7G2VkjpnjDbWwy4KQ/HNxht7H4SSoMckM=";
            }
            {
              url = "https://chaotic-nyx.cachix.org/";
              priority = 30;
              public_key = "chaotic-nyx.cachix.org-1:HfnXSw4pj95iI/n17rIDy40agHj12WfF+Gqk6SonIT8=";
            }
            {
              url = "https://nix-gaming.cachix.org/";
              priority = 30;
              public_key = "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4=";
            }

          ];
          logging.timestamps = false;
        };
      };

      # NOTE: ncro needs to be the *only* substituter if you wish to benefit
      # from its capabilities fully. If there are other substituters in your
      # list, or if you don't mkForce this option, ncro will perform less
      # efficiently.
      nix.settings.substituters = lib.mkForce [ "http://localhost:8081" ];
    };
}
