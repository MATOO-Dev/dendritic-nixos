{
    flake.nixosModules.TEMPLATE = {config, ...}: {
        homelab.service.TEMPLATE = {
            subdomain = "SUBDOMAIN";
            iconUrl = "ICON";
            localAddressSuffix = 69;
            port = 418; # I'm a teapot
        };

        containers.TEMPLATE = let
            cfg = config.homelab.service.TEMPLATE;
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
