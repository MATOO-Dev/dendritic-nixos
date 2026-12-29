{
    flake.nixosModules.send-old = {
        config,
        mkContainer,
        mkDomain,
        ...
    }: {
        server.reverseProxies.send = {
            subdomain = "send";
            hostAddressSuffix = "1";
            localAddressSuffix = "11";
            ports.primary = 1443;
            ports.tcp.redis = 6379;
        };

        containers.send = let
            proxy = config.server.reverseProxies.send;
        in
            mkContainer proxy {
                services.send = {
                    enable = true;
                    host = proxy.localAddress;
                    port = proxy.ports.primary;
                    baseUrl = mkDomain proxy;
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
                    redis = {
                        createLocally = true;
                        host = "localhost";
                        port = proxy.ports.tcp.redis;
                    };
                };
            };
    };
}
