{
	inputs,
	...
}: {
	flake.homeModules.stylix = {pkgs, ... }: {
    imports = [
			inputs.stylix.homeModules.stylix
		];

		# Wallpaper
		stylix.image = pkgs.fetchurl {
			url = "https://wallpaperaccess.com/download/nixos-23970561";
			hash = "";
		};
	};
}