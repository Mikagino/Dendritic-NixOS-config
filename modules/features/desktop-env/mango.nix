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
          user = "your-username"; # auto-login on first start, no password required
        };
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --cmd mango";
          user = "greeter";
        };
      };
    };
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
          "SUPER,Return,spawn,foot"
        ];
      };
    };

    services.mangobar = {
      enable = true;
      systemdTarget = "mango.target";
    };
  };
}