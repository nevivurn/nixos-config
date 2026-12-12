pkgs:

let
  inherit (pkgs) callPackage;
in

{
  # custom passmenu allowing generic tools for dmenu / xdotool alternatives
  passmenu = callPackage ./passmenu { };

  context7-mcp = callPackage ./context7-mcp { };
}
