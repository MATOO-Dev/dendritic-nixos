{
    flake.nixosModules.send = {config, ...}: {
        homelab.services.send = {
            subdomain = "send";
            iconUrl = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/send.svg";
            port = 1443;
            authBypass = let
                cfg = config.homelab.services.send;
            in ''
                @sendDownload {
                		method GET
                		path /download/* /api/metadata/*
                	}
                handle @sendDownload {
                	reverse_proxy ${cfg.localAddress}:${toString cfg.port}
                }
            '';
        };

        containers.send = let
            cfg = config.homelab.services.send;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.send = {
                    enable = true;
                    host = cfg.localAddress;
                    port = cfg.port;
                    baseUrl = "https://${cfg.subdomain}.${config.homelab.domain}";
                    environment = {
                        MAX_FILE_SIZE = 1024 * 1024 * 1024 * 5; # 5GB
                        MAX_FILES_PER_ARCHIVE = 64;
                        SHOW_DELETE_CONFIRM = true;
                        DEFAULT_DOWNLOADS = 1;
                        MAX_DOWNLOADS = 10;
                        DOWNLOAD_COUNTS = "1, 2, 3, 4, 5, 10";
                        DEFAULT_EXPIRE_SECONDS = 3600; # 1 hour
                        EXPIRE_TIMES_SECONDS = "3600, 86400, 604800"; # 1 hour/day/week
                    };
                };
            };
        };
    };
}
