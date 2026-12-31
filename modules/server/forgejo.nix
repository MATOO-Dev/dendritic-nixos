{
    flake.nixosModules.forgejo = {config, ...}: {
        homelab.services.forgejo = {
            subdomain = "git";
            iconUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/forgejo.svg";
            port = 3000;
            publicAccess = true;
        };

        containers.forgejo = let
            cfg = config.homelab.services.forgejo;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.forgejo = {
                    enable = true;
                };
            };
        };
    };
}
