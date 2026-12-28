{ inputs, ... }:

let
  package = (

# Derviation -->
{
  lib,
  stdenv,
  fetchurl,
  pkgs,
  unzip,
  version ? "4.8",
  qualifier ? "stable",
  dotnet ? false,
  ...
}:

let
  # Hierarchy: fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.(archiveName|binaryName|sha256)
  fetchArgs = {
    "4.8" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.8-stable_mono_linux_x86_64";
          binaryName = "Godot_v4.8-stable_mono_linux.x86_64";
          sha256 = "sha256-9HC9pzfKgsRgSbipSIb1YkJlKz1l49rkBgajSlPWAyQ=";
        } else {
          archiveName = "Godot_v4.8-stable_linux.x86_64";
          binaryName = "Godot_v4.8-stable_linux.x86_64";
          sha256 = "sha256-32zBqh2rc65hv+lgeky82OnYMS8cJ5K8cjTCw7s7iJM=";
        };
      };
    }; "4.7.2" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.7.2-stable_mono_linux_x86_64";
          binaryName = "Godot_v4.7.2-stable_mono_linux.x86_64";
          sha256 = "sha256-Ep+C23uv1UrhS7W7KEBBxzhg6MegCaOgJspelGy/8kc=";
        } else {
          archiveName = "Godot_v4.7.2-stable_linux.x86_64";
          binaryName = "Godot_v4.7.2-stable_linux.x86_64";
          sha256 = "sha256-yt0yBOcoo10/E623/Q15AmNrefa5XEDCZetztsNTKeQ=";
        };
      };
    }; "4.7" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.7-stable_mono_linux_x86_64";
          binaryName = "Godot_v4.7-stable_mono_linux.x86_64";
          sha256 = "sha256-aehVAB40sQjrgST/Hq6ERQJrKjCoO25jFPcFrpY9D+E=";
        } else {
          archiveName = "Godot_v4.7-stable_linux.x86_64";
          binaryName = "Godot_v4.7-stable_linux.x86_64";
          sha256 = "sha256-CxpsVMLGGcEuFp/pJB7dpLgQgLUZRRzsKYS/DSxstzw=";
        };
      };
    }; "4.6.1" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.6.1-stable_mono_linux_x86_64";
          binaryName = "Godot_v4.6.1-stable_mono_linux.x86_64";
          sha256 = "sha256-NwjXTxmma3E59roAVcyrC7wu13HDdSQm/lkEbBsIahc=";
        } else {
          archiveName = "Godot_v4.6.1-stable_linux.x86_64";
          binaryName = "Godot_v4.6.1-stable_linux.x86_64";
          sha256 = "sha256-zs0MtrVekxMYqdcjfcQZfWnqkUlmeHpFSAhSNibieJ8=";
        };
      };
    }; "4.6" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.6-stable_mono_linux_x86_64";
          binaryName = "Godot_v4.6-stable_mono_linux.x86_64";
          sha256 = "sha256-y0xU4LdKRPOzxsSmwl5RhfO3FdSkOYE0Kue5ga9Q4nE=";
        } else {
          archiveName = "Godot_v4.6-stable_linux.x86_64";
          binaryName = "Godot_v4.6-stable_linux.x86_64";
          sha256 = "sha256-a8xZ39HWcOkYx36uBugrncVpneE9NT3DpLO2swe23AY=";
        };
      };
    }; "4.5.2" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.5.2-stable_mono_linux_x86_64";
          binaryName = "Godot_v4.5.2-stable_mono_linux.x86_64";
          sha256 = "sha256-kZc3HTxM7rs851D49CdKG28+t18l8X65T+qcF0YIEVQ=";
        } else {
          archiveName = "Godot_v4.5.2-stable_linux.x86_64";
          binaryName = "Godot_v4.5.2-stable_linux.x86_64";
          sha256 = "sha256-h/bmvikpKeNj0V7ZBS8neyuk6V7ZlOHgmQSAl74t/QM=";
        };
      };
    }; "4.5.1" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.5.1-stable_mono_linux_x86_64";
          binaryName = "Godot_v4.5.1-stable_mono_linux.x86_64";
          sha256 = "sha256-thaX3Wkh2nbj0jWKtZImPfquOY0KwSKeguq35KfDbL8=";
        } else {
          archiveName = "Godot_v4.5.1-stable_linux.x86_64";
          binaryName = "Godot_v4.5.1-stable_linux.x86_64";
          sha256 = "sha256-AuxT0cx9u5zGNVOTxhuatD0SRHUaEk8QJIpIAoMHiM0=";
        };
      };
    }; "4.4" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.4-stable_mono_linux_x86_64";
          binaryName = "Godot_v4.4-stable_mono_linux.x86_64";
          sha256 = "sha256-xUU3zmEH9ZltvVizjb/4qN1EAWcgrU5bWLHlA0zlQ5M=";
        } else {
          archiveName = "Godot_v4.4-stable_linux.x86_64";
          binaryName = "Godot_v4.4-stable_linux.x86_64";
          sha256 = "sha256-BdLE1vm1KmIN9Li5vdUROhpT6oP27dFgQtYJ/STsdaQ=";
        };
      }; "dev2" = {
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.4-dev2_mono_linux_x86_64";
          binaryName = "Godot_v4.4-dev2_mono_linux.x86_64";
          sha256 = "sha256-/d+lRbUSG/WIpH+EXNfiA+H6bSWQlRtjdyBZ6XWP9bM=";
        } else {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        };
      };
    }; "4.3" = {
      "stable" = {
        arm32-linux = if dotnet then {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        } else {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        };
        arm64-linux = if dotnet then {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        } else {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        };
        x86_32-linux = if dotnet then {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        } else {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        };
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.3-stable_mono_linux_x86_64";
          binaryName = "Godot_v4.3-stable_mono_linux.x86_64";
          sha256 = "sha256-7N881aYASmVowZlYHVi6aFqZBZJuUWd5BrdvvdnK01E=";
        } else {
          archiveName = "Godot_v4.3-stable_linux.x86_64";
          binaryName = "Godot_v4.3-stable_linux.x86_64";
          sha256 = "sha256-feVkRLEwsQr4TRnH4M9jz56ZN+5LqUNkw7fdEUJTyiE=";
        };
      };
    }; "4.2.2" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "Godot_v4.2.2-stable_mono_linux_x86_64";
          binaryName = "Godot_v4.2.2-stable_mono_linux.x86_64";
          sha256 = "sha256-T+Bz/ZnbzbpKi+p4a3ayWk3+4u+m8qoNT0D0Q9Cd4/Q=";
        } else {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        };
      };
    }; "4.1" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        } else {
          archiveName = "Godot_v4.1-stable_linux.x86_64";
          binaryName = "Godot_v4.1-stable_linux.x86_64";
          sha256 = "sha256-CnAAtG8+LKzdEezOF22Pv+I9VZka60TAJDXaKp7pmio=";
        };
      };
    }; "3.3" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        } else {
          archiveName = "Godot_v3.3-stable_x11.64";
          binaryName = "Godot_v3.3-stable_x11.64";
          sha256 = "sha256-/k6OUB8wn/KTH4PUCkyJDlOi5KRP4HfVn6/QzCnjNDI=";
        };
      };
    }; "3.0" = {
      "stable" = {
        x86_64-linux = if dotnet then {
          archiveName = "";
          binaryName = "";
          sha256 = "";
        } else {
          archiveName = "Godot_v3.0-stable_x11.64";
          binaryName = "Godot_v3.0-stable_x11.64";
          sha256 = "sha256-kdYGqmm7bUXr0Ujxb4WrrjA5jbzfPvDhPHrcyxYmPgM=";
        };
      };
    }; "2.0.1" = {
      "stable" = {
        x86_64-linux = { # !!! Broken !!!
          archiveName = "Godot_v2.0.1_stable_x11.64";
          binaryName = "Godot_v2.0.1_stable_x11.64";
          sha256 = "sha256-xbEsVwrbVbUg1h3CledukxkPJ4oMDF3PCaJzEZpTH28=";
        };
      };
    }; "1.1" = {
      "stable" = {
        x86_64-linux = { # !!! Broken !!!
          archiveName = "Godot_v1.1_stable_x11.64";
          binaryName = "Godot_v1.1_stable_x11.64";
          sha256 = "sha256-CTp0GEiOY9GWwV+0jsvcqv1U0qgdEFt4UjaAgdotdkg=";
        };
      };
    };
  };
