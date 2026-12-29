{
    flake.nixosModules.linkwarden-old = {
        config,
        mkContainer,
        mkSecret,
        ...
    }: {
        server.reverseProxies.linkwarden = {
            subdomain = "links";
            hostAddressSuffix = "1";
            localAddressSuffix = "15";
            ports.primary = 3000;
            secrets = [
                "linkwarden/nextauth-secret"
                "linkwarden/postgres-password"
            ];
        };

        containers.linkwarden = let
            proxy = config.server.reverseProxies.linkwarden;
        in
            mkContainer proxy {
                services.linkwarden = {
                    enable = true;
                    host = proxy.localAddress;
                    port = proxy.ports.primary;
                    secretFiles = {
                        NEXTAUTH_SECRET = mkSecret "linkwarden/nextauth-secret";
                        POSTGRES_PASSWORD = mkSecret "linkwarden/postgres-password";
                    };
                };
            };
    };
}
