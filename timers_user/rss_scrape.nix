{ pkgs, ... }:

let
  scraperPython = pkgs.python3.withPackages (pythonPackages: [
    pythonPackages.requests
    pythonPackages.feedparser
    pythonPackages.beautifulsoup4
    pythonPackages.trafilatura
  ]);
in
{
  systemd.services.rss-feed-scrape = {
    description = "Scrape RSS feeds";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];

    serviceConfig = {
      Type = "oneshot";
      User = "blair";
      WorkingDirectory = "/home/blair/Projects/rss_feed";
      ExecStart = "${scraperPython}/bin/python /home/blair/Projects/rss_feed/01_scrape.py";
    };
  };

  systemd.timers.rss-feed-scrape = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "*-*-* 13:00:00";
      Unit = "rss-feed-scrape.service";
    };
  };
}