in stdenv.mkDerivation rec {
  powner = "godotengine";
  pname = "godot"; # Fetches binaries from godot-builds --> https://github.com/godotengine/godot-builds/releases
  name = "${pname}-${version}"
    + (if qualifier == "stable" then "" else "-${qualifier}")
    + (if dotnet then "-mono" else "");

  displayName = "Godot"
    + (if qualifier == "stable"
    then " ${version}"
    else " ${version}-${qualifier}"
    ) + (if dotnet then " Mono" else "");

  archive = fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.archiveName;
  binary = fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.binaryName;

  # Fetch binary
  src = fetchurl {
    url = "https://github.com/${powner}/${pname}-builds/releases/download/${version}-${qualifier}/${archive}.zip";
    sha256 = fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.sha256;
  };

  # Create desktop entry
  desktopEntry = pkgs.makeDesktopItem {
    name = pname;
    type = "Application";
    desktopName = displayName;
    exec = if dotnet then "/run/current-system/sw/bin/${name}-d/${name} %f" else "${name} %f";
    icon = name;
    terminal = false;
    genericName = "Libre game engine";
    comment = "Multi-platform 2D and 3D game engine with a feature-rich editor";
    mimeTypes = [ "application/x-godot-project" ];
    categories = [ "Development" "IDE" ];
    prefersNonDefaultGPU = true;
  };

  # Fetch icon for desktop-file
  icon = fetchurl {
    url = if version >= "4.7" then "https://raw.githubusercontent.com/${powner}/${pname}/${version}-stable/misc/logo/icon.svg"
      else if version >= "2.0.1" then "https://raw.githubusercontent.com/${powner}/${pname}/${version}-stable/icon.svg"
      else "https://raw.githubusercontent.com/${powner}/${pname}/2.0-stable/godot_icon.svg";
    sha256 = if version >= "4.5.1"   then "sha256-FEOul0hCuBdl1bUOanKeu/Qeui6eUVqwkZ8upci49HU="
      else if version >= "4.3" then "sha256-epEgD5t/13ch698B6p9fm3sSk3zy613mzXQ4k5hewEg="
      else if version >= "4.2.2" then "sha256-KHcBh7bx0/3IqMAYef76GhfDUJI+0mNJ4P3dEdbfTHw="
      else if version >= "4.1"   then "sha256-9f3hM9iOaOitSHaKW0+rrJ6tEG24QoWc9g2SVs4Skl4="
      else if version >= "3.3"   then "sha256-HpXm0lorX7jatj2/AxaebcBRiK7sKCkyif0RzqtA5uI="
      else if version >= "3.0"   then "sha256-2H9Mw2/3HdmoBXV6b4tDgHyzELD1EiNNIwTemQ+Vl9c="
      else if version >= "2.0.1" then "sha256-ZMFnX3CmIuwq5jPsn/s0SY64GlneM4ITs1vUBWLxKZs="
      else                            "sha256-+Hk2Vdh+f4jL4AtO0indusDRjZJ9lLbrOCf/fpaahUo=";
  };

  monoStarter = pkgs.writeShellScript "${name}.sh" '''';

  nativeBuildInputs = [ unzip ];

  buildInputs = [ ];

  # 1. Unpack Phase:
  unpackPhase = ''
      unzip $src -d $name
      cd $name/${if dotnet then "${archive}" else ""}
  '';

  # 2. Patch Phase:
  # Skip patch phase
  dontPatch = true;

  # 3. Configure Phase:
  # Skip configure phase
  dontConfigure = true;

  # 4. Build Phase:
  # Skip build phase
  dontBuild = true;

  # 5. Check Phase:
  # Skipped (doCheck == false)

  # 6. Install Phase:
  # - coping files in archive to $out/bin and renaming binary to ${name}
  # - adding desktop-file to $out/share/applications
  # - adding icon for desktop file
  installPhase = if dotnet then ''
    mkdir -p $out/bin/${name}-d
    cp -r -t $out/bin/${name}-d *
    mv $out/bin/${name}-d/${binary} $out/bin/${name}-d/${name}
    chmod 555 $out/bin/${name}-d/${name}
    cp $monoStarter $out/bin/${name}
    ls -la $out/bin
    chmod +w $out/bin/${name}
    echo $out/bin/${name}-d/${name} >> $out/bin/${name}
    chmod 555 $out/bin/${name}
    install -m 444 -D ${desktopEntry}/share/applications/${pname}.desktop -T $out/share/applications/org.${powner}.${name}.desktop
    substituteInPlace $out/share/applications/org.${powner}.${name}.desktop \
    --replace 'Version=1.5' 'Version=${version}'
    chmod 555 $out/share/applications/org.${powner}.${name}.desktop
    mkdir -p $out/share/icons/hicolor/scalable/apps
    cp ${icon} $out/share/icons/hicolor/scalable/apps/${name}.svg
  '' else ''
    mkdir -p $out/bin
    cp -r -t $out/bin *
    mv $out/bin/${binary} $out/bin/${name}
    chmod 555 $out/bin/${name}
    install -m 444 -D ${desktopEntry}/share/applications/${pname}.desktop -T $out/share/applications/org.${powner}.${name}.desktop
    substituteInPlace $out/share/applications/org.${powner}.${name}.desktop \
    --replace 'Version=1.5' 'Version=${version}'
    chmod 555 $out/share/applications/org.${powner}.${name}.desktop
    mkdir -p $out/share/icons/hicolor/scalable/apps
    cp ${icon} $out/share/icons/hicolor/scalable/apps/${name}.svg
  '';

  # 7. Fixup Phase: https://nixos.org/manual/nixpkgs/stable/#ssec-fixup-phase
  # Performs Nix-specific post-processing actions on the files under $out
  # Default:
  # - moves man/.doc/ and info/ subdirectories of $out to share/
  # - strips libraries and executables of debug information
  # - On Linux: applies the patchelf command to ELF executables and libraries to remove unused directories from the RPATH in order to prevent unnecessary runtime dependencies
  # - rewrites the interpreter paths of shell scripts to paths found in PATH. E.g., /usr/bin/perl will be rewritten to /nix/store/some-perl/bin/perl found in PATH

  # 8. InstallCheck Phase:
  # Skipped (doInstallCheck == false)

  # 9. Distribution Phase:
  # Skipped (doDist attribute isn't set)

  # https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes
  meta = with lib; {
    homepage = "https://godotengine.org/";
    description = "Free and Open Source 2D and 3D game engine (binary)";
    downloadPage = "https://github.com/${powner}/${pname}-builds/releases";
    license = licenses.mit; # <-- see https://nixos.org/manual/nixpkgs/stable/#sec-meta-license
    maintainers = with maintainers; [ teedragon13 ];
    platforms = [ "x86_64-linux" ]; # <-- see https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms
    mainProgram = name;
  };
}
# <-- Derviation

  );
in {
  perSystem = { pkgs, system, ... }: {
    packages.godot = pkgs.callPackage package { };
    packages.godot-mono = pkgs.callPackage package { dotnet = true; };
    packages.godot-4-8 = pkgs.callPackage package { version = "4.8"; };
    packages.godot-4-8-mono = pkgs.callPackage package { version = "4.8"; dotnet = true; };
    packages.godot-4-7-2 = pkgs.callPackage package { version = "4.7.2"; };
    packages.godot-4-7-2-mono = pkgs.callPackage package { version = "4.7.2"; dotnet = true; };
    packages.godot-4-7 = pkgs.callPackage package { version = "4.7"; };
    packages.godot-4-7-mono = pkgs.callPackage package { version = "4.7"; dotnet = true; };
    packages.godot-4-6-1 = pkgs.callPackage package { version = "4.6.1"; };
    packages.godot-4-6-1-mono = pkgs.callPackage package { version = "4.6.1"; dotnet = true; };
    packages.godot-4-6 = pkgs.callPackage package { version = "4.6"; };
    packages.godot-4-6-mono = pkgs.callPackage package { version = "4.6"; dotnet = true; };
    packages.godot-4-5-2 = pkgs.callPackage package { version = "4.5.2"; };
    packages.godot-4-5-2-mono = pkgs.callPackage package { version = "4.5.2"; dotnet = true; };
    packages.godot-4-5-1 = pkgs.callPackage package { version = "4.5.2"; };
    packages.godot-4-5-1-mono = pkgs.callPackage package { version = "4.5.2"; dotnet = true; };
    packages.godot-4-4 = pkgs.callPackage package { version = "4.4"; };
    packages.godot-4-4-mono = pkgs.callPackage package { version = "4.4"; dotnet = true; };
    packages.godot-4-3 = pkgs.callPackage package { version = "4.3"; };
    packages.godot-4-3-mono = pkgs.callPackage package { version = "4.3"; dotnet = true; };
    packages.godot-4-2-2-mono = pkgs.callPackage package { version = "4.2.2"; dotnet = true; };
  };
}