{ pkgs, inputs, nixpkgs, ... }:

{
  home.packages = with pkgs; [
    androidsdk
    android-tools

    apktool
    apksigcopier
    apksigner

  ];

  # accept android-sdk-license
  nixpkgs.config = {
    android_sdk.accept_license = true;
  };
}
