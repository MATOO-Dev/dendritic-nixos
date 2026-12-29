{
    flake.nixosModules.TEMPLATE-old = {
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.TEMPLATE = {
            subdomain = "TEMPLATE";
            hostAddressSuffix = "1";
            localAddressSuffix = "n";
            ports.primary = 404;
            ports.tcp.foo = 404;
            ports.udp.bar = 404;
        };

        containers.TEMPLATE = let
            proxy = config.server.reverseProxies.TEMPLATE;
        in
            mkContainer proxy {
                services.TEMPLATE = {
                    enable = true;
                    # todo: more config for template service
                };
            };
    };
}
