{
	inputs,
	self,
	...
}: {
	flake.nixosModules.stylix = {pkgs, ... }: {
    imports = [
			inputs.stylix.nixosModules.stylix
		];

		# Wallpaper
		stylix = {
			enable = true;
			polarity = "dark";
			base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyodark-terminal.yaml";

			fonts.sizes.applications = 10;

			image = pkgs.fetchurl {
				url = "https://wallpapercat.com/download/5826687";
				hash = "sha256-cXYtDGNe3IlgQITqSaJExdb7A4psAlCuIl/WnsAXbVY=";
			};
		};
	};
}