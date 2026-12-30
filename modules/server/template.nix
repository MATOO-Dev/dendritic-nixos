{
    flake.nixosModules.TEMPLATE = {config, ...}: {
        homelab.service.TEMPLATE = {
            subdomain = "SUBDOMAIN";
            iconUrl = "ICON";
            localSuffix = 69;
            port = 418;
        };

        containers.TEMPLATE = let
            cfg = config.homelab.services.TEMPLATE;
        in {
            localAddress = cfg.localAddress;

            # TODO: bind mounts for secret files

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.TEMPLATE = {
                    enable = true;
                };
            };
        };
    };
}
