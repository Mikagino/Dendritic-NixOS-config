# Umbriel (Noctalia window manager)
# https://docs.noctalia.dev/umbriel/
{
  self,
	inputs,
	...
}: {
	flake.nixosModules.umbriel = { pkgs, ... }: {
    imports = [
      inputs.umbriel.nixosModules.default
    ];
    programs.umbriel.enable = true;
  };

	flake.homeModules.umbriel = {pkgs, ... }: {
    imports = [
      inputs.umbriel.homeModules.default

      # submodules
      self.homeModules.umbriel-effects
      self.homeModules.umbriel-keybinds
    ];
		programs.umbriel = {
      enable = true;
      settings = {
        general.autostart = [ "noctalia" ];

        input = {
          focus.follows_mouse = "sloppy";
          keyboard.layout = "de";
        };
        
        output."AOC 24G1WG4 0x00007449" = {
          mode = "1920x1080@99.930";
          position = [ 0 0 ];
          scale = 1;
          focus_at_startup = true;
        };

        output."Acer Technologies AL1916W L800C0148630" = {
          mode = "1440x900@60.070";
          position = [ 1920 300 ];
          scale = 1;
        };

        window_rule = [
          {
            match.app_id = "^Pomodoro War$";
            default_floating = true;
            windowed_fullscreen = true;
            default_pinned = true;
            default_position = {
              x = 0;
              y = 0;
              anchor = "top_left";
            };
          }
        ];
      };
    };
	};
}