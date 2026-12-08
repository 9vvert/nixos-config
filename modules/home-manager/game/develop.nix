{pkgs, inputs, ...}:

{

  home.packages = with pkgs; [
    unity-hub
    godot
  ];
}
