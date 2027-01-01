{
    flake.nixosModules.paperless = {config, ...}: {
        homelab.services.paperless = {
            subdomain = "paperless";
            iconUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/paperless-ngx.svg";
            port = 28981;
        };

        containers.paperless = let
            cfg = config.homelab.services.paperless;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.paperless = {
                    enable = true;
                    domain = "${cfg.subdomain}.${config.homelab.domain}";
                    address = cfg.localAddress;
                    port = cfg.port;
                    tesseractLanguages = ["eng" "deu"];
                };
            };
        };
    };
}
