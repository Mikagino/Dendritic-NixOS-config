# https://mangowm.github.io/docs/wm/nix-options/
# https://wiki.nixos.org/wiki/Mango
# https://github.com/mangowm/mango/wiki/
{
	inputs,
	...
}: {
  flake.nixosModules.mango = { pkgs, ... }: {
    # imports = [
	# 	inputs.mangowm.nixosModules.mango
	# 	# .. other imports ...
	# ];

  # default display manager https://wiki.nixos.org/wiki/SDDM for login
	services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;

	programs.mango.enable = true;

	# Option B — Display manager autologin: Autologin via an existing display manager (e.g. SDDM, GDM).
	# addLoginEntry (default: true) automatically registers mango as a session.
	services.displayManager = {
	  defaultSession = "mango"; # derived from mango.desktop filename
	  autoLogin = {
	    enable = true;
	    user = "your-username";
	  };
	};
  };

  flake.homeModules.mango = {pkgs, ... }: {
  
    # imports = [
    # 	inputs.mango.hmModules.mango
    # ];
  
    wayland.windowManager.mango = {
      enable = true;
      settings = {
        animations = 0;
        bordercolor="0x595959aa";
        bind = [
          "SUPER,r,reload_config"
          "SUPER,space,spawn,fuzzel"
          "SUPER,Return,spawn,foot"
        ];
      };
    };
  };
}