# Not working: https://wiki.nixos.org/wiki/Rust
# Current alternative using an overlay: https://github.com/oxalica/rust-overlay
{
	...
}: {
	flake.nixosModules.rust = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      rustc
      cargo
      gcc
      pkg-config
    ];
  };
}