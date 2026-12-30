{
  inputs = {
    mango.url = "github:mangowm/mango";
    mango.inputs.nixpkgs.follows = "nixpkgs";
    DarkShadowShell.url = "github:shadowww-dev/DarkShadowShell";
    # Channel tarball instead of github:nixos/nixpkgs to avoid GitHub API
    # rate limits on `nix flake update`.
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };
    import-tree = {
      url = "github:vic/import-tree";
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    qylock = {
      url = "github:Darkkal44/qylock";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-craftapps = {
      url = "github:olafkfreund/nix-craftapps";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Noctalia, Umbriel and Luciole are published on noctalia.cachix.org.
    # Do NOT set inputs.nixpkgs.follows on these: overriding their nixpkgs
    # changes the derivation hashes and causes cache misses. The `cachix`
    # branch always points at the most recently cached commit.
    umbriel.url = "github:noctalia-dev/umbriel";
    # Luciole declares a floating channel tarball for nixpkgs, so on channel
    # bumps its hash drifts away from the cached build. Pin it to the channel
    # revision noctalia.cachix.org built against.
    luciole = {
      url = "github:noctalia-dev/luciole/cachix";
      inputs.nixpkgs.url = "https://releases.nixos.org/nixos/unstable/nixos-27.05pre1151249.cdaea047fcab/nixexprs.tar.zst";
    };
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lunarvim = {
      url = "github:LunarVim/LunarVim";
      flake = false;
    };
  };

  # import-tree recursively imports every .nix file under ./modules as a
  # flake-parts module. No manual "imports = [ ... ]" list to maintain —
  # dropping a new file in ./modules is enough for it to be picked up.
  outputs = inputs:
    (inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      inputs.import-tree ./modules
    )) // {
      # Flake-level cache declaration: applies to `nix`/`nh` commands using this
      # flake even before the NixOS config (modules/nixos/noctalia.nix) is active.
      nixConfig = {
        extra-substituters = [ "https://noctalia.cachix.org" ];
        extra-trusted-public-keys = [
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        ];
      };
    };
}
