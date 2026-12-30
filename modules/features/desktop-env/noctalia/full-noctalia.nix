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
      inputs.qtengine.nixosModules.default

      self.nixosModules.umbriel-wm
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

      # noctalia setup submodules      
      self.homeModules.noctalia-plugins
      self.homeModules.noctalia-bar
      self.homeModules.umbriel-wm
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