{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    go          # Go compiler & toolchain
    gopls       # Official Go language server
    golangci-lint
    delve       # Debugger
  ];
}