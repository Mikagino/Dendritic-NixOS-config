# Source: https://wiki.nixos.org/wiki/Rust
{
	...
}: {
	flake.nixosModules.rust = { pkgs, ... }:
    pkgs.callPackage ({
      mkShell,
      cargo,
      rustc,
      rustPlatform,
      pkg-config,
    }:
    mkShell {
      strictDeps = true;
      nativeBuildInputs = [
        cargo
        rustc
        rustPlatform.bindgenHook
        pkg-config
      ];
    }
  ) { };
}