{ inputs, ... }:

let
  package = (

# Derivation -->
{
  lib,
  stdenv,
  fetchurl,
  pkgs,
  unzip,
  kind ? "animation",
  effect ? "accordion-slam",
  ...
}:

let
  # Hierarchy: fetchArgs.${kind}.${name}.{$hash}
  # use lib.fakeHash when pulling the first time
  fetchArgs = {
    "animation" = {
        "blood-in" = "sha256-hxeHWGzfTxwDs60F1AuNV8B3hbDuvofdsyA9gOAI4b0=";
        "blood-out" = "sha256-cpfno8sSO4++Y33hJuW8LyrlJsaR87I0d4XZIhUmPi4=";
        "workspace-noctalia-wave" = "sha256-/mCeUGfmIaGZvIdzi4qgf5664joSClU0KMsV8g2/Hi0=";
        "fractal-iris" = "sha256-UxHXxDYli7PpOIes7HqqVpSnP+fF1RTkyUy8kqCgiAo=";
        "glitch" = "sha256-LZWxNuwBsuH/9vjuUSIW/0Qhq9byYhldzfJMZCiB58w=";
        "magic" = "sha256-OdYve59s+upW5kOekCKNOjdtENtINUaFWvDhjWZJmps=";
        "ink-drain" = "sha256-GI3Wbxo+GiOns8AsKRpJ8pHSLsXMuXYFOzeiYY5NCnU=";
        "signal-break" = "sha256-U8DwBwRIot679P6eDiV4QNk9OVIsGqzDb0K8cVtMijk=";
    };
    "backdrop" = [];
    "border" = [];
    "window" = {
      "parchment-dark" = "sha256-448VFTmzS71tsenKe64haRGRurbWZfDQbW/IBaoMK04=";
    };
    "screen" = [];
    "cursor" = {
      "train-tracks" = "sha256-6SlvhngLyuiKXGfy/RpCgmzl5F7vFQpgRfNyHr/MmoU=";
      "fairy-tail" = "sha256-xASWxgFDiSVNI/4JrVFn38ieM5+xYbXN/1M57JoQclo=";
      "crimson-thread" = "sha256-m3kcYZMdkELPWo43d/nTT8znQimKk1goH+RQ50seZmE=";
      "frayed-veil" = "sha256-HZ3C+bYBPx0rCgnifMtcViuQSl9zIulyMOzucdOh0U8=";
    };
  };
in stdenv.mkDerivation rec {
  powner = "noctalia-dev";
  pname = "community-umbriel-shaders"; # Fetches .toml and shaders from https://github.com/noctalia-dev/community-umbriel-shaders
  name = "${pname}-${kind}-${effect}";

  displayName = "Community Umbriel Shaders";

  # Fetch binary
  src = pkgs.fetchFromGitHub {
    owner = "${powner}";
    repo = "${pname}";
    rootDir = "${kind}/${effect}";
    hash = fetchArgs.${kind}.${effect};
    rev = "faf0a424946d3bdb03df797b0dd7a5eea9ea95a4";
    # url = "https://github.com/${powner}/${pname}/${kind}/${name}";
    # sha256 = fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.sha256;
  };

  nativeBuildInputs = [ unzip ];

  buildInputs = [ ];

  # 1. Unpack Phase:
  dontUnpack = true;
  # unpackPhase = ''
  #     unzip $src -d $name
  #     cd $name
  # '';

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
  # - copy all files to share
  installPhase = ''
    mkdir -v -p $out/share/umbriel/effects/${kind}/${effect}
    cp -r -v -t $out/share/umbriel/effects/${kind}/${effect} $src/*
  '';
    # cock :)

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
    homepage = "https://github.com/noctalia-dev/community-umbriel-shaders";
    description = "A collection of reusable GLSL effects for the Umbriel Wayland compositor, organised by kind.";
    downloadPage = "https://github.com/noctalia-dev/community-umbriel-shaders";
    license = lib.licenses.OR [ licenses.mit licenses.gpl3Plus ]; # <-- see https://nixos.org/manual/nixpkgs/stable/#sec-meta-license
    maintainers = with maintainers; [ mikagino ];
    platforms = [ "x86_64-linux" ]; # <-- see https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms
    mainProgram = name;
  };
}
# <-- Derivation

  );
in {
  perSystem = { pkgs, system, ... }: {
    # animation
    packages.community-umbriel-shaders_animation_blood-in = pkgs.callPackage package { kind = "animation"; effect = "blood-in"; };
    packages.community-umbriel-shaders_animation_blood-out = pkgs.callPackage package { kind = "animation"; effect = "blood-out"; };
    packages.community-umbriel-shaders_animation_workspace-noctalia-wave = pkgs.callPackage package { kind = "animation"; effect = "workspace-noctalia-wave"; };
    packages.community-umbriel-shaders_animation_fractal-iris = pkgs.callPackage package { kind = "animation"; effect = "fractal-iris"; };
    packages.community-umbriel-shaders_animation_glitch = pkgs.callPackage package { kind = "animation"; effect = "glitch"; };
    packages.community-umbriel-shaders_animation_magic = pkgs.callPackage package { kind = "animation"; effect = "magic"; };
    packages.community-umbriel-shaders_animation_ink-drain = pkgs.callPackage package { kind = "animation"; effect = "ink-drain"; };
    packages.community-umbriel-shaders_animation_signal-break = pkgs.callPackage package { kind = "animation"; effect = "signal-break"; };

    # window
    packages.community-umbriel-shaders_window_parchment-dark = pkgs.callPackage package { kind = "window"; effect = "parchment-dark"; };

    # cursor
    packages.community-umbriel-shaders_cursor_train-tracks = pkgs.callPackage package { kind = "cursor"; effect = "train-tracks"; };
    packages.community-umbriel-shaders_cursor_fairy-tail = pkgs.callPackage package { kind = "cursor"; effect = "fairy-tail"; };
    packages.community-umbriel-shaders_cursor_crimson-thread = pkgs.callPackage package { kind = "cursor"; effect = "crimson-thread"; };
    packages.community-umbriel-shaders_cursor_frayed-veil = pkgs.callPackage package { kind = "cursor"; effect = "frayed-veil"; };
  };
}