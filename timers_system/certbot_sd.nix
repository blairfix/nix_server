{ pkgs, ... }:

{
    systemd.services.sd-certbot = {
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
	    WorkingDirectory = "/home/blair/cloud_work/science_desk";
	    Environment = "HOME=/home/blair";
	    ExecStart = "/home/blair/cloud_work/science_desk/scripts/certbot/check-and-renew.sh";
	};
    };

    systemd.timers.sd-certbot = {
	wantedBy = [ "timers.target" ];
	timerConfig = {
	    OnCalendar = "*-*-* 03:00:00";
	    Persistent = true;
	    Unit = "sd-certbot.service";
	};
    };
}

