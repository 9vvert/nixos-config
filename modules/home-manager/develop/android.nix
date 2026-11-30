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
    nur.repos.ataraxiasjel.waydroid-script  # waydroid脚本，包括libhoudini兼容层、Magisk安装等.

  ];

  # accept android-sdk-license
  nixpkgs.config = {
    android_sdk.accept_license = true;
  };
}
