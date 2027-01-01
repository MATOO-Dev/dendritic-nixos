{inputs, ...}: {
    flake.nixosModules.sharry = {
        config,
        pkgs,
        ...
    }: {
        homelab.services.sharry = {
            subdomain = "send";
            iconUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/sharry.svg";
            port = 9090;
            publicAccess = true;
        };

        containers.sharry = let
            cfg = config.homelab.services.sharry;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                imports = [inputs.sharry.nixosModules.default];
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.sharry = {
                    enable = true;
                    package = inputs.sharry.packages.${pkgs.stdenv.hostPlatform.system}.default;
                    config = {
                        base-url = "https://${cfg.subdomain}.${config.homelab.domain}";
                        backend.auth.fixed.enabled = true;
                        bind = {
                            address = cfg.localAddress;
                            port = cfg.port;
                        };
                    };
                };
            };
        };
    };
}
