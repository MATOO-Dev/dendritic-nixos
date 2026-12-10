{
	flake.nixosModules.kdeconnect = {
		programs.kdeconnect = {
			enable = true;
			openFirewall = true;
		};
	};
}
