{
    flake.nixosModules.servicetemplate = {
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.template = {
            subdomain = "template";
            hostAddress = "10.0.0.1";
            localAddress = "10.0.0.n";
            proxyPort = 404;
        };

        containers.template = mkContainer config.server.reverseProxies.template {
            services.template = {
                enable = true;
                # todo: more config for template service
            };
        };
    };
}
