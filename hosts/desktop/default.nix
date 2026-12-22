{
  imports = [
    ./hardware-configuration.nix
    ./selfhosted/ai.nix
    ./selfhosted/audiobookshelf.nix
    # ./selfhosted/databases.nix
    ./selfhosted/freshrss.nix
    ./selfhosted/home-assistant.nix
    ./selfhosted/invidious.nix
    ./selfhosted/jellyfin.nix
    ./selfhosted/nix-serve.nix
    ./selfhosted/qbittorrent.nix
    ./selfhosted/sunshine.nix
    ./selfhosted/syncthing.nix
    ./selfhosted/vscode-server.nix
    ./gamescope-session.nix
    ./nvidia.nix
    ./rgb.nix
    # commented to prevent long qemu rebuilds on every nixos-rebuild
    # ./virtualization.nix 
    ./wake-on-lan.nix
    ./../../modules/core
  ];
}
