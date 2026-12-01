{
	...
}: {
	flake.homeModules.messengers = {pkgs,  ... }: {
		home.packages = with pkgs; [
			signal-desktop
			whatsapp-electron
			thunderbird
			#discord
			unstable.vesktop # alternative discord
      telegram-desktop
			zoom-us
		];
	};
}
