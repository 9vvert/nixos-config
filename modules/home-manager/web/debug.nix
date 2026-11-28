{pkgs, inputs, ...}:

{
  home.packages = with pkgs; [
    wireshark
    mitmproxy # man-in-the-middle proxy
  ];
}
