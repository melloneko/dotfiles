# Umbriel compositor config and its optional Noctalia palette include.
{ ... }:
{
  flake.modules.homeManager.umbriel = {
    xdg.configFile = {
      "umbriel/config.toml".source = ../../config/umbriel/config.toml;
      "umbriel/noctalia.toml".source = ../../config/umbriel/noctalia.toml;
    };
  };
}
