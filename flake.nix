{
  description = "Hyperfile flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs = { nixpkgs, ... }: let
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];

    forAllPlatforms = f:
      nixpkgs.lib.genAttrs platforms (system:
        f nixpkgs.legacyPackages.${system}
      );
  in {
    devShells = forAllPlatforms (pkgs: {
      default = pkgs.mkShell {
        packages = with pkgs; [
          git
          nixd
          nixfmt

          clang-tools
          lldb
          cmake
          ninja
        ];

        buildInputs = with pkgs; [
          spdlog
          fmt
          ftxui
        ];
      };
    });
  };
}
