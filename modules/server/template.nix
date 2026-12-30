{
    flake.nixosModules.TEMPLATE = {config, ...}: {
        homelab.services.TEMPLATE = {
            subdomain = "SUBDOMAIN";
            iconUrl = "ICON";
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
