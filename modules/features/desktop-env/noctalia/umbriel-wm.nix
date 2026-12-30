{
	inputs,
	...
}: {
	flake.nixosModules.umbriel-wm = { pkgs, ... }: {
    imports = [
      inputs.umbriel.nixosModules.default
    ];

    # Umbriel (Noctalia window manager)
    # https://docs.noctalia.dev/umbriel/
    programs.umbriel.enable = true;
  };

	flake.homeModules.umbriel-wm = {pkgs, ... }:
  let
    effectsDirectory = "$HOME/.nix-profile/share/umbriel/effects";
  in {
		programs.umbriel = {
      enable = true;
      settings = {
        general.autostart = [ "noctalia" ];
        layout.gap = 5;
        input = {
          focus.follows_mouse = "sloppy";
          cursor = {
            theme = "Bibata-Modern-Classic"; # round
            # theme = "phinger-cursors-dark";
            # theme = "ComixCursors-Opaque-Red"; # funny comic
            # theme = "NightDiamond-Red"; # cool animated mmorpg (but kinda meh)
            # theme = "Breeze_Hacked"; # not working...
            # theme = "catppuccin-macchiato-mauve-cursors"; # sleek purple
            size = 24;
          };
          keyboard.layout = "de";
        };
        keybinds = {
          # Apps
          "Mod+F1" = "cheatsheet-toggle";
          "Mod+Return" = "spawn kitty";
          "Mod+E" = "spawn luciole";
          "Ctrl+Q" = "window-close";
          "Mod+Shift+S" = "screenshot-region";
          "Ctrl+Shift+A" = "spawn noctalia msg screenshot-annotate";

          # Focus
          "Mod+WheelUp" = "window-focus-left";
          "Mod+WheelDown" = "window-focus-right";

          # Windows
          "Mod+F" = "window-toggle-maximize"; # F for focus
          "Mod+Down" = "window-move-to-workspace-next";
          "Alt+Left" = "window-move-left";
          "Alt+Right" = "window-move-right";

          # Workspaces
          "Mod+Up" = "window-move-to-workspace-previous";
          "Mod+Ctrl+WheelDown" = "workspace-next";
          "Mod+Ctrl+WheelUp" = "workspace-previous";

          # System
          "Mod" = "spawn noctalia msg panel-toggle launcher";

          # Media keys
          "XF86AudioRaiseVolume" = {
            action = "spawn noctalia msg volume-up";
            allow_when_locked = true;
          };
          "XF86AudioLowerVolume" = {
            action = "spawn noctalia msg volume-down";
            allow_when_locked = true;
          };
          "XF86AudioMute" = {
            action = "spawn noctalia msg volume-mute";
            allow_when_locked = true;
            repeat = false;
          };
          "XF86AudioPlay" = { 
            action = "spawn noctalia msg media toggle";
           allow_when_locked = true;
            repeat = false;
          };
          "XF86AudioNext" = { 
            action = "spawn noctalia msg media next";
            allow_when_locked = true;
          };
          "XF86AudioPrev" = {
            action = "spawn noctalia msg media previous";
            allow_when_locked = true;
          };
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

        ### Effects ###
        include = {
          files = [
            "${effectsDirectory}/animation/blood-in/effect.toml"
            "${effectsDirectory}/animation/blood-out/effect.toml"
            "${effectsDirectory}/animation/workspace-noctalia-wave/effect.toml"
            "${effectsDirectory}/animation/fractal-iris/effect.toml"
            "${effectsDirectory}/animation/glitch/effect.toml"
            "${effectsDirectory}/animation/magic/effect.toml"
            "${effectsDirectory}/animation/ink-drain/effect.toml"
            "${effectsDirectory}/animation/signal-break/effect.toml"

            "${effectsDirectory}/window/parchment-dark/effect.toml"

            "${effectsDirectory}/cursor/train-tracks/effect.toml"
            "${effectsDirectory}/cursor/fairy-tail/effect.toml"
            "${effectsDirectory}/cursor/crimson-thread/effect.toml"
            "${effectsDirectory}/cursor/crimson-thread/effect.toml"
            "${effectsDirectory}/cursor/frayed-veil/effect.toml"
          ];
        };

        effects = {
          # cursor = "frayed-veil";
          # window = "window.parchment-dark";
        };

        animation = {
          windows_in.effect = "magic";
          windows_out.effect = "magic";
          workspaces = {
            duration_ms = 500;
            style = "reveal";
            curve = "easeout";
            effect = "workspace-noctalia-wave";
          };
        };
      };
    };
	};
}