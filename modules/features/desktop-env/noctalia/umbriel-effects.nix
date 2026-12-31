{
  self,
	inputs,
	...
}: {
	flake.homeModules.umbriel-effects = {pkgs, ... }: 
  let
    effectsDirectory = "$HOME/.nix-profile/share/umbriel/effects";
    # makeCursor = { package, name, ... }: {
    #   enable = true;
    #   name = name;
    #   package = package;
    #   size = 24;
    #   gtk.enable = true;
    # };

    mkEffect = { kind, name, ...}: {
      home.packages = [
        # (builtins.getAttr "community-umbriel-shaders".${kind}.${name} pkgs)
        pkgs.community-umbriel-shaders.${kind}.${name}
      ];

      programs.umbriel.settings.include.files = [
              "${effectsDirectory}/${kind}/${name}/effect.toml"
            ];
    };
  in {

    nixpkgs.overlays = [ self.overlays.community-umbriel-shaders ];

    home.packages = (with pkgs; [
      # comixcursors.Opaque_Red
      # phinger-cursors
      # catppuccin-cursors.macchiatoMauve
      # nightdiamond-cursors
      # breeze-hacked-cursor-theme
      pkgs.bibata-cursors

      pipewire # for pomodoro-heatmap

      # new structure
      # community-umbriel-shaders.animation.kzzzt-close
      # community-umbriel-shaders.animation.blood-in
      # community-umbriel-shaders.animation.blood-out
      # community-umbriel-shaders.animation.workspace-noctalia-wave
      # community-umbriel-shaders.animation.fractal-iris
      # community-umbriel-shaders.animation.glitch
      # community-umbriel-shaders.animation.magic
      # community-umbriel-shaders.animation.ink-drain
      # community-umbriel-shaders.animation.signal-break

    ]) ++ (with self.packages.${pkgs.system}; [
      # community-umbriel-shaders_animation_blood-in
      # community-umbriel-shaders_animation_blood-out
      # community-umbriel-shaders_animation_workspace-noctalia-wave
      # community-umbriel-shaders_animation_fractal-iris
      # community-umbriel-shaders_animation_glitch
      # community-umbriel-shaders_animation_magic
      # community-umbriel-shaders_animation_ink-drain
      # community-umbriel-shaders_animation_signal-break

      # community-umbriel-shaders_cursor_train-tracks
      # community-umbriel-shaders_cursor_fairy-tail
      # community-umbriel-shaders_cursor_crimson-thread
      # community-umbriel-shaders_cursor_frayed-veil

      # community-umbriel-shaders_window_parchment-dark
    ]);

    imports = [
      (mkEffect { kind = "animation"; name = "kzzzt-close"; })
      # (mkEffect { kind = "animation"; name = "blood-out"; })
      # (mkEffect { kind = "animation"; name = "blood-in"; })
      # (mkEffect { kind = "animation"; name = "blood-in"; })
    ];

            # "${effectsDirectory}/animation/blood-out/effect.toml"
            # "${effectsDirectory}/animation/workspace-noctalia-wave/effect.toml"
            # "${effectsDirectory}/animation/fractal-iris/effect.toml"
            # "${effectsDirectory}/animation/glitch/effect.toml"
            # "${effectsDirectory}/animation/magic/effect.toml"
            # "${effectsDirectory}/animation/ink-drain/effect.toml"
            # "${effectsDirectory}/animation/signal-break/effect.toml"

    # home.pointerCursor = makeCursor { package = pkgs.bibata-cursors; name = "Bibata-Modern-Classic"; };
    # home.pointerCursor = makeCursor { package = pkgs.comixcursors.Opaque_Red; name = "ComixCursors-Opaque-Red"; };
    # home.pointerCursor = makeCursor { package = pkgs.phinger-cursors; name = "phinger-cursors-dark"; };
    # home.pointerCursor = makeCursor { package = pkgs.comixcursors.Opaque_Black; name = "ComixCursors-Opaque-Black"; };
    # home.pointerCursor = makeCursor { package = pkgs.catppuccin-cursors.mochaMauve; name = "mochaMauve"; };
    # home.pointerCursor = makeCursor { package = pkgs.nightdiamond-cursors; name = "NightDiamond-SapphireBlue"; };

    # home.file.".icons/default".source = "${pkgs.vanilla-dmz}/share/icons/Vanilla-DMZ";
    # home.file.".icons/default".source = "${pkgs.comixcursors}/share/icons/comixcursor";

    programs.umbriel = {
      settings = {
        layout.gap = 5;

        input.cursor = {
          theme = "Bibata-Modern-Classic"; # round
          # theme = "phinger-cursors-dark";
          # theme = "ComixCursors-Opaque-Red"; # funny comic
          # theme = "NightDiamond-Red"; # cool animated mmorpg (but kinda meh)
          # theme = "Breeze_Hacked"; # not working...
          # theme = "catppuccin-macchiato-mauve-cursors"; # sleek purple
          size = 24;
        };

        include = {
          files = [
            # "${effectsDirectory}/animation/blood-in/effect.toml"

            # "${effectsDirectory}/window/parchment-dark/effect.toml"

            # "${effectsDirectory}/cursor/train-tracks/effect.toml"
            # "${effectsDirectory}/cursor/fairy-tail/effect.toml"
            # "${effectsDirectory}/cursor/crimson-thread/effect.toml"
            # "${effectsDirectory}/cursor/crimson-thread/effect.toml"
            # "${effectsDirectory}/cursor/frayed-veil/effect.toml"
          ];
        };

        effects = {
          # cursor = "frayed-veil";
          # window = "window.parchment-dark";
        };

        animation = {
          windows_in.effect = "magic";
          windows_out.effect = "kzzzt-close";
          workspaces = {
            duration_ms = 500;
            style = "reveal";
            curve = "easeout";
            effect = "workspace-noctalia-wave";
          };
        };
      };
    };
	};
}