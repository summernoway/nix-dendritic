{ ... }: 

{
  flake.nixosModules.userSummer = { ... }:
  {
    users.users.summer = {
      isNormalUser = true;
      extraGroups = [ 
        "wheel"
        "video"
        "render"
        "pipewire"
        "libvirt"
        "jellyfin"
      ];
    };
  };
}
