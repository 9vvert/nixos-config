{pkgs, inputs, ...}:

{
  imports = [
    ./codex
    ./claude-code
  ];

  home.packages = with pkgs; [
    opencode
  ];

}