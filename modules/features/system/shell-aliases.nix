{
	...
}: {
	flake.nixosModules.shell-aliases = { pkgs, ... }: {
    environment.shellAliases = {
      nswitch = "nh os switch ~/.nix-config -H shogun";
      hswitch = "home-manager switch --flake ~/.nix-config/#mika";
      laz = "lazygit";
    };
  };
}
