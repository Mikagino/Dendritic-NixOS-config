{
	...
}: {
	flake.nixosModules.shell-aliases = { pkgs, ... }: {
    environment.shellAliases = {
      nrebuild = "nh os ~/.nix-config -H #shogun";
      hrebuild = "home-manager --flake ~/.nix-config/#mika";
      laz = "lazygit";
    };
  };
}
