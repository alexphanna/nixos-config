{ pkgs, ... }:
{
  home.packages = with pkgs; [
    gimp
    libresprite
    galculator
    unstable.tux-manager # task manager
    unstable.proton-vpn
    mcomix
    unstable.discord

    google-chrome
    easyeffects

    chiaki-ng
    unstable.epic-games-launcher
    heroic
    ppsspp
    pcsx2
  ];
}
