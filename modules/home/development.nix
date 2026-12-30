# Development tools and runtimes.
{ ... }:
{
  flake.modules.homeManager.development = { pkgs, ... }: {
    home.packages = with pkgs; [
      git
      lazygit
      vim
      zed-editor
      vscode
      gcc
      gnumake
      gh
      python3
      nodejs
      ruby
      dotnet-sdk
      temurin-bin-25
      tree-sitter
      ripgrep
      fd
      nixfmt-rfc-style
      opencode
      concord-tui
      tmux
      ghostty
    ];
  };
}
