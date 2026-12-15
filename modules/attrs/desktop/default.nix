# group of shared modules that i use in graphical systems (desktop).
{ self, ... }:

{
  flake.nixosModules.desktop = {...}: 
    let 
      modules = with self.nixosModules; [
        
      ];
    in 

  {
    imports = modules;
  };
}
