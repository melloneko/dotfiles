# Secrets management via sops-nix (age).
#
# One-time setup on each machine:
#   mkdir -p ~/.config/sops/age
#   age-keygen -o ~/.config/sops/age/keys.txt
# Add the public key to .sops.yaml, create secrets/secrets.yaml encrypted with
# `sops secrets/secrets.yaml`, then set `sops.defaultSopsFile` and declare
# `sops.secrets.<name>` in this aspect. secrets/ is gitignored.
{ ... }:
{
  flake.modules.nixos.secrets = { host, ... }: {
    sops = {
      age.keyFile = "${host.homeDirectory}/.config/sops/age/keys.txt";
      defaultSopsFormat = "yaml";
    };
  };
}
