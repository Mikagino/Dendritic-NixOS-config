{
	inputs,
	...
}: {
	flake.nixosModules.netrc = { pkgs, ... }: {
		nix.settings.extra-sandbox-paths = [ "/etc/nix/netrc" ];
		environment.variables = {
			NIX_CURL_FLAGS=''"--netrc-file /etc/nix/netrc" nix build --store /tmp/store -L -v'';
		};
  };
}