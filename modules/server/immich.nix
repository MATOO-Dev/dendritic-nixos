{
    flake.nixosModules.immich = {
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.immich = {
            subdomain = "photos";
            hostAddress = "10.0.0.1";
            localAddress = "10.0.0.6";
            ports.primary = 2283;
        };

        containers.immich = mkContainer config.server.reverseProxies.immich {
            services.immich = {
                enable = true;
                host = config.server.reverseProxies.immich.localAddress;
                # extra config here
            };
        };
    };
}
