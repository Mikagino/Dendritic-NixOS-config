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

      # submodules
      self.nixosModules.umbriel-wm
      self.nixosModules.qt-theming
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
      # submodules
      self.homeModules.noctalia-plugins
      self.homeModules.noctalia-bar
      self.homeModules.umbriel-wm
      self.homeModules.qt-theming
    ];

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
  };
}