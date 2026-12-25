# https://mangowm.github.io/docs/wm/nix-options/
# https://wiki.nixos.org/wiki/Mango
# https://github.com/mangowm/mango/wiki/
{
	inputs,
  config,
	...
}: {
  flake.nixosModules.mango = { config, pkgs, ... }: {
    imports = [
      inputs.mangowm.nixosModules.mango
      inputs.noctalia.nixosModules.default
    ];

    # default display manager https://wiki.nixos.org/wiki/SDDM for login
    services.displayManager.sddm.enable = true;
    services.displayManager.sddm.wayland.enable = true;

    programs.mango.enable = true;

    # Option A — greetd: Autologin on first start; login screen after logout.
    services.greetd = {
      enable = true;
      settings = {
        initial_session = {
          command = "mango";
          user = "mika"; # auto-login on first start, no password required
        };
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --cmd mango";
          user = "greeter";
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
    ];

    ###### Noctalia (desktop shell) ############
    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    };
    programs.noctalia = {
      enable = true;

      # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
      recommendedServices.enable = true;
    };
    
    programs.dconf.enable = true; # Configuration thingey
  };

  flake.homeModules.mango = { pkgs, ... }: {
    imports = [
    	inputs.mangowm.hmModules.mango
      inputs.mangobar.homeManagerModules.default
    ];
  
  
    wayland.windowManager.mango = {
      enable = true;
      settings = {
        animations = 0;
        border_color="0x595959aa";
        "exec_once"="mangobar";
        bind = [
          "SUPER,r,reload_config"
          "SUPER,space,spawn,fuzzel"
          "SUPER,Return,spawn,kitty"
          "SUPER,e,spawn,dolphin"
        ];
        env = [
          "GTK_IM_MODULE,fcitx"
          "QT_IM_MODULE,fcitx"
          "QT_IM_MODULES,wayland;fcitx"
          "SDL_IM_MODULE,fcitx"
          "XMODIFIERS,@im=fcitx"
          "GLFW_IM_MODULE,ibus"
        ];
        cursor_size = 24;
        cursor_theme = "Adawaita";
      };
    };

    services.mangobar = {
      enable = true;
      systemdTarget = "mango.target";
      settings = {
        modules-left = [ "workspaces" "layout" "window" ];
        modules-right = [ "cpu" "gpu" "memory" "clock#time" ];
      };
    };
  };
}