{pkgs, config, ...} :

{
  home.sessionVariables = {
    JAVA_HOME = "${pkgs.jdk21}";

    # set a mutable directory for npm
    NPM_CONFIG_PREFIX = "${config.home.homeDirectory}/.npm-global";
  };

  home.packages = with pkgs; [
    lazygit
  ];

  home.sessionPath = [
    "${config.home.homeDirectory}/.npm-global/bin"
  ];
}