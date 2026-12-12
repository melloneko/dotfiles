{ inputs, ... }:
{
  flake.modules.nixos.noctalia = { pkgs, ... }: {
    imports = [
      inputs.umbriel.nixosModules.default
      inputs.luciole.nixosModules.default
    ];

    programs.umbriel.enable = true;  # also installs the portal and a login session
    programs.luciole.enable = true;  # assumed option name, check the docs

    environment.systemPackages = [
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
    };
  };
}
