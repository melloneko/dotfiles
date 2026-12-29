# Declarative persistence for stateful paths outside /home (which already lives
# on its own btrfs subvolume). This is soft impermanence: /persist is a plain
# directory on the root filesystem, so no root-wipe or migration is needed.
# To go full tmpfs-root impermanence later, move / to a dedicated subvolume and
# wipe it in initrd while keeping /persist mounted.
{ ... }:
{
  flake.modules.nixos.impermanence = {
    environment.persistence."/persist" = {
      hideMounts = true;
      directories = [
        "/var/log"
        "/var/lib/nixos"
        "/var/lib/bluetooth"
        "/var/lib/systemd/coredump"
        "/etc/NetworkManager/system-connections"
      ];
      files = [
        "/etc/machine-id"
      ];
    };
  };
}
