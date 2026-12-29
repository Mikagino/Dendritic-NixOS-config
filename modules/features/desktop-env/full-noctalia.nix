# https://mangowm.github.io/docs/wm/nix-options/
# https://wiki.nixos.org/wiki/Mango
# https://github.com/mangowm/mango/wiki/
{
	inputs,
  config,
  callPackage,
	...
}: {
  ########################
  ##### NixOS module #####
  ########################
  flake.nixosModules.full-noctalia = { config, pkgs, lib, ... }: {
    imports = [
      inputs.noctalia.nixosModules.default
      inputs.noctalia-greeter.nixosModules.default
      inputs.luciole.nixosModules.default
      inputs.umbriel.nixosModules.default
      inputs.qtengine.nixosModules.default
    ];

    # default display manager https://wiki.nixos.org/wiki/SDDM for login
    # services.displayManager.sddm.enable = true;
    # services.displayManager.sddm.wayland.enable = true;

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

      kdePackages.qt6ct

      # catppuccin-cursors.macchiatoMauve # custom cursor
      # nightdiamond-cursors
      # breeze-hacked-cursor-theme
    ];

    programs.noctalia = {
      enable = true;
      # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
      recommendedServices.enable = true;
    };

    # programs.dconf.enable = true; # Configuration thingey

    # Luciole (Noctalia file picker)
    # https://docs.noctalia.dev/luciole/file-picker/#file-picker-on-nixos
    programs.luciole.enable = true;
    services.gvfs.enable = true;

    # Umbriel (Noctalia window manager)
    # https://docs.noctalia.dev/umbriel/
    programs.umbriel.enable = true;

    # xdg.portal = {
    #   enable = true;
    #   extraPortals = [
    #     inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    #     pkgs.xdg-desktop-portal-gtk
    #   ];
    #   config.common = {
    #     default = [ "gtk" ];
    #     "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
    #   };
    # };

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
  in
  {
    imports = [
      inputs.umbriel.homeModules.default
    ];

    ##### Custom cursor #####
    home.packages = with pkgs; [
      # comixcursors.Opaque_Red
      # phinger-cursors
      # catppuccin-cursors.macchiatoMauve
      pkgs.bibata-cursors
    ];

    # home.pointerCursor = makeCursor { package = pkgs.bibata-cursors; name = "Bibata-Modern-Classic"; };
    # home.pointerCursor = makeCursor { package = pkgs.comixcursors.Opaque_Red; name = "ComixCursors-Opaque-Red"; };
    # home.pointerCursor = makeCursor { package = pkgs.phinger-cursors; name = "phinger-cursors-dark"; };
    # home.pointerCursor = makeCursor { package = pkgs.comixcursors.Opaque_Black; name = "ComixCursors-Opaque-Black"; };
    # home.pointerCursor = makeCursor { package = pkgs.catppuccin-cursors.mochaMauve; name = "mochaMauve"; };
    # home.pointerCursor = makeCursor { package = pkgs.nightdiamond-cursors; name = "NightDiamond-SapphireBlue"; };
    

    # home.file.".icons/default".source = "${pkgs.vanilla-dmz}/share/icons/Vanilla-DMZ";
    # home.file.".icons/default".source = "${pkgs.comixcursors}/share/icons/comixcursor"; 
    
    # home.pointerCursor.enable = true;
    # home.pointerCursor =
    # let
    #   getFrom = url: hash: name: {
    #     gtk.enable = true;
    #     x11.enable = true;
    #     name = name;
    #     size = 48;
    #     package = pkgs.runCommand "moveUp" { } ''
    #       mkdir -p $out/share/icons
    #       ln -s ${
    #         pkgs.fetchzip {
    #           url = url;
    #           hash = hash;
    #         }
    #       } $out/share/icons/${name}
    #     '';
    #   };
    # in
    # getFrom "https://github.com/ful1e5/fuchsia-cursor/releases/download/v2.0.0/Fuchsia-Pop.tar.gz"
    #   "sha256-BvVE9qupMjw7JRqFUj1J0a4ys6kc9fOLBPx2bGaapTk="
    #   "Fuchsia-Pop";

    ###### Noctalia (desktop shell & bar) ######
    programs.noctalia = {
      enable = true;
      settings = {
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
                              "btop"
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
        widget.launcher = {
          # custom_label = "—————";
        };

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
                      # "taskbar" # not working, doesn't show any running or pinned programs :c
                    ];
            center = [  ];
            end = [
                    # "media"
                    # "spacer"
                    # "sysmon"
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
                    # "audio_visualizer"
                    "clock"
                  ];
          };
        };
      };
    };

    # qt.platformTheme.name = "noctalia";
    qt.qt6ctSettings = {
      Appearance = {
        color_scheme = "noctalia";
      };
    };

    ##### Umbriel (window manager) #####
    programs.umbriel = {
      enable = true;
      settings = {
        environment = {
          QT_QPA_PLATFORMTHEME = "qt6ct";
        };
        general.autostart = [ "noctalia" ];
        layout.gap = 5;
        input = {
          focus.follows_mouse = "sloppy";
          cursor = {
            theme = "Bibata-Modern-Classic"; # rouznd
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
      };
    };
  };
}

