{
    flake.nixosModules.immich = {config, ...}: {
        homelab.services.immich = {
            subdomain = "photos";
            iconUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/immich.svg";
            port = 2283;
        };

        containers.immich = let
            cfg = config.homelab.services.immich;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.immich = {
                    enable = true;
                    host = cfg.localAddress;
                    port = cfg.port;
                };
            };
        };
    };
}
