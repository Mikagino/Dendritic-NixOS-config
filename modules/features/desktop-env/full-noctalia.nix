# https://mangowm.github.io/docs/wm/nix-options/
# https://wiki.nixos.org/wiki/Mango
# https://github.com/mangowm/mango/wiki/
{
  self,
	inputs,
	...
}: {
  ########################
  ##### NixOS module #####
  ########################
  flake.nixosModules.full-noctalia = { pkgs, ... }: {
    imports = [
      inputs.noctalia.nixosModules.default
      inputs.noctalia-greeter.nixosModules.default
      inputs.luciole.nixosModules.default
      inputs.umbriel.nixosModules.default
      inputs.qtengine.nixosModules.default
    ];

    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        cursor = {
          theme = "Bibata-Modern-Ice";
          size = 24;
          path = pkgs.bibata-cursors;
        };
      };
    };

    environment.systemPackages = with pkgs; [
      kitty # Terminal emulator
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default # noctalia
      # loupe # Image viewer
      nomacs # Alternative, stronger image viewer

      kdePackages.qt6ct # global qt theming

      imagemagick # for the thumbnail setter script

      # catppuccin-cursors.macchiatoMauve # custom cursor
      # nightdiamond-cursors
      # breeze-hacked-cursor-theme
    ];

    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true; # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
    };

    # Luciole (Noctalia file picker)
    # https://docs.noctalia.dev/luciole/file-picker/#file-picker-on-nixos
    programs.luciole.enable = true;
    services.gvfs.enable = true; # required for trash and network locations

    # Umbriel (Noctalia window manager)
    # https://docs.noctalia.dev/umbriel/
    programs.umbriel.enable = true;

    # Automatic theming of Qt apps
    programs.qtengine = {
      enable = true;
      config = {
        theme.colorScheme = "noctalia"; 
      };
    };
  };

  #######################
  ##### Home module #####
  #######################
  flake.homeModules.full-noctalia = { pkgs, ... }:
  let
    # makeCursor = { package, name, ... }: {
    #   enable = true;
    #   name = name;
    #   package = package;
    #   size = 24;
    #   gtk.enable = true;
    # };
    effectsDirectory = "$HOME/.nix-profile/share/umbriel/effects";
  in
  {
    imports = [
      inputs.umbriel.homeModules.default
    ];

    ##### Custom cursor #####
    home.packages = (with pkgs; [
      # comixcursors.Opaque_Red
      # phinger-cursors
      # catppuccin-cursors.macchiatoMauve
      pkgs.bibata-cursors

      pipewire # for pomodoro-heatmap
    ]) ++ (with self.packages.${pkgs.system}; [
      community-umbriel-shaders_animation_blood-in
      community-umbriel-shaders_animation_blood-out
      community-umbriel-shaders_animation_workspace-noctalia-wave
      community-umbriel-shaders_animation_fractal-iris
      community-umbriel-shaders_animation_glitch
      community-umbriel-shaders_animation_magic
      community-umbriel-shaders_animation_ink-drain
      community-umbriel-shaders_animation_signal-break

      community-umbriel-shaders_cursor_train-tracks
      community-umbriel-shaders_cursor_fairy-tail
      community-umbriel-shaders_cursor_crimson-thread
      community-umbriel-shaders_cursor_frayed-veil

      community-umbriel-shaders_window_parchment-dark
    ]);

    # home.pointerCursor = makeCursor { package = pkgs.bibata-cursors; name = "Bibata-Modern-Classic"; };
    # home.pointerCursor = makeCursor { package = pkgs.comixcursors.Opaque_Red; name = "ComixCursors-Opaque-Red"; };
    # home.pointerCursor = makeCursor { package = pkgs.phinger-cursors; name = "phinger-cursors-dark"; };
    # home.pointerCursor = makeCursor { package = pkgs.comixcursors.Opaque_Black; name = "ComixCursors-Opaque-Black"; };
    # home.pointerCursor = makeCursor { package = pkgs.catppuccin-cursors.mochaMauve; name = "mochaMauve"; };
    # home.pointerCursor = makeCursor { package = pkgs.nightdiamond-cursors; name = "NightDiamond-SapphireBlue"; };

    # home.file.".icons/default".source = "${pkgs.vanilla-dmz}/share/icons/Vanilla-DMZ";
    # home.file.".icons/default".source = "${pkgs.comixcursors}/share/icons/comixcursor";

    ###### Noctalia (desktop shell & bar) ######

    xdg.dataFile."noctalia/plugins/pomodoro-heatmap".source = inputs.pomodoro-heatmap;

    programs.noctalia = {
      enable = true;
      settings = {
        plugins = {
          # source = [
          #   {
          #     name = "pomodoro-heatmap";
          #     kind = "git";
          #     location = "https://github.com/Adam-Gassem/pomodoro-heatmap";
          #     enabled = true;
          #   }
          # ];
          auto_update = "all";
          enabled = [
            "adam-gassem/pomodoro-heatmap"
          ];
        };

        theme = {
          mode = "dark";
          sync_color_scheme = true;
          source = "wallpaper";
          wallpaper_scheme = "m3-content";
          # source = "builtin";
          # builtin = "Dracula";
          templates = {
            enable_community_templates = true;
            community_ids = [
                              # "blender"
                              # "btop"
                              "pywalfox"
                              "telegram"
                              "gimp"
                              "lazygit"
                              "libreoffice"
                              "obsidian"
                              "vscode"
                              "steam"
                              "fastfetch"
                              "obs"
                              "thunderbird"
                              "fcitx5"
                              "umbriel"
                              "gtk3"
                              "gtk4"
                              "qt"
                              ];
          };
        };

        # dock = { 
        #   enabled = true;
        #   pinned = [ "firefox" "luciole" ];
        # };

        ##### Custom widgets #####
        widget.cpu-graph = {
          type = "sysmon";
          stat = "cpu_usage";
          visualization = "graph";
          show_value = true;
          label_min_width = 25;
        };
        widget.gpu-graph = {
          type = "sysmon";
          stat = "gpu_usage";
          visualization = "graph";
          show_value = true;
          label_min_width = 25;
        };
        widget.ram-graph = {
          type = "sysmon";
          stat = "ram_used";
          visualization = "graph";
          show_value = true;
          label_min_width = 35;
        };
        # Not working, doesn't show any running or pinned programs :c
        # widget.taskbar = {
        #   pinned = [ "firefox" "luciole" ];
        #   show_running = true;
        #   show_active_indicator = true;
        #   group_by_workspace = true;
        #   show_all_outputs = false;
        #   prefer_symbolic_icons = true;
        # };
        widget.session = {
          custom_image = "/run/current-system/sw/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg";
          custom_image_colorize = true;
          scale = 1.5;
        };
        # widget.launcher = {
        #   # custom_label = "—————";
        # };

        widget.pomodoro-heatmap.type = "adam-gassem/pomodoro-heatmap:widget";

        bar = {
          order = [ "default" ];
          default = {
            position = "bottom";
            thickness = 40;
            scale = 1.1;
            widget_spacing = 10;
            radius = 50;

            capsule_group = [
              {
                id = "hardware_monitors";
                members = [
                      "cpu-graph"
                      "spacer"
                      "gpu-graph"
                      "spacer"
                      "ram-graph"
                    ];
              }
            ];

            start = [
                      "session"
                      "spacer"
                      "launcher"
                      "wallpaper"
                      "workspaces"
                      "taskbar" # not working, doesn't show any running or pinned programs :c
                    ];
            center = [  ];
            end = [
                    "adam-gassem/pomodoro-heatmap:widget"
                    "group:hardware_monitors"
                    "tray"
                    "volume"
                    "brightness"
                    "battery"
                    "notifications"
                    "clipboard"
                    "bluetooth"
                    "caffeine"
                    # "privacy"
                    "clock"
                  ];
          };
        };
      };
    };

    ##### Umbriel (window manager) #####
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

    ##### automatic QT theming #####
    qt.qt6ctSettings = {
      Appearance = {
        color_scheme = "noctalia";
      };
    };

    programs.umbriel = { # moved out of umbriel config above to make more understandable
      settings = {
        environment = {
          QT_QPA_PLATFORMTHEME = "qt6ct";
        };
      };
    };
  };
}