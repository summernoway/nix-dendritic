{
  description = "multi-host dendritic nixos configuration flake";
  
  inputs = {
    # nixpkgs and nixpkgs unstable. latter used on gaming system
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    # dendritic requirements
    # flake-parts = splits flake.nix into focused units, each in their own file
    flake-parts.url = "github:hercules-ci/flake-parts";
    # import-tree = imports every module in a flake repo recursively
    import-tree.url = "github:denful/import-tree";
  };
     
  # outputs set configures import-tree to work with this repo, taken from import-tree wiki
  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; }
    (inputs.import-tree ./modules);  
}
