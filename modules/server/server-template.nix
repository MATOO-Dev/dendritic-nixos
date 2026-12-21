{
	flake.nixosModules.template = {
		containers.template = {
			# these are all example values from the nixos wiki
			autoStart = true;
			privateNetwork = true;
			hostAddress = "192.168.100.10";
			localAddress = "192.168.100.11";
			hostAddress6 = "fc00::1";
			localAddress6 = "fc00::2";

			config = {
				pkgs,
				lib,
				...
			}: {
				system.stateVersion = "26.11";
				services.resolved.enable = true;
				networking.useHostResolvConf = lib.mkForce false;
				networking.firewall.allowedTCPPorts = [3000]; # TODO: change port to match service

				services.forgejo = {
					enable = true;
				};
			};
		};
	};
}
