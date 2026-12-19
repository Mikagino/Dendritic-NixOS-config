{ inputs, ... }:

let
  package = (

# Derivation -->
{
  lib,
  stdenv,
  stdenvNoCC,
  fetchurl,
  pkgs,
  unzip,
  version ? "2026.1.3",
  qualifier ? "stable",
  ...
}:

let
  # Hierarchy: fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.(archiveName|binaryName|sha256)
  fetchArgs = {
    "2026.1.5" = {
      "stable" = {
        x86_64-linux = {
          archiveName = "Wwise-2026.1.5";
          binaryName = "Wwise-2026.1.5";
          sha256 = "sha256-8c4wnD/ER89MWjHTCjBaeMyGq1RexGxW/LCY40VTLTg="; # use lib.fakeHash if you don't know the hash
          url = "https://api.github.com/repos/Mikagino/wwise-binaries/tarball/2026.1.5-stable";
        };
      };
    };
    # "2026.1.3" = {
    #   "stable" = {
    #     x86_64-linux = {
    #       archiveName = "Wwise-2026.1.3";
    #       binaryName = "Wwise-2026.1.3";
    #       sha256 = "sha256-QjyBgQTIwElrtuwqAAvnrthGdwWiPXOR4du1T2Fc5iU=";
    #     };
    #   };
    # };
  };
  
  fetchurlWithAuth = { url, sha256, ... }@attrs:
      pkgs.fetchurl (attrs // {
        inherit url sha256;
        netrcPhase = ''
          curlOpts="--netrc-file /etc/nix/netrc"
        '';
    });
  
  customFetch = { url, sha256, ... }@attrs:
    stdenvNoCC.mkDerivation ({
      powner = "Mikagino";
      name = "custom-fetcher";
      url = url;
      outputHashAlgo = "sha256";
      outputHash = sha256;
      phases = "buildPhase";
      builder = ./custom-builder.sh;
      nativeBuildInputs = [ pkgs.curl ];
      preferLocalBuild = true;
      impureEnvVars = [ "MYSECRET" ];
    });
  
in stdenv.mkDerivation rec {
  powner = "Mikagino";
  pname = "wwise"; # Fetches binaries from wwise-binaries --> https://github.com/Mikagino/wwise-binaries/releases
  name = "${pname}-${version}"
    + (if qualifier == "stable" then "" else "-${qualifier}");

  displayName = "Wwise"
    + (if qualifier == "stable"
    then " ${version}"
    else " ${version}-${qualifier}"
    );

  archive = fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.archiveName;
  binary = fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.binaryName;
  apiUrl = fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.url;

  # Fetch binary
  # src = stdenv.fetchurlBoot {
  #   url = "https://github.com/${powner}/${pname}-binaries/releases/download/${version}-${qualifier}/${archive}.tar.xz";
  #   sha256 = fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.sha256;
  #   #curlOpts = "--netrc-file /etc/nix/netrc";
  # };
  src = builtins.fetchTarball {
    inherit name apiUrl;
    url = apiUrl;
    sha256 = fetchArgs.${version}.${qualifier}.${stdenv.hostPlatform.system}.sha256;
    #curlOpts = "--netrc-file /etc/nix/netrc";
  };

  # Create desktop entry
  desktopEntry = pkgs.makeDesktopItem {
    name = pname;
    type = "Application";
    desktopName = displayName;
    exec = "wine ${name} %f";
    icon = name;
    terminal = false;
    genericName = "Audio authoring tool";
    comment = "Audio authoring tool";
    categories = [ "Development" "IDE" ];
    prefersNonDefaultGPU = true;
  };
    #mimeTypes = [ "application/x-godot-project" ];

  # TODO: Fetch icon for desktop-file
  # icon = fetchurl {
  #   url = if version >= "4.7" then "https://raw.githubusercontent.com/${powner}/${pname}/${version}-stable/misc/logo/icon.svg"
  #     else if version >= "2.0.1" then "https://raw.githubusercontent.com/${powner}/${pname}/${version}-stable/icon.svg"
  #     else "https://raw.githubusercontent.com/${powner}/${pname}/2.0-stable/godot_icon.svg";
  #   sha256 = if version >= "4.5.1"   then "sha256-FEOul0hCuBdl1bUOanKeu/Qeui6eUVqwkZ8upci49HU="
  #     else if version >= "4.3" then "sha256-epEgD5t/13ch698B6p9fm3sSk3zy613mzXQ4k5hewEg="
  #     else if version >= "4.2.2" then "sha256-KHcBh7bx0/3IqMAYef76GhfDUJI+0mNJ4P3dEdbfTHw="
  #     else if version >= "4.1"   then "sha256-9f3hM9iOaOitSHaKW0+rrJ6tEG24QoWc9g2SVs4Skl4="
  #     else if version >= "3.3"   then "sha256-HpXm0lorX7jatj2/AxaebcBRiK7sKCkyif0RzqtA5uI="
  #     else if version >= "3.0"   then "sha256-2H9Mw2/3HdmoBXV6b4tDgHyzELD1EiNNIwTemQ+Vl9c="
  #     else if version >= "2.0.1" then "sha256-ZMFnX3CmIuwq5jPsn/s0SY64GlneM4ITs1vUBWLxKZs="
  #     else                            "sha256-+Hk2Vdh+f4jL4AtO0indusDRjZJ9lLbrOCf/fpaahUo=";
  # };

  monoStarter = pkgs.writeShellScript "${name}.sh" '''';

  #nativeBuildInputs = [ tar ];

  buildInputs = [ ];

  # 1. Unpack Phase:
  unpackPhase = ''
      tar xvf ${archive}.tar.xz $name
      cd $name/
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
  installPhase = ''
    mkdir -p $out/bin
    cp -r -t $out/bin *
    mv $out/bin/${binary} $out/bin/${name}
    chmod 555 $out/bin/${name}
    install -m 444 -D ${desktopEntry}/share/applications/${pname}.desktop -T $out/share/applications/org.${powner}.${name}.desktop
  '';
    # substituteInPlace $out/share/applications/org.${powner}.${name}.desktop \
    # --replace 'Version=1.4' 'Version=${version}'
    # mkdir -p $out/share/icons/hicolor/scalable/apps
    # cp ${icon} $out/share/icons/hicolor/scalable/apps/${name}.svg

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
    homepage = "https://www.audiokinetic.com/en/wwise/overview";
    description = "Audio authoring application for the development of interactive media.";
    downloadPage = "https://github.com/${powner}/${pname}-Executables/releases";
    maintainers = with maintainers; [ mikagino ];
    platforms = [ "x86_64-linux" ]; # <-- see https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms
    mainProgram = name;
  };
}
# <-- Derivation

  );
in {
  # netrc-file = /etc/nix/netrc;

  # sops setup for private fetching
  # sops.secrets."github-netrc" = {
  #   sopsFile = ../features/secrets/github-netrc.yaml;
  #   path = "/etc/nix/netrc";
  #   owner = "root";
  #   group = "root";
  #   mode = "0400";
  # };

  # sops.secrets."github-netrc/password" = { };

  perSystem = { pkgs, system, ... }: {
    packages.wwise-2026-1-5 = pkgs.callPackage package { version = "2026.1.5"; };
    # packages.wwise-2026-1-3 = pkgs.callPackage package { version = "2026.1.3"; };
  };
}