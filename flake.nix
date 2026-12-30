{
  description = "Mikagino's Dentritic NixOS";

  inputs = {
    # NixOS packages
		nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
		nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    # Necessary for Dendritic
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # blender binary, including cuda
    blender-cuda.url = "github:ProodjePindakaas/nix-warez?dir=blender";

    # Wwise binary in private repo
    # wwise = {
    #   url = "github:Mikagino/Wwise-Executables";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # Secrets management
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    # Mango window manager
    # https://wiki.nixos.org/wiki/Mango
    # https://mangowm.github.io/docs/wm/nix-options/
    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Mango wayland bar
    # https://github.com/mangowm/mangobar/wiki/
    mangobar = {
      url = "github:mangowm/mangobar";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Stylix (Theming Framework) 
    # https://nix-community.github.io/stylix/
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    ###########################################################################
    ##### Noctalia dev #####
    ###########################################################################
    # Desktop shell
    # https://docs.noctalia.dev/noctalia
    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    luciole.url = "github:noctalia-dev/luciole"; # File manager

    umbriel.url = "github:noctalia-dev/umbriel"; # Window manager

    # Noctalia pomodoro timer plugin
    pomodoro-heatmap = {
      url = "github:Adam-Gassem/pomodoro-heatmap";
      flake = false;
    };

    # Qt theming
    qtengine = {
      url = "github:kossLAN/qtengine";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # nixConfig = {
  #   extra-substituters = [ "https://noctalia.cachix.org" ];
  #   extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  # };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs ; }
      (inputs.import-tree ./modules);
}
