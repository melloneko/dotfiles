{ inputs, ... }:
{
  flake.modules.nixos.shadows = {
    imports = [
      inputs.mango.nixosModules.mango
      inputs.DarkShadowShell.nixosModules.default
      inputs.luciole.nixosModules.default
    ];

    programs.mango.enable = true;
    programs.luciole.enable = true;
    programs.shadows-shell = {
      user = "shrek";
      sddm = true; # DarkShadow's Material 3 login screen
    };
  };
}
