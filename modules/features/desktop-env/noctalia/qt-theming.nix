{
	inputs,
	...
}: {
	flake.nixosModules.qt-theming = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      kdePackages.qt6ct
    ];
  };

	flake.homeModules.qt-theming = {pkgs, ... }: {
		qt.qt6ctSettings = {
      Appearance = {
        color_scheme = "noctalia";
      };
    };

    programs.umbriel = { # moved out of umbriel config because it belongs to qt6ct
      settings = {
        environment = {
          QT_QPA_PLATFORMTHEME = "qt6ct";
        };
      };
    };
	};
}