# https://mangowm.github.io/docs/wm/nix-options/
# https://wiki.nixos.org/wiki/Mango
# https://github.com/mangowm/mango/wiki/
{
	inputs,
  config,
  callPackage,
	...
}: {
  flake.nixosModules.mango = { config, pkgs, lib, ... }: {
    imports = [
      inputs.mangowm.nixosModules.mango
      inputs.noctalia.nixosModules.default
      inputs.noctalia-greeter.nixosModules.default
      # inputs.luciole.nixosModules.default
    ];

    # default display manager https://wiki.nixos.org/wiki/SDDM for login
    services.displayManager.sddm.enable = true;
    services.displayManager.sddm.wayland.enable = true;

    programs.mango.enable = true;

    # Option A — greetd: Autologin on first start; login screen after logout.
    # services.greetd = {
    #   enable = true;
    #   settings = {
    #     initial_session = {
    #       command = "mango";
    #       user = "mika"; # auto-login on first start, no password required
    #     };
    #     default_session = {
    #       command = "${pkgs.tuigreet}/bin/tuigreet --cmd mango";
    #       user = "greeter";
    #     };
    #   };
    # };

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

    # Option B — Display manager autologin: Autologin via an existing display manager (e.g. SDDM, GDM).
    # addLoginEntry (default: true) automatically registers mango as a session.
    # services.displayManager = {
    #   defaultSession = "mango"; # derived from mango.desktop filename
    #   autoLogin = {
    #     enable = true;
    #     user = "mika";
    #   };
    # };

    environment.systemPackages = with pkgs; [
      fuzzel # Application launcher
      kitty # Terminal emulator
      awww # Wallpaper daemon
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default # noctalia
      
       # Screen sharing
      xdg-desktop-portal-wlr
      pipewire
      # rofi # picker

      wl-clipboard # Copy/Paste
      mako # Notification utility
    ];

    programs.noctalia = {
      enable = true;
      # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
      recommendedServices.enable = true;
    };

    # programs.dconf.enable = true; # Configuration thingey

    # Sway desktop environmen
    # https://wiki.nixos.org/wiki/Sway
    # programs.sway = {
    #   enable = true;
    #   wrapperFeatures.gtk = true;
    # };

    # COSMIC desktop environment
    # https://wiki.nixos.org/wiki/COSMIC
    # services.displayManager.cosmic-greeter.enable = true;
    # services.desktopManager.cosmic.enable = true;
    # environment.cosmic.excludePackages = with pkgs; [
    #   cosmic-edit
    #   orca
    #   cosmic-app-library
    #   cosmic-applets
    #   cosmic-bg
    # ];

    # Xfce desktop environment
    # https://wiki.nixos.org/wiki/Xfce
    # services.xserver = {
    #   enable = true;
    #   desktopManager = {
    #     xterm.enable = false;
    #     xfce = {
    #       enable = true;
    #       noDesktop = true;
    #       enableXfwm = false;
    #     };
    #   };
    #   # windowManager.mango.enable = true;
    # };
    # services.displayManager.defaultSession = "xfce";

    # Luciole (Noctalia file picker)
    # https://docs.noctalia.dev/luciole/file-picker/#file-picker-on-nixos
    # programs.luciole.enable = true;
    # services.gvfs.enable = true;

    xdg.portal = {
      enable = true;
      extraPortals = [
        inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
        pkgs.xdg-desktop-portal-gtk
      ];
      config.common = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      };
    };
  };


  flake.homeModules.mango = { pkgs, ... }: {
    imports = [
    	inputs.mangowm.hmModules.mango
      inputs.mangobar.homeManagerModules.default
    ];

    ###### Noctalia (desktop shell) ############
    programs.noctalia = {
      enable = true;
      settings = {
        theme = {
          mode = "dark";
          sync_color_scheme = true;
          # source = "builtin";
          # builtin = "Catppuccin";
        };
        bar = {
          order = [ "default" ];
          default = {
            position = "bottom";
            thickness = 35;
            scale = 1.1;
            start = [ "session" "launcher" "wallpaper" "workspaces" ];
            center = [ "clock" ];
            end = [ "media" "tray" "notifications" "clipboard" "network" "bluetooth" "volume" "brightness" "battery" ];
          };
        };
      };
    };
  
    ##### Mango Window Manager #####
    # https://mangowm.github.io/docs/wm/
    wayland.windowManager.mango = {
      enable = true;
      settings = {
        animations = 0;
        border_color="0x595959aa";
        "exec_once"= [
          "noctalia"
          # "mangobar"
          "fcitx5"
          "awww-daemon"
        ];

        bind = [
          "SUPER,r,reload_config" # R for reload

          # Open/close apps
          # "SUPER,Space,spawn,fuzzel" # Space for fuzzel search
          "SUPER,space,spawn,noctalia msg panel-toggle launcher" # Space for noctalia launcher (app search)
          "SUPER,Return,spawn,kitty" # Return for "start to write"
          "SUPER,e,spawn,luciole" # E for explorer (from windows whoops)
          "CTRL,q,killclient" # Q for quit

          # Window management
          "SUPER,f,togglemaximizescreen" # F for focus
          "ALT,Left,move_client,left"
          "ALT,Right,move_client,right"
          "SUPER,X,switch_layout" # X for "eXchanging layout"
        ];

        env = [
          # "GTK_IM_MODULE,fcitx"
          "QT_IM_MODULE,fcitx"
          "QT_IM_MODULES,wayland;fcitx"
          "SDL_IM_MODULE,fcitx"
          "XMODIFIERS,@im=fcitx"
          "GLFW_IM_MODULE,ibus"
        ];

        # Mouse
        cursor_size = 24;
        cursor_theme = "Adawaita";
        mouse_accel_profile = 1;

        xkb_rules_layout = "de";

        # Monitors
        monitor_rule = [
          "name:DP-3,primary:1,x:0,y:0"
          "name:HDMI-A-1,x:1920,y:300"
        ];

        #https://github.com/mangowm/mango/wiki/window-management-rules
        window_rule = [
          # Fix blur for electron/chromium apps
          "force_fake_maximize:1,app_id:code"
          "force_fake_maximize:1,app_id:firefox"
          "is_overlay:1,is_floating:1,app_id:Pomodoro War"
        ];

        # Window customization
        exchange_cross_monitor = 1;
        unfocused_opacity = 0.95;
        focused_opacity = 0.99;
        border_radius = 5;
      };
    };

    ##### Mangobar #####
    # https://mangowm.github.io/docs/bar/
    # services.mangobar = {
    #   enable = true;
    #   systemdTarget = "mango.target";
    #   settings = {
    #     reload_style_on_change = true;
    #     modules-left = [
    #                       "workspaces"
    #                       #"taskbar"
    #                       "window"
    #                     ];
    #     modules-right = [
    #                       "tray"
    #                       "network"
    #                       "pulseaudio"
    #                       "cpu"
    #                       "temperature"
    #                       "backlight"
    #                       "clock"
    #                      # "custom/notification"
    #                      # "custom/power"
    #                     ];
    #     "workspaces" = {
    #       "num-tags" = 9;
    #       "hide-vacant" = true;
    #       "tag-labels" = [ "一" "二" "三" "四" "五" "六" "七" "八" "九" ];
    #     };
    #     "window" = {
    #       format = { };
    #     };
    #     "taskbar" = {
    #       "format" = "{icon}";
    #       "icon-size" = 22;
    #       "all-outputs" = false;
    #       "tooltip-format" = "{title}";
    #       "markup" = true;
    #       "on-click" = "activate";
    #       "on-click-right" = "close";
    #       "ignore-list" = ["Rofi" "wofi"];
    #     };
    #   };
    # };
  };
}