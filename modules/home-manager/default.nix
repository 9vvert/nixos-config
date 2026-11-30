{ pkgs, inputs, ... }:

{
  imports = [
    ./ai
    ./binary
    ./editor
    ./game
    ./media
    ./shell
    ./terminal
    ./desktop
    ./input
    ./program
    ./develop
    ./office
    ./misc
    ./web
  ];
}