# Not working: https://wiki.nixos.org/wiki/Rust
# Current alternative using an overlay: https://github.com/oxalica/rust-overlay
{
	...
}: {
	flake.nixosModules.rust = { pkgs, ... }:
    nixpkgs.overlays = [ rust-overlay.overlays.default ];
    environment.systemPackages = [ pkgs.rust-bin.stable.latest.default ];
}