# HDMI-A-1 "Acer Technologies AL1916W L800C0148630 (HDMI-A-1)"
# Enabled: yes
# Power: on
# Focused: yes
# Active workspace: ws-1
# Config name: "Acer Technologies AL1916W L800C0148630"
# Make: Acer Technologies  Model: AL1916W  Serial: L800C0148630
# Physical size: 410x260 mm
# Position: 0,0
# Transform: normal
# Scale: 1.000000
# Usable area: 1440x865+0+0
# HDR: off
# Direct scanout: inactive (composited)
# Modes:
#   1440x900 @ 60.070 Hz (preferred, current)
#   1920x1080 @ 59.939 Hz
#   1400x1050 @ 74.867 Hz
#   1280x1024 @ 75.025 Hz
#   1280x1024 @ 60.020 Hz
#   1440x900 @ 74.984 Hz
#   1280x960 @ 60.000 Hz
#   1152x921 @ 76.000 Hz
#   1280x800 @ 74.934 Hz
#   1280x800 @ 59.810 Hz
#   1152x864 @ 75.000 Hz
#   1280x720 @ 60.000 Hz
#   1280x720 @ 59.943 Hz
#   1024x768 @ 75.029 Hz
#   1024x768 @ 70.069 Hz
#   1024x768 @ 60.004 Hz
#   800x600 @ 75.000 Hz
#   800x600 @ 72.188 Hz
#   800x600 @ 60.317 Hz
#   800x600 @ 56.250 Hz
#   640x480 @ 75.000 Hz
#   640x480 @ 72.809 Hz
#   640x480 @ 59.940 Hz
#   640x480 @ 59.929 Hz

# DP-3 "AOC 24G1WG4 0x00007449 (DP-3)"
# Enabled: yes
# Power: on
# Focused: no
# Active workspace: ws-2
# Config name: "AOC 24G1WG4 0x00007449"
# Make: AOC  Model: 24G1WG4  Serial: 0x00007449
# Physical size: 520x290 mm
# Position: 1440,0
# Transform: normal
# Scale: 1.000000
# Usable area: 1920x1045+1440+0
# Adaptive sync: disabled
# HDR: off
# Direct scanout: inactive (composited)
# Modes:
#   1920x1080 @ 60.000 Hz (preferred, current)
#   1920x1080 @ 144.001 Hz
#   1920x1080 @ 119.879 Hz
#   1920x1080 @ 119.982 Hz
#   1920x1080 @ 99.930 Hz
#   1920x1080 @ 59.939 Hz
#   1920x1080 @ 50.000 Hz
#   1680x1050 @ 59.883 Hz
#   1280x1024 @ 75.025 Hz
#   1280x1024 @ 60.020 Hz
#   1280x720 @ 60.000 Hz
#   1280x720 @ 59.943 Hz
#   1280x720 @ 50.000 Hz
#   1024x768 @ 119.989 Hz
#   1024x768 @ 99.972 Hz
#   1024x768 @ 75.029 Hz
#   1024x768 @ 70.069 Hz
#   1024x768 @ 60.004 Hz
#   800x600 @ 119.972 Hz
#   800x600 @ 99.662 Hz
#   800x600 @ 75.000 Hz
#   800x600 @ 72.188 Hz
#   800x600 @ 60.317 Hz
#   800x600 @ 56.250 Hz
#   720x576 @ 50.000 Hz
#   720x480 @ 59.940 Hz
#   640x480 @ 119.518 Hz
#   640x480 @ 99.769 Hz
#   640x480 @ 75.000 Hz
#   640x480 @ 72.809 Hz
#   640x480 @ 59.940 Hz
#   640x480 @ 59.929 Hz