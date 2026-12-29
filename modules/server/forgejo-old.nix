{
    flake.nixosModules.forgejo-old = {
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.forgejo = {
            subdomain = "git";
            hostAddressSuffix = "1";
            localAddressSuffix = "6";
            ports.primary = 3000;
        };

        containers.forgejo = let
            proxy = config.server.reverseProxies.forgejo;
        in
            mkContainer proxy {
                services.forgejo = {
                    enable = true;
                };
            };
    };
}
