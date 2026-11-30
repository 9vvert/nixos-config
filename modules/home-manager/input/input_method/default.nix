{ config, pkgs, ... }:

{
  # fcitx
  home.file.".config/fcitx5/profile" = {
    source = ./fcitx5/profile;
    force = true;
  };
  home.file.".config/fcitx5/config" = {
    source = ./fcitx5/config;
    force = true;
  };
  home.file.".config/fcitx5/conf/classicui.conf" = {
    enable = false;
  };

  # rime
  home.file.".local/share/fcitx5/rime/default.custom.yaml" = {
    source = ./rime/default.custom.yaml;
    force = true;
    # Rime's mtime checks miss changes to files linked from the Nix store.
    # Invalidate only the compiled default config when its source changes.
    onChange = ''
      rm -f "${config.home.homeDirectory}/.local/share/fcitx5/rime/build/default.yaml"
    '';
  };
  home.file.".local/share/fcitx5/rime/terra_pinyin.custom.yaml" = {
    source = ./rime/terra_pinyin.custom.yaml;
    force = true;
  };
}
