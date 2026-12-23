{
    flake.nixosModules.SERVICETEMPLATE = {
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.TEMPLATE = {
            subdomain = "TEMPLATE";
            hostAddress = "10.0.0.1";
            localAddress = "10.0.0.n";
            ports.primary = 404;
            ports.tcp.foo = 404;
            ports.udp.bar = 404;
        };

        containers.TEMPLATE = mkContainer config.server.reverseProxies.TEMPLATE {
            services.TEMPLATE = {
                enable = true;
                # todo: more config for template service
            };
        };
    };
}
