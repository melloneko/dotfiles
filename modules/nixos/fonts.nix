# System-wide fonts.
{ ... }:
{
  flake.modules.nixos.fonts = { pkgs, ... }: {
    fonts.packages = with pkgs; [
      nerd-fonts.fira-code
      monaspace
      nerd-fonts.jetbrains-mono
      monocraft
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
    ];
  };
}
