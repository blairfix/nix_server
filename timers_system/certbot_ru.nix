{ pkgs, ... }:

{
    systemd.services.ru-certbot = {
	description = "Check and renew the site TLS certificate";

	path = with pkgs; [
	    coreutils
		openssl
		certbot
		hugo
		rclone
		linode-cli
		python3
	];

	serviceConfig = {
	    Type = "oneshot";
	    User = "root";
	    WorkingDirectory = "/home/blair/cloud_work/research_updates";
	    Environment = "HOME=/home/blair";
	    ExecStart = "/home/blair/cloud_work/research_updates/scripts/certbot/check-and-renew.sh";
	};
    };

    systemd.timers.ru-certbot = {
	wantedBy = [ "timers.target" ];
	timerConfig = {
	    OnCalendar = "*-*-* 01:00:00";
	    Persistent = true;
	    Unit = "ru-certbot.service";
	};
    };
}

