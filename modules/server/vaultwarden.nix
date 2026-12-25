{
    flake.nixosModules.vaultwarden = {
        config,
        mkContainer,
        mkDomainNoHttps,
        ...
    }: {
        server.reverseProxies.vaultwarden = {
            subdomain = "pass";
            hostAddressSuffix = "1";
            localAddressSuffix = "5";
            ports.primary = 8222;
        };

        containers.vaultwarden = let
            proxy = config.server.reverseProxies.vaultwarden;
        in
            mkContainer proxy {
                services.vaultwarden = {
                    enable = true;
                    # vaultwarden already prepends https, set the domain without https
                    domain = mkDomainNoHttps proxy;
                    config = {
                        ROCKET_ADDRESS = "10.0.0.5";
                        ROCKET_PORT = proxy.ports.primary;
                    };
                };
            };
    };
}
