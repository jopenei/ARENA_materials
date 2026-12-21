# flake.nix im ARENA-Ordner
{
  description = "ARENA dev shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.python313 pkgs.uv ];

        env.LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
          pkgs.stdenv.cc.cc.lib
          pkgs.zlib
        ] + ":/run/opengl-driver/lib";

        shellHook = ''
          [ -d .venv ] && source .venv/bin/activate
        '';
      };
    };
}
