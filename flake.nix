{
  description = "Bob Neovim version manager packaged with Nix flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        bob = pkgs.rustPlatform.buildRustPackage rec {
          pname = "bob";
          version = "2.6.0";

          src = pkgs.fetchFromGitHub {
            owner = "MordechaiHadad";
            repo = "bob";
            rev = "v${version}";
            sha256 = "sha256-8yWF/2RjS6Rb9D0rGW8vCJ3MJdPPMw7yvMFfFv6I1H4=";
          };

          cargoSha256 = "sha256-YrDbDz7HgB6nBhEXh7VWlsQG8EQQJvt5Sm5Ub8dVgxk=";

          nativeBuildInputs = with pkgs; [ pkg-config ];
          buildInputs = with pkgs; [ openssl ] ++ lib.optionals stdenv.isDarwin [
            darwin.apple_sdk.frameworks.Security
            darwin.apple_sdk.frameworks.SystemConfiguration
          ];

          meta = with pkgs.lib; {
            description = "A version manager for neovim";
            homepage = "https://github.com/MordechaiHadad/bob";
            license = licenses.mit;
            maintainers = [ ];
          };
        };
      in
      {
        packages = {
          default = bob;
          bob = bob;
        };

        apps = {
          default = flake-utils.lib.mkApp {
            drv = bob;
          };
          bob = flake-utils.lib.mkApp {
            drv = bob;
          };
        };

        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            bob
            neovim
          ];
        };
      });
}