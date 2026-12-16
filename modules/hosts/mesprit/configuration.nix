{ ... }: 

{
  flake.nixosModules.mespritConfiguration = { config, pkgs, ... }: 
  {
    environment.systemPackages = with pkgs; [
      hyfetch
    ];

    services.openssh.enable = true;

    networking.firewall.allowedTCPPorts = [ 22 ];
    networking.firewall.allowedUDPPorts = [ 22 ]; 
  };
}
