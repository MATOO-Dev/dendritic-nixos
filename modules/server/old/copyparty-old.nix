{inputs, ...}: {
    flake.nixosModules.copyparty-old = {
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.copyparty = {
            subdomain = "cloud";
            hostAddressSuffix = "1";
            localAddressSuffix = "14";
            ports.primary = 3210;
            ports.tcp.additional = 2311;
        };

        containers.copyparty = let
            proxy = config.server.reverseProxies.copyparty;
        in
            mkContainer proxy {
                imports = [inputs.copyparty.nixosModules.default];
                services.copyparty = {
                    enable = true;
                    settings = {
                        i = proxy.localAddress;
                        p = [proxy.ports.primary proxy.ports.tcp.additional];
                    };
                    accounts = {
                        # matoo.passwordFile = file;
                    };
                };
            };
    };
}
