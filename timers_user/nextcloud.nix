{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  systemd.services.nextcloud-compose = {
    description = "Pull and start Nextcloud";
    requires = [ "docker.service" ];
    after = [ "docker.service" ];

    path = [ pkgs.docker pkgs.docker-compose ];

    serviceConfig = {
      Type = "oneshot";
      User = "blair";
      WorkingDirectory = "/home/blair/Projects/nextcloud";
    };

    script = ''
      docker-compose pull
      docker-compose up -d
    '';
  };

  systemd.timers.nextcloud-compose = {
    description = "Start Nextcloud one minute after boot";
    wantedBy = [ "timers.target" ];

    timerConfig = {
      OnBootSec = "1min";
      Unit = "nextcloud-compose.service";
    };
  };
}

