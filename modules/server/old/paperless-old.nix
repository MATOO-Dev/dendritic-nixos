{
    flake.nixosModules.paperless-old = {
        config,
        mkContainer,
        mkDomainNoHttps,
        ...
    }: {
        server.reverseProxies.paperless = {
            subdomain = "paperless";
            hostAddressSuffix = "1";
            localAddressSuffix = "9";
            ports.primary = 28981;
        };

        containers.paperless = let
            proxy = config.server.reverseProxies.paperless;
        in
            mkContainer proxy {
                services.paperless = {
                    enable = true;
                    domain = mkDomainNoHttps proxy;
                    address = proxy.localAddress;
                    port = proxy.ports.primary;
                    tesseractLanguages = ["deu" "eng"];
                };
            };
    };
}
