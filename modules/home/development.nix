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
      nixfmt-rfc-style
      opencode
      concord-tui
      tmux
      ghostty
    ];

    xdg.configFile = {
      "nvim/init.lua".source = ../../config/nvim/init.lua;
      "nvim/lua".source = ../../config/nvim/lua;
      "nvim/.stylua.toml".source = ../../config/nvim/.stylua.toml;
    };
  };
}
