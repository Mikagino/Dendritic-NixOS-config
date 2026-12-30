{
	inputs,
	...
}: {
	flake.homeModules.noctalia-plugins = {pkgs, ... }: {
    home.packages = with pkgs; [
      pipewire # for pomodoro-heatmap
    ];
    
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