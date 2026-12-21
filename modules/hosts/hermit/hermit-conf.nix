{
	inputs,
	self,
	...
}: {
	# TODO: name
	flake.nixosConfigurations.hermit =
		inputs.nixpkgs.lib.nixosSystem {
			modules = with self.modules.server;
				[
					template
				]
				++ [
					# TODO: name
					self.nixosModules.hermit
					self.diskoConfigurations.hermit
				];
		};

	# TODO: name
	flake.nixosModules.hermit = {
		# TODO: name
		networking.hostName = "hermit";
		system.stateVersion = "26.11";

		# hardware config
		# this is just a regular vm hardware config for now
		nixpkgs.hostPlatform = "x86_64-linux";
		boot = {
			initrd.availableKernelModules = [
				"ahci"
				"xhci_pci"
				"virtio_pci"
				"sr_mod"
				"virtio_blk"
			];
			initrd.kernelModules = [];
			kernelModules = ["kvm-amd"];
			extraModulePackages = [];
		};

		# vm guest config
		services = {
			qemuGuest.enable = true;
			spice-vdagentd.enable = true;
			xserver.enable = true;
			xserver.videoDrivers = ["virtio"];
		};
	};
}
