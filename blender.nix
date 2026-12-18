{
  perSystem = {
    pkgs,
    config,
    ...
  }: {
    packages.blender-bin = pkgs.callPackage ({
      fetchurl,
      lib,
      stdenv,
      undmg,
    }: let
      pname = "blender-bin";
      version = "5.3.1";
      meta = {
        inherit (pkgs.blender.meta) license homepage description mainProgram longDescription;
        platforms = [
          "aarch64-darwin"
        ];
      };
    in
      stdenv.mkDerivation rec {
        inherit pname version meta;

        src = fetchurl {
          url = "https://mirrors.iu13.net/blender/release/Blender5.3/blender-${version}-macos-arm64.dmg";
          hash = "sha256-BgM/i1eofcKc2TrQBGy5uKq/3MfwNBS/MdZSZw2nKI8=";
        };
        dontBuild = true;
        dontStrip = true;

        nativeBuildInputs = [
          undmg
        ];
        sourceRoot = "Blender.app";

        installPhase = ''
          runHook preInstall
          mkdir -p "$out/Applications/Blender.app"
          cp -r * "$out/Applications/Blender.app/"
          runHook postInstall
        '';
      }) {};
  };
}
