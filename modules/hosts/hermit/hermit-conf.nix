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
                ##################
                # authelia
                caddy
                forgejo
                immich
                vaultwarden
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

        # this entire block is debugging
        # not needed anymore since i included a separate wheel user
        users.users.root.initialPassword = "12345";
        # allows connections between container and host system or something? look into that
        networking.nat = {
            enable = true;
            internalInterfaces = ["ve-+"];
            externalInterface = "enx3";
            enableIPv6 = true;
        };
        # so my custom shell stuff works
        environment.systemPackages = with pkgs; [
            kitty
        ];
        # makes firefox trust caddy certificates for my fake local foo.test domains
        security.pki.certificateFiles = [../../server/caddy-local-debug.crt];
        programs.firefox = {
            enable = true;
            policies.Certificates.ImportEnterpriseRoots = true;
        };
        # debugging block ends here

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
