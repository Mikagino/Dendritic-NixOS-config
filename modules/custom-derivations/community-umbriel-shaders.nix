{ ... }:

let
  # Hierarchy: fetchArgs.${kind}.${effect}.{$hash}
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
        "kzzzt-close" = "sha256-b1PiWL3Hv8tl5c12+cOexfAh7q671Z6Zv/g0p2VprSY=";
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

  package = (

# Derivation -->
{
  lib,
  stdenvNoCC,
  fetchurl,
  pkgs,
  unzip,
  kind ? "animation",
  effect ? "accordion-slam",
  ...
}:

stdenvNoCC.mkDerivation rec {
  powner = "noctalia-dev";
  pname = "community-umbriel-shaders"; # Fetches .toml and shaders from https://github.com/noctalia-dev/community-umbriel-shaders
  name = "${pname}-${kind}-${effect}";

  displayName = "Community Umbriel Shaders";

  # Fetch sub-directory for single effect
  src = pkgs.fetchFromGitHub {
    owner = "${powner}";
    repo = "${pname}";
    rootDir = "${kind}/${effect}";
    hash = fetchArgs.${kind}.${effect};
    rev = "faf0a424946d3bdb03df797b0dd7a5eea9ea95a4";
  };

  dontUnpack = true;
  dontPatch = true;
  dontConfigure = true;
  dontBuild = true;

  # 6. Install Phase:
  # - copy all files to share
  installPhase = ''
    mkdir -v -p $out/share/umbriel/effects/${kind}/${effect}
    cp -r -v -t $out/share/umbriel/effects/${kind}/${effect} $src/*
  '';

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

  # automatically creates a set of overlays based on the fetchArgs structure
  mkNestedOverlay = pkgs:
    builtins.mapAttrs # Apply function (first parameter) to set (second parameter), returns all the kinds with empty effects
      (kind: effects:
        builtins.mapAttrs # Apply function (first parameter) to set (second parameter), returns all the effect overlays within one kind
          ( effect: _: final.callPackage package { inherit kind effect; })
          effects)
      fetchArgs; # contains kind.effect.hash

in {
  flake.overlays.community-umbriel-shaders = final: prev: {
    community-umbriel-shaders = mkNestedOverlay final;
  };
}