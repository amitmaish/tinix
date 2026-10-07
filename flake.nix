{
  description = "more nix stuffs";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {flake-parts, ...}:
    flake-parts.lib.mkFlake {inherit inputs;} {
      imports = [
        ./8bitdo.nix
        ./blender.nix
        ./cargo_nice_plug
        ./emulator.nix
        ./indestructabletype.nix
        ./rust_shell.nix
        ./tom7fonts
        inputs.flake-parts.flakeModules.easyOverlay
      ];
      systems = ["x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin"];
      perSystem = {
        config,
        self',
        inputs',
        pkgs,
        system,
        ...
      }: {
        _module.args.pkgs = import inputs.nixpkgs {
          inherit system;
          overlays = [
            inputs.rust-overlay.overlays.default
          ];
          config = {};
        };

        overlayAttrs = {
          inherit
            (config.packages)
            _8bitdo_ultimate_v2
            azahar-bin
            blender-bin
            cargo-nice-plug
            cemu-bin
            ukmm-bin
            ;
          tinix-fonts = (config.packages).fonts;
        };
        packages.fonts = pkgs.buildEnv {
          name = "tinix";
          paths = with config.packages; [
            indestructable-type
            tom7-fonts
          ];
        };
      };
    };
}
