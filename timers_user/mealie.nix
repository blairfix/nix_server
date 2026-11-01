{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  systemd.services.mealie-compose = {
    description = "Pull and start Mealie";
    requires = [ "docker.service" ];
    after = [ "docker.service" ];

    path = [ pkgs.docker pkgs.docker-compose ];

    serviceConfig = {
      Type = "oneshot";
      User = "blair";
      WorkingDirectory = "/home/blair/Projects/mealie";
    };

    script = ''
      docker-compose pull
      docker-compose up -d
    '';
  };

  systemd.timers.mealie-compose = {
    description = "Start Mealie one minute after boot";
    wantedBy = [ "timers.target" ];

    timerConfig = {
      OnBootSec = "1min";
      Unit = "mealie-compose.service";
    };
  };
}

