{ ... }:

{
  flake.nixosModules.duxShell = { config, pkgs, ... }:
  {
    programs.dux-shell = {
      enable = true;
      package = pkgs.dux-shell;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
    };
  };
}
