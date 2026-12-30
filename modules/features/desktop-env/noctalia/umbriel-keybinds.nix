# Umbriel (Noctalia window manager)
# https://docs.noctalia.dev/umbriel/
{
  self,
	inputs,
	...
}: {
	flake.homeModules.umbriel-keybinds = {pkgs, ... }: {
		programs.umbriel = {
      settings = {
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
      };
    };
	};
}