{
	inputs,
	...
}: {
	flake.homeModules.obs = {pkgs, ... }: {
		programs.obs-studio = {
			enable = true;

			# optional Nvidia hardware acceleration
			package = (
				pkgs.obs-studio.override {
					cudaSupport = true;
				}
			);
		};
	};
}