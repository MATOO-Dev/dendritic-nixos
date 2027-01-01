{
    flake.nixosModules.vaultwarden = {config, ...}: {
        homelab.services.vaultwarden = {
            subdomain = "pass";
            iconUrl = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/vaultwarden-light.svg";
            port = 8222;
        };

        containers.vaultwarden = let
            cfg = config.homelab.services.vaultwarden;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.vaultwarden = {
                    enable = true;
                    domain = "${cfg.subdomain}.${config.homelab.domain}";
                    config = {
                        ROCKET_ADDRESS = cfg.localAddress;
                        ROCKET_PORT = cfg.port;
                    };
                };
            };
        };
    };
}
