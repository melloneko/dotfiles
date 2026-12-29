# Zed editor settings and the Noctalia theme.
{ ... }:
{
  flake.modules.homeManager.zed = {
    xdg.configFile = {
      "zed/settings.json".source = ../../config/zed/settings.json;
      "zed/themes/noctalia.json".source = ../../config/zed/themes/noctalia.json;
    };
  };
}
