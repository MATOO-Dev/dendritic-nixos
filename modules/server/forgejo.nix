{
    flake.nixosModules.forgejo = {
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.forgejo = {
            subdomain = "git";
            hostAddress = "10.0.0.1";
            localAddress = "10.0.0.5";
            ports.primary = 3000;
        };

        containers.forgejo = mkContainer config.server.reverseProxies.forgejo {
            services.forgejo = {
                enable = true;
            };
        };
    };
}
