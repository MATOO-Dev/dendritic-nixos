{
    inputs,
    self,
    ...
}: {
    # TODO: name
    flake.nixosConfigurations.desktop = inputs.nixpkgs.lib.nixosSystem {
        modules = with self.nixosModules;
            [
                audio # audio settings
                bluetooth # bluetooth settings
                bootloader # bootloader settings
                compatibility # run non-nix apps
                email # email services
                extraPackages # uncategorized packages
                files # file browsers and similar
                firewall # uncategorized firewall ports
                fonts # fonts
                gaming # game platforms and games
                graphics # gpu settings
                input # keyboard and mouse input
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
                printing # printing & scanning
                recording # screen recording
                snapshots # file system backups
                ssh # ssh settings
                virtualization # host virtual machines
                # debug
                appimage # run appimages
                flatpak # run flatpaks
            ]
            ++ [
                # TODO: name
                self.nixosModules.desktop
                self.diskoConfigurations.desktop
            ];
    };

    # TODO: name
    flake.nixosModules.desktop = {
        # TODO: name
        networking.hostName = "desktop";
        system.stateVersion = "25.11";

        # hardware config
        nixpkgs.hostPlatform = "x86_64-linux";
        boot = {
            initrd.availableKernelModules = [
                "nvme"
                "xhci_pci"
                "ahci"
                "usb_storage"
                "usbhid"
                "sd_mod"
            ];
            initrd.kernelModules = [];
            kernelModules = ["kvm-amd"];
            extraModulePackages = [];
        };
        hardware.enableRedistributableFirmware = true;
        hardware.cpu.amd.updateMicrocode = true;
    };
}
