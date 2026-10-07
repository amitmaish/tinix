{
  perSystem = {
    pkgs,
    config,
    ...
  }: {
    packages.cargo-nice-plug = pkgs.rustPlatform.buildRustPackage {
      name = "cargo-nice-plug";

      src = pkgs.fetchFromCodeberg {
        owner = "RustAudio";
        repo = "nice-plug";
        tag = "v0.4.2";
        hash = "sha256-YgezdyOG7BauObs29Wf6rU/sr0QdhmkQfjnYduLLBwE=";
      };

      cargoLock = {
        lockFile = ./Cargo.lock;
        allowBuiltinFetchGit = true;
      };

      cargoPatches = [
        ./Cargo.lock.patch
      ];

      buildPhase = ''
        cargo build --release --package cargo-nice-plug
      '';

      installPhase = ''
        mkdir -p $out/bin
        cp target/release/cargo-nice-plug $out/bin/
      '';
    };
  };
}
