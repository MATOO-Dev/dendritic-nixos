{
    flake.nixosModules.vaultwarden = {
        config,
        mkContainer,
        mkDomain,
        ...
    }: {
        server.reverseProxies.vaultwarden = {
            subdomain = "pass";
            hostAddress = "10.0.0.1";
            localAddress = "10.0.0.4";
            ports.primary = 8222;
        };

        containers.vaultwarden = let
            proxy = config.server.reverseProxies.vaultwarden;
        in
            mkContainer proxy {
                services.vaultwarden = {
                    enable = true;
                    domain = mkDomain proxy.subdomain;
                    config = {
                        ROCKET_ADDRESS = proxy.localAddress;
                        ROCKET_PORT = proxy.ports.primary;
                    };
                };
            };
    };
}
