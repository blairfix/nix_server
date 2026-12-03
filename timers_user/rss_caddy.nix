{ pkgs, ... }:

{
  systemd.services.rss-feed = {
    description = "Start the RSS feed site";

    after = [ "docker.service" "network-online.target" ];
    wants = [ "network-online.target" ];
    requires = [ "docker.service" ];

    serviceConfig = {
      Type = "oneshot";
      User = "blair";
      WorkingDirectory = "/home/blair/cloud_work/rss_feed";
      ExecStart = "${pkgs.docker}/bin/docker compose up -d";
    };
  };

  systemd.timers.rss-feed = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "1min";
      Unit = "rss-feed.service";
    };
  };
}

