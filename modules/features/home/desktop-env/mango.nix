{
	inputs,
	...
}: {
	# flake.nixosModules.mango = { pkgs, ... }: {
		
  # };

	flake.homeModules.mango = {pkgs, ... }: {
		# imports = [
		# 	inputs.mangowm.nixosModules.mango
		# 	# .. other imports ...
		# ];
		
    programs.mango.enable = true;

		# Start mango on login
		services.greetd = {
			enable = true;
			settings = {
				initial_session = {
					command = "mango";
					user = "your-username"; # auto-login on first start, no password required
				};
				default_session = {
					command = "${pkgs.greetd.tuigreet}/bin/tuigreet --cmd mango";
					user = "greeter";
				};
			};
		};
		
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