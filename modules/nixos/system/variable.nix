{pkgs,...}:

{

  environment.sessionVariables = {
    
    CHROME_BIN = lib.getExe pkgs.google-chrome;
    CHROME_HOME = "${pkgs.google-chrome}";
    CHROME_PATH = "${pkgs.google-chrome}/share/google/chrome/chrome";
  };
}