{
	inputs,
	...
}: {
	flake.homeModules.blender = {pkgs, ... }:
	let 
		blender-default-wayland = inputs.blender-cuda.packages."${pkgs.stdenv.hostPlatform.system}".default;
	in 
	{
		nixpkgs.overlays = [
			(self: super: {
				blender-default-wayland = super.blender-newest.overrideAttrs (oldAttrs: {
					# extend old postInstall (if exists) with wrapProgram
					postInstall = (oldAttrs.postInstall or "") + ''
						wrapProgram $out/bin/blender --set WAYLAND_DISPLAY wayland-1
					'';
				});
			})
		];

		home.packages = with pkgs; [
      # blender-default-wayland
			inputs.blender-cuda.packages."${pkgs.stdenv.hostPlatform.system}".default
    ];
	};
}