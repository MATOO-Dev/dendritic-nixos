{
	flake.nixosModules.firewall = {
		# only for additional firewall rules that dont fit anywhere else
		networking.firewall = {
			enable = true;
			allowedTCPPorts = [
			];
			allowedUDPPorts = [
				24727 # ausweisapp
			];
			# allowedTCPPortRanges = [
			# 	{
			# 		from = 0000; # some future app
			# 		to = 0000; # some future app
			# 	}
			# ];
			# allowedUDPPortRanges = [
			# 	{
			# 		from = 0000; # some future app
			# 		to = 0000; # some future app
			# 	}
			# ];
		};
	};
}
