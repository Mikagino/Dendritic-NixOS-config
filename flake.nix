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
    # mangowm = {
    #   url = "github:mangowm/mango";
    #   inputs.nixpkgs.follows = "nixpkgs-unstable";
    # };

    # # Mango wayland bar
    # # https://github.com/mangowm/mangobar/wiki/
    # mangobar = {
    #   url = "github:mangowm/mangobar";
    #   inputs.nixpkgs.follows = "nixpkgs-unstable";
    # };
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs ; }
      (inputs.import-tree ./modules);
}
