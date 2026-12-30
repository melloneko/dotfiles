{ ... }:
{
  flake.modules.nixos.secrets = { host, ... }: {
    sops = {
      age.keyFile = "${host.homeDirectory}/.config/sops/age/keys.txt";
      defaultSopsFile = ../../secrets/secrets.yaml;
      defaultSopsFormat = "yaml";
      secrets.github_token.owner = "shrek";
    };

    nix.extraOptions = "!include /run/secrets/github_token";
  };
} 
