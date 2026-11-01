{ pkgs, ... }:

{
    virtualisation.docker.enable = true;

    systemd.services.schoolzone-compose = {
	description = "Start Schoolzone caddy";
	after = [ "docker.service" ];
	requires = [ "docker.service" ];

	path = [ pkgs.docker pkgs.docker-compose ];

	serviceConfig = {
	    Type = "oneshot";
	    User = "blair";
	    WorkingDirectory = "/home/blair/Projects/schoolzone";
	};

	script = ''
	    docker compose up -d
	    '';
    };

    systemd.timers.schoolzone-compose = {
	description = "Start Schoolzone caddy after boot";
	wantedBy = [ "timers.target" ];
	timerConfig = {
	    OnBootSec = "120s";
	    Unit = "schoolzone-compose.service";
	};
    };
}

