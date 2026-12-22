{ pkgs, username, ... }:
{
  # services.mongodb.enable = true;
  # services.vector.enable = true;
  # services.redis.enable = true;
  services.postgresql.enable = true;
  services.tomcat.enable = true;

  environment.systemPackages = with pkgs; [
    # mongodb-compass
    rainfrog
  ];

  # In /etc/nixos/configuration.nix
  virtualisation.docker = {
    enable = true;
  };

  # Optional: Add your user to the "docker" group to run docker without sudo
  users.users.${username}.extraGroups = [ "docker" ];

}