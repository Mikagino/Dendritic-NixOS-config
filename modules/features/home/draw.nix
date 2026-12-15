{
	...
}: {
	flake.homeModules.draw = {pkgs, ... }: {
		home.packages = with pkgs; [
			gaphor
				gimp-with-plugins
				#pureref # make it work :(
    	];
	};
}
