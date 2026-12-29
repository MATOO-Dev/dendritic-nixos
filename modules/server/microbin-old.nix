{
    flake.nixosModules.microbin-old = {
        config,
        mkContainer,
        mkDomain,
        ...
    }: {
        server.reverseProxies.microbin = {
            subdomain = "bin";
            hostAddressSuffix = "1";
            localAddressSuffix = "13";
            ports.primary = 8080;
        };

        containers.microbin = let
            proxy = config.server.reverseProxies.microbin;
        in
            mkContainer proxy {
                services.microbin = {
                    enable = true;
                    settings = {
                        MICROBIN_BIND = proxy.localAddress;
                        MICROBIN_PORT = proxy.ports.primary;
                        MICROBIN_PUBLIC_PATH = mkDomain proxy;
                        MICROBIN_QR = true;
                        MICROBIN_HASH_IDS = true;
                        MICROBIN_DISABLE_TELEMETRY = true;
                    };
                };
            };
    };
}
