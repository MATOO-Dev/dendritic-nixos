{
    inputs,
    self,
    ...
}: {
    # TODO: name
    flake.nixosConfigurations.hermit = inputs.nixpkgs.lib.nixosSystem {
        modules = with self.nixosModules;
            [
                admin
                bootloader
                extraPackages
                fonts
                graphics
                input
                kernel
                locale
                login
                networking
                nix
                niri
                ##################
                server
                caddy
                githost
                # immich
                # forgejo
            ]
            ++ [
                # TODO: name
                self.nixosModules.hermit
                self.diskoConfigurations.hermit
            ];
    };

    flake.nixosModules.hermit = {pkgs, ...}: {
        networking.hostName = "hermit";
        system.stateVersion = "26.11";

        # for debug
        users.users.root.initialPassword = "12345";
        networking.nat = {
            enable = true;
            internalInterfaces = ["ve-+"];
            externalInterface = "enx3";
            enableIPv6 = true;
        };
        environment.systemPackages = with pkgs; [
            firefox
            kitty
        ];
        networking.hosts = {
            "192.168.100.2" = ["git.local"];
        };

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
            # xserver.videoDrivers = ["virtio"];
        };
    };
}
