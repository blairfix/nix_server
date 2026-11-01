{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  systemd.services.ladder-compose = {
    description = "Pull and start Ladder";
    requires = [ "docker.service" ];
    after = [ "docker.service" ];

    path = [ pkgs.docker pkgs.docker-compose ];

    serviceConfig = {
      Type = "oneshot";
      User = "blair";
      WorkingDirectory = "/home/blair/Projects/ladder";
    };

    script = ''
      docker-compose pull
      docker-compose up -d
    '';
  };

  systemd.timers.ladder-compose = {
    description = "Start Ladder one minute after boot";
    wantedBy = [ "timers.target" ];

    timerConfig = {
      OnBootSec = "1min";
      Unit = "ladder-compose.service";
    };
  };
}

