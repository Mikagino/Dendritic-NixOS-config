{
	inputs,
	...
}: {
	flake.nixosModules.netrc = { pkgs, ... }: {
		extra-sandbox-paths = /etc/nix/netrc;
		NIX_CURL_FLAGS="--netrc-file /etc/nix/netrc” nix build --store /tmp/store -L -v";
  };
}