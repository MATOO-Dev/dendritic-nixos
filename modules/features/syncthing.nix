{
	flake.homeModules.syncthing = {
		services.syncthing = {
			enable = true;
			# TODO: tray is currently broken, re-enable after flake update
			# tray.enable = true;
			# settings = {
			# 	devices = {};
			# 	folders = {};
			# };
		};
	};
}
