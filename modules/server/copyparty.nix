{inputs, ...}: {
    flake.nixosModules.copyparty = {config, ...}: {
        homelab.services.copyparty = {
            subdomain = "cloud";
            iconUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/copyparty.svg";
            port = 3210;
        };

        containers.copyparty = let
            cfg = config.homelab.services.copyparty;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                imports = [inputs.copyparty.nixosModules.default];
                services.copyparty = {
                    enable = true;
                    settings = {
                        i = cfg.localAddress;
                        p = [cfg.port];
                    };
                    accounts = {
                        # matoo.passwordFile = file;
                    };
                };
            };
        };
    };
}
