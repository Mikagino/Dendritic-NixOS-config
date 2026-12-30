{
	inputs,
	...
}: {
	flake.homeModules.noctalia-bar = {pkgs, ... }: {
    
    programs.noctalia = {
      settings = {
        ##### Custom widgets #####
        widget.cpu-graph = {
          type = "sysmon";
          stat = "cpu_usage";
          visualization = "graph";
          show_value = true;
          label_min_width = 25;
        };
        widget.gpu-graph = {
          type = "sysmon";
          stat = "gpu_usage";
          visualization = "graph";
          show_value = true;
          label_min_width = 25;
        };
        widget.ram-graph = {
          type = "sysmon";
          stat = "ram_used";
          visualization = "graph";
          show_value = true;
          label_min_width = 35;
        };
        # Not working, doesn't show any running or pinned programs :c
        # widget.taskbar = {
        #   pinned = [ "firefox" "luciole" ];
        #   show_running = true;
        #   show_active_indicator = true;
        #   group_by_workspace = true;
        #   show_all_outputs = false;
        #   prefer_symbolic_icons = true;
        # };
        widget.session = {
          custom_image = "/run/current-system/sw/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg";
          custom_image_colorize = true;
          scale = 1.5;
        };
        # widget.launcher = {
        #   # custom_label = "—————";
        # };
        widget.pomodoro-heatmap.type = "adam-gassem/pomodoro-heatmap:widget";

        bar = {
          order = [ "default" ];
          default = {
            position = "bottom";
            thickness = 40;
            scale = 1.1;
            widget_spacing = 10;
            radius = 50;

            capsule_group = [
              {
                id = "hardware_monitors";
                members = [
                      "cpu-graph"
                      "spacer"
                      "gpu-graph"
                      "spacer"
                      "ram-graph"
                    ];
              }
            ];

            start = [
                      "session"
                      "spacer"
                      "launcher"
                      "wallpaper"
                      "workspaces"
                      "taskbar" # not working, doesn't show any running or pinned programs :c
                    ];
            center = [  ];
            end = [
                    "adam-gassem/pomodoro-heatmap:widget"
                    "group:hardware_monitors"
                    "tray"
                    "volume"
                    "brightness"
                    "battery"
                    "notifications"
                    "clipboard"
                    "bluetooth"
                    "caffeine"
                    # "privacy"
                    "clock"
                  ];
          };
        };
      };
    };
	};
}