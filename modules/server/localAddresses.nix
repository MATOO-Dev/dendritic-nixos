{
    flake.nixosModules.localAddresses = {
        homelab = {
            hostSuffix = 1;
            services = {
                # internal-only
                caddy.localSuffix = 2;
                anubis.localSuffix = 3;
                authelia.localSuffix = 4;
                lldap.localSuffix = 5;
                # meshnet.localSuffix = 6;
                # tarpit.localSuffix = 7;

                # meshnet-only, starts at 10
                vaultwarden.localSuffix = 10;
                copyparty.localSuffix = 11;
                navidrome.localSuffix = 12;
                immich.localSuffix = 13;
                paperless.localSuffix = 14;
                stirling.localSuffix = 15;

                # accounts & links, starts at 30
                glance.localSuffix = 30;
                forgejo.localSuffix = 31;
                calibre.localSuffix = 32;
                sharry.localSuffix = 33;
                microbin.localSuffix = 34;
                linkwarden.localSuffix = 35;
                # tangled.localSuffix = 36;

                # mailer ???
            };
        };
    };
}
