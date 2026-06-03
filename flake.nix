{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {inherit system;};
  in {
    packages.${system} = rec {
      singularity-leafs = pkgs.callPackage ./pkgs/singularity-leafs.nix {inherit vetro libsingularity;};
      singularity-files = pkgs.callPackage ./pkgs/singularity-files.nix {inherit vetro libsingularity;};
      vetro = pkgs.callPackage ./pkgs/vetro.nix {};
      libsingularity = pkgs.callPackage ./pkgs/libsingularity.nix {};
    };
  };
}
