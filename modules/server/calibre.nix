{inputs, ...}: {
    flake.nixosModules.calibre = {config, ...}: {
        homelab.services.calibre = {
            subdomain = "books";
            iconUrl = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/calibre.svg";
            port = 8083;
        };

        containers.calibre = let
            cfg = config.homelab.services.calibre;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                systemd.tmpfiles.rules = [
                    "d /srv/books/library 0750 calibre-web calibre-web -"
                    "d /srv/books/ingest 0750 calibre-web calibre-web -"
                ];

                imports = [inputs.calibre-web-nextgen.nixosModules.default];
                services.calibre-web-nextgen = {
                    enable = true;
                    listenAddress = cfg.localAddress;
                    port = cfg.port;
                    libraryDir = "/srv/books/library";
                    ingestDir = "/srv/books/ingest";
                };
            };
        };
    };
}
