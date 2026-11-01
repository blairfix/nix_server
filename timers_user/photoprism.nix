{ pkgs, ... }:

{
  systemd.services.photoprism-compose = {
    description = "Pull and start PhotoPrism";
    requires = [ "docker.service" ];
    after = [ "docker.service" ];

    path = [ pkgs.docker pkgs.docker-compose ];

    serviceConfig = {
      Type = "oneshot";
      User = "blair";
      WorkingDirectory = "/home/blair/Projects/photoprism";
    };

    script = ''
      docker-compose pull
      docker-compose up -d
    '';
  };

  systemd.timers.photoprism-compose = {
    description = "Start PhotoPrism one minute after boot";
    wantedBy = [ "timers.target" ];

    timerConfig = {
      OnBootSec = "1min";
      Unit = "photoprism-compose.service";
    };
  };
}

