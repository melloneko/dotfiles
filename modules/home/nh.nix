# nh (Nix CLI helper) and nom (Nix Output Monitor).
# `programs.nh` installs nh and sets NH_FLAKE so `nh os switch` / `nh home switch`
# work without passing the flake path; `nix-output-monitor` provides `nom`.
{ ... }:
{
  flake.modules.homeManager.nh = { pkgs, ... }: {
    programs.nh = {
      enable = true;
      flake = "/home/shrek/nixos-config";
      clean = {
        enable = true;
        extraArgs = "--keep-since 4d --keep 3";
      };
    };

    home.packages = [ pkgs.nix-output-monitor ];
  };
}
