{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  systemd.services.komga-compose = {
    description = "Pull and start Komga";
    requires = [ "docker.service" ];
    after = [ "docker.service" ];

    path = [ pkgs.docker pkgs.docker-compose ];

    serviceConfig = {
      Type = "oneshot";
      User = "blair";
      WorkingDirectory = "/home/blair/Projects/komga";
    };

    script = ''
      docker-compose pull
      docker-compose up -d
    '';
  };

  systemd.timers.komga-compose = {
    description = "Start Komga one minute after boot";
    wantedBy = [ "timers.target" ];

    timerConfig = {
      OnBootSec = "1min";
      Unit = "komga-compose.service";
    };
  };
}

