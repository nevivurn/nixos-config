final: prev:

import ./default.nix prev
// {
  claude-code = prev.claude-code.overrideAttrs {
    postInstall = ''
      wrapProgram $out/bin/${prev.claude-code.meta.mainProgram} \
        --set CLAUDE_CODE_DISABLE_MOUSE 1
    '';
  };

  # ref: https://github.com/charmbracelet/glow/pull/1036
  # ref: https://github.com/charmbracelet/glamour/pull/580
  glow = prev.glow.overrideAttrs (
    _: prevAttrs: {
      patches = (prevAttrs.patches or [ ]) ++ [
        (final.fetchpatch2 {
          url = "https://github.com/charmbracelet/glow/commit/743b31cc3fa7ef139472fab34fa55c9bd50c46ba.patch?full_index=1";
          hash = "sha256-Ck5trJdop1o7Y3tw2onSvrj7031M7y+3K0kdEbUp0Tc=";
        })
      ];
      modPostBuild = ''
        patch -p1 -d vendor/charm.land/glamour/v2 < ${
          final.fetchpatch2 {
            url = "https://github.com/charmbracelet/glamour/commit/fa47020bc2861414d97d8dcaae2346764c24c7c0.patch?full_index=1";
            includes = [ "ansi/elements.go" ];
            hash = "sha256-OdbaUuirjZtgQQ8AsIw0lXNyblbuxkDk7avJWBFRWVA=";
          }
        }
      '';
      vendorHash = "sha256-e1Op/7kPsX86DY45tW9jfPBIr9lvuCtHNsq6ZhhrzQo=";
    }
  );
}
