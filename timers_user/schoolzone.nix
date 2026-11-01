{ pkgs, ... }:

let
pythonEnv = pkgs.python3.withPackages (ps: [
	ps.selenium
	ps.beautifulsoup4
	ps.requests
]);
in
{
    systemd.services.schoolzone = {
	description = "Fetch SchoolZone notifications and send email";

	# Make the Python environment, Firefox, and geckodriver available to
	# runall.sh and any commands it invokes.
	path = [
	    pythonEnv
		pkgs.firefox
		pkgs.geckodriver
		pkgs.bash
		pkgs.coreutils
	];

	serviceConfig = {
	    Type = "oneshot";
	    User = "blair";
	    Group = "users";
	    WorkingDirectory = "/home/blair/Projects/schoolzone";
	    Environment = [
		"HOME=/home/blair"
		    "MOZ_HEADLESS=1"
	    ];
	    ExecStart = "/home/blair/Projects/schoolzone/runall.sh";
	};
    };

    systemd.timers.schoolzone = {
	description = "Run the SchoolZone notification job daily";
	wantedBy = [ "timers.target" ];

	timerConfig = {
	    OnCalendar = "Sun *-*-* 06:00:00";
	    Persistent = true;
	    Unit = "schoolzone.service";
	};
    };
}


