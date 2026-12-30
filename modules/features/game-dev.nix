{
  self,
	inputs,
	...
}: {
	flake.nixosModules.game-dev = { pkgs, ... }:
  let
    androidComposition = pkgs.androidenv.composeAndroidPackages {
      platformToolsVersion = [
        "37.0.3"
      ];
      buildToolsVersions = [
        "36.1.0"
      ];
      platformVersions = [
        "36"
      ];
      cmakeVersions = [
        "3.10.2"
      ];
      includeNDK = true;
      ndkVersion = "28.1.13356709";
      systemImageTypes = [ "google_apis_playstore" ];
      abiVersions = [
        #"armeabi-v7a"
        "arm64-v8a"
      ];
      includeExtras = [ "extras;google;auto" ];
    };
  in
  {
		environment.systemPackages = (with pkgs; [
      # Android development packages
      unstable.android-studio
      unstable.android-tools
      #unstable.androidenv.androidPkgs.androidsdk
      #unstable.androidenv.androidPkgs.emulator
      #unstable.androidenv.androidPkgs.ndk-bundle
      unstable.jdk # Java
      androidComposition.androidsdk
		]) ++ (with self.packages.${pkgs.system}; [
      godot-4-8-mono
      godot-4-7-mono
      #wwise-2026-1-5
    ]);

    nixpkgs.config.android_sdk.accept_license = true;

    networking.firewall.allowedUDPPorts = [ 7100 7000 7001 7002 ];
	};

	# ----- Setup vscode and C# for usage with godot -----
	# https://wiki.nixos.org/wiki/Godot-Mono
	flake.homeModules.game-dev = { pkgs, lib, ... }: {
		programs.vscode = {
      #enable = true;
      mutableExtensionsDir = false;
			profiles.default = {
        userSettings = {
          "dotnetAcquisitionExtension.existingDotnetPath" = [
            {
              "extensionId" = "ms-dotnettools.csharp";
              "path" = "${pkgs.dotnet-sdk_10}/bin/dotnet";
            }
            {
              "extensionId" = "ms-dotnettools.csdevkit";
              "path" = "${pkgs.dotnet-sdk_10}/bin/dotnet";
            }
            {
              "extensionId" = "woberg.godot-dotnet-tools";
              "path" = "${pkgs.dotnet-sdk_8}/bin/dotnet"; # Godot-Mono uses DotNet8 version.
            }
          ];

          "[csharp]" = {
            "editor.defaultFormatter" = "ms-dotnettools.csharp";
            "editor.formatOnSave" = true;
            "editor.formatOnPaste" = true;
          };

          "godotTools.editorPath.godot4" = "/run/current-system/sw/bin/godot-4.8-mono-d/godot-4.8-mono"; # <-- ideally the newest version or one of the newer ones
          "godotTools.lsp.serverPort" = 6005; # port should match your Godot configuration
        };

        extensions = with pkgs.vscode-extensions; [
          geequlim.godot-tools # For Godot GDScript support
          woberg.godot-dotnet-tools # For Godot C# support
          ms-dotnettools.csdevkit
          ms-dotnettools.csharp
          ms-dotnettools.vscode-dotnet-runtime
          tamasfe.even-better-toml # toml language support
        ]
        ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
          { name = "godot-files";
            publisher = "alfish";
            version = "0.1.9";
            sha256 = "sha256:47ebb880d8cbd8583c18ba49d17aba59c0a7b936c8c7d88690a0213ae6314dff";
          }
          { name = "vscode-ini";
            publisher = "leezgion";
            version = "0.2.0";
            sha256 = "sha256-kjXp3zCBJitYHs3/P9cM1H5NDw3wvjwwdcoIGfmBNWQ=";
          }
        ];
      };
		};

		home.packages = with pkgs; [
      (
      with dotnetCorePackages;
        combinePackages [
          dotnet_9.sdk
          dotnet_10.sdk
        ]
      )
      scons # for building blender
			inputs.blender-cuda.packages."${pkgs.stdenv.hostPlatform.system}".default
		];

    # Godot export template
    # home.file.".local/share/godot/export_templates/${builtins.replaceStrings [ "-" ] [ "." ] pkgs.unstable.godot-mono_4-export-templates.version}".source = pkgs.unstable.godot-mono_4-export-templates;
    home.file.".local/share/godot/export_templates".source = "${pkgs.godotPackages_4_7.export-templates-mono-bin}/share/godot/export_templates";
    # home.file.".local/share/godot/export_templates/4.6.3".source = "${pkgs.godotPackages_4_6.export-templates-mono-bin}/share/godot/export_templates";
    # home.file.".local/share/godot/export_templates/".source = "${pkgs.godotPackages_4_6.export-templates-mono-bin}/share/godot/export_templates";
	};
}
