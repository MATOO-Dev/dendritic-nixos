{
    flake.nixosModules.immich-old = {
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.immich = {
            subdomain = "photos";
            hostAddressSuffix = "1";
            localAddressSuffix = "7";
            ports.primary = 2283;
        };

        containers.immich = let
            proxy = config.server.reverseProxies.immich;
        in
            mkContainer proxy {
                services.immich = {
                    enable = true;
                    host = proxy.localAddress;
                };
            };
    };
}
