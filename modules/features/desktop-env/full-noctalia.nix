# https://mangowm.github.io/docs/wm/nix-options/
# https://wiki.nixos.org/wiki/Mango
# https://github.com/mangowm/mango/wiki/
{
	inputs,
  config,
  callPackage,
	...
}: {
  flake.nixosModules.full-noctalia = { config, pkgs, lib, ... }: {
    imports = [
      inputs.noctalia.nixosModules.default
      inputs.noctalia-greeter.nixosModules.default
      inputs.umbriel.nixosModules.default
      # inputs.luciole.nixosModules.default
    ];

    # default display manager https://wiki.nixos.org/wiki/SDDM for login
    services.displayManager.sddm.enable = true;
    services.displayManager.sddm.wayland.enable = true;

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
      # fuzzel # Application launcher
      kitty # Terminal emulator
      # awww # Wallpaper daemon
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default # noctalia
      
       # Screen sharing
      # xdg-desktop-portal-wlr
      # pipewire
      # rofi # picker

      # wl-clipboard # Copy/Paste
      # mako # Notification utility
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
  };


  flake.homeModules.full-noctalia = { pkgs, ... }: {
    imports = [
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

    programs.umbriel = {
      enable = true;
      settings = {
        general.autostart = [ "noctalia" ];
        layout.gap = 5;
        input.keyboard.layout = "de";
        keybinds = {
          "Mod+Return" = "spawn kitty";
          "Mod+Q" = "window-close";
          "Mod" = "spawn noctalia msg panel-toggle launcher";
        };
      };
    };
  };
}