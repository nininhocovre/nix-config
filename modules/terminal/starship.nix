{ inputs, ... }:
{
  flake.modules.nixos.starship = {
    home-manager.sharedModules = [ inputs.self.modules.homeManager.starship ];
  };

  flake.modules.homeManager.starship = {
    programs.starship = {
      enable = true;
      # presets = [ "catppuccin-powerline" ];
      settings = {
        add_newline = false;

        nix_shell = {
          symbol = "❄️ ";
          format = "[$symbol]($style)";
        };

      };
    };
  };
}
