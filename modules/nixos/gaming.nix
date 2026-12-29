# System-level gaming support (Steam is enabled in system.nix).
{ ... }:
{
  flake.modules.nixos.gaming = {
    programs.gamemode.enable = true;
  };
}
