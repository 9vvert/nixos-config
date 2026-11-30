{pkgs,lib,...}:

{

  environment.sessionVariables = {
    CHROME_BIN = lib.getExe pkgs.google-chrome;
    CHROME_HOME = "${pkgs.google-chrome}";
    CHROMIUM_BIN = lib.getExe pkgs.google-chrome;
    CHROMIUM_HOME = "${pkgs.google-chrome}";
  };
}