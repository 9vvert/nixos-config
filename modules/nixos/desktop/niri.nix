{ pkgs, inputs, ... }:
let
  niriNoNuCompletions =
    pkgs.niri.overrideAttrs (old: {
      postInstall = (old.postInstall or "") + ''
        rm -f $out/share/nushell/vendor/autoload/niri.nu
      '';
    });
in
{

  programs.niri = {
    enable = true;
    package = niriNoNuCompletions;
  };
}
