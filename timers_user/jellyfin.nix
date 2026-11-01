{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  systemd.services.jellyfin-compose = {
    description = "Pull and start Jellyfin";
    requires = [ "docker.service" ];
    after = [ "docker.service" ];

    path = [ pkgs.docker pkgs.docker-compose ];

    serviceConfig = {
      Type = "oneshot";
      User = "blair";
      WorkingDirectory = "/home/blair/Projects/jellyfin";
    };

    script = ''
      docker-compose pull
      docker-compose up -d
    '';
  };

  systemd.timers.jellyfin-compose = {
    description = "Start Jellyfin one minute after boot";
    wantedBy = [ "timers.target" ];

    timerConfig = {
      OnBootSec = "1min";
      Unit = "jellyfin-compose.service";
    };
  };
}

