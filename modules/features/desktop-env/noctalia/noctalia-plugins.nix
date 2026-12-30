{
	inputs,
	...
}: {
	flake.homeModules.noctalia-plugins = {pkgs, ... }: {
    xdg.dataFile."noctalia/plugins/pomodoro-heatmap".source = inputs.pomodoro-heatmap;

    programs.noctalia = {
      settings = {
        plugins = {
          auto_update = "all";
          enabled = [
            "adam-gassem/pomodoro-heatmap"
          ];
        };
      };
    };
	};
}