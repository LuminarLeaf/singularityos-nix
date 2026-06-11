{
  outputs = {self, ...} @ args: let
    inputs = (import ./.tack) {
      overrides = args.tackOverrides or {};
    };
    system = "x86_64-linux";
    pkgs = import inputs.nixpkgs {inherit system;};
  in {
    packages.${system} = rec {
      singularity-leafs = pkgs.callPackage ./pkgs/singularity-leafs.nix {inherit inputs vetro libsingularity;};
      singularity-files = pkgs.callPackage ./pkgs/singularity-files.nix {inherit inputs vetro libsingularity;};
      vetro = pkgs.callPackage ./pkgs/vetro.nix {inherit inputs;};
      libsingularity = pkgs.callPackage ./pkgs/libsingularity.nix {inherit inputs;};
    };
  };
}
