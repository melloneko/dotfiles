# The one place that assembles "aspects" into an actual machine.
# Everything referenced here (config.flake.modules.nixos.*) is defined by
# some file under ../nixos/, each of which is a self-contained, single-
# purpose feature — this file just lists which features this host wants.
{ inputs, config, ... }:
let
  host = {
    name = "nixos";
    username = "shrek";
    homeDirectory = "/home/shrek";
    flakeDirectory = "/home/shrek/nixos-config";
    uid = 1000;
  };
in
{
  flake.nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs host; };
    modules = [
      ../../hardware-configuration.nix

      config.flake.modules.nixos.boot
      config.flake.modules.nixos.locale
      config.flake.modules.nixos.networking
      config.flake.modules.nixos.bluetooth
      config.flake.modules.nixos.users
      config.flake.modules.nixos.desktop
      config.flake.modules.nixos.audio
      config.flake.modules.nixos.services
      config.flake.modules.nixos.system
      config.flake.modules.nixos.fonts
      config.flake.modules.nixos.btrfs
      config.flake.modules.nixos.gaming
      config.flake.modules.nixos.secrets
      config.flake.modules.nixos.backups
      config.flake.modules.nixos.impermanence
      config.flake.modules.nixos.spicetify
      config.flake.modules.nixos.keyring
      config.flake.modules.nixos.craftapps
      config.flake.modules.nixos.chinese-input
      config.flake.modules.nixos.noctalia
      config.flake.modules.nixos.openrazer

      inputs.qylock.nixosModules.default
      inputs.sops-nix.nixosModules.sops
      inputs.impermanence.nixosModules.impermanence
      inputs.home-manager.nixosModules.default
      ({ host, ... }: {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit inputs host; };
        home-manager.users.${host.username} = config.flake.modules.homeManager.shrek;
      })
      inputs.nix-craftapps.nixosModules.default
    ];
  };
}
