{
    inputs,
    self,
    ...
}: {
    flake.nixosConfigurations.traveler = inputs.nixpkgs.lib.nixosSystem {
        modules = with self.nixosModules;
            [
                audio # audio settings
                bluetooth # bluetooth settings
                bootloader # bootloader settings
                compatibility # run non-nix apps
                email # email services
                extraPackages # uncategorized packages
                files # file browsers and similar
                # fingerprint # fingerprint scanner
                firewall # uncategorized firewall ports
                fonts # fonts
                gaming # game platforms and games
                graphics # gpu settings
                input # keyboard and mouse input
                kanata # remap keyboard buttons
                kdeconnect # sync phone
                kernel # linux itself
                locale # language, region & unit settings
                localsend # transfer files locally
                login # greeter
                matoo # user settings
                networking # network settings
                niri # window manager
                nix # nix lang settings
                portals # xdg desktop portals
                powersave # battery settings
                printing # printing & scanning
                recording # screen recording
                snapshots # file system backups
                sops # store secrets
                ssh # ssh settings
                virtualization # host virtual machines
                # debug
                appimage # run appimages
                flatpak # run flatpaks
            ]
            ++ [
                self.nixosModules.traveler
                self.diskoConfigurations.traveler
            ];
    };

    flake.nixosModules.traveler = {
        networking.hostName = "traveler";
        system.stateVersion = "25.11";

        # hardware config
        nixpkgs.hostPlatform = "x86_64-linux";
        boot = {
            initrd.availableKernelModules = [
                "nvme"
                "xhci_pci"
                "thunderbolt"
                "usb_storage"
                "sd_mod"
            ];
            initrd.kernelModules = [];
            kernelModules = ["kvm-amd"];
            extraModulePackages = [];
            # debug
            kernelParams = ["amdgpu.dcdebugmask=0x10"];
        };
        hardware.enableRedistributableFirmware = true;
        hardware.cpu.amd.updateMicrocode = true;
    };
}
