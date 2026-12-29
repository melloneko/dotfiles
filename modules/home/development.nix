# Development tools and runtimes.
{ ... }:
{
  flake.modules.homeManager.development = { pkgs, ... }: {
    home.packages = with pkgs; [
      git
      lazygit
      neovim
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
      opencode
      concord-tui
      tmux
    ];
  };
}
