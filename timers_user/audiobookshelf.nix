{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  systemd.services.audio-bookshelf-compose = {
    description = "Pull and start AudioBookshelf";
    requires = [ "docker.service" ];
    after = [ "docker.service" ];

    path = [ pkgs.docker pkgs.docker-compose ];

    serviceConfig = {
      Type = "oneshot";
      User = "blair";
      WorkingDirectory = "/home/blair/Projects/audio_bookshelf";
    };

    script = ''
      docker-compose pull
      docker-compose up -d
    '';
  };

  systemd.timers.audio-bookshelf-compose = {
    description = "Start AudioBookshelf one minute after boot";
    wantedBy = [ "timers.target" ];

    timerConfig = {
      OnBootSec = "1min";
      Unit = "audio-bookshelf-compose.service";
    };
  };
}

