{ pkgs, inputs, nixpkgs, ... }:

{
  home.packages = with pkgs; [
    androidsdk
    android-studio
    android-tools

    apktool
    apksigcopier
    apksigner

    # emulator
    waydroid

  ];

  # accept android-sdk-license
  nixpkgs.config = {
    android_sdk.accept_license = true;
  };
}
