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
                # fonts
                graphics
                input
                kernel
                locale
                login
                networking
                nix
                niri
                sops
                ##################
                homelab
                localAddresses
                ##################
                anubis
                authelia
                caddy
                ##################
                # server-old
                ##################
                # authelia-old
                # caddy-old
                # calibre-old
                # copyparty-old
                # forgejo-old
                # glance-old
                # immich-old
                # linkwarden-old
                # # mailer-old
                # microbin-old
                # navidrome-old
                # paperless-old
                # send-old
                # stirling-old
                # vaultwarden-old
            ]
            ++ [
                # TODO: name
                self.nixosModules.hermit
                self.diskoConfigurations.hermit
            ];
    };

    flake.nixosModules.hermit = {
        pkgs,
        config,
        ...
    }: {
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
        # set up fake dns that points to localhost
        services.dnsmasq = {
            enable = true;
            settings = {
                listen-address = "127.0.0.1";
                bind-interfaces = true;
                # point it to caddy
                address = ["/${config.homelab.domain}/10.0.0.2"];
                # also allow regular, non container-bound traffic
                server = ["1.1.1.1" "8.8.8.8"];
            };
        };
        # configure networking to use fake dns
        networking = {
            nameservers = ["127.0.0.1"];
            networkmanager = {
                dns = "default";
                insertNameservers = ["127.0.0.1"];
            };
            firewall = {
                allowedTCPPorts = [53];
                allowedUDPPorts = [53];
            };
        };
        # networking.hosts."10.0.0.2" = [
        #     "auth.test"
        #     "git.test"
        #     "pass.test"
        #     "photos.test"
        # ];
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
