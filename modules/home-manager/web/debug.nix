{pkgs, inputs, ...}:

{
  home.packages = with pkgs; [
    wireshark
    burpsuite
    mitmproxy # man-in-the-middle proxy
  ];
}
