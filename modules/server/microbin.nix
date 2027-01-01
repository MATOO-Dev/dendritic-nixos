{
    flake.nixosModules.microbin = {config, ...}: {
        homelab.services.microbin = {
            subdomain = "bin";
            iconUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/microbin.svg";
            port = 8080;
        };

        containers.microbin = let
            cfg = config.homelab.services.microbin;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.microbin = {
                    enable = true;
                    settings = {
                        MICROBIN_BIND = cfg.localAddress;
                        MICROBIN_PORT = cfg.port;
                        MICROBIN_PUBLIC_PATH = "https://${cfg.subdomain}.${config.homelab.domain}";
                        MICROBIN_QR = true;
                        MICROBIN_HASH_IDS = true;
                        MICROBIN_DISABLE_TELEMETRY = true;
                    };
                };
            };
        };
    };
}
