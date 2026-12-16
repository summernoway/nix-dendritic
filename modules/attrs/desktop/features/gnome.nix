{ ... }:

{
  flake.nixosModules.gnome: { config, pkgs, ... }:
  {
    services = {
      displayManager.gdm.enable = true;
      desktopManager.gnome.enable = true;
      gnome = {
        games.enable = false;
        core-developer-tools.enable = false;
      };
    };

    environment.gnome.excludePackages = with pkgs; [
    
    ];
  };
}
