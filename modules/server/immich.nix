{
    flake.nixosModules.immich = {
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.immich = {
            subdomain = "immich";
            localAddress = "192.168.101.2";
            hostAddress = "192.168.101.1";
            proxyPort = 2283;
        };

        containers.immich = mkContainer config.server.reverseProxies.immich {
            services.immich = {
                enable = true;
                # extra config here
            };
        };
    };
}
