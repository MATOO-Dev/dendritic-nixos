{
    flake.nixosModules.calibre = {
        config,
        mkContainer,
        mkDomain,
        ...
    }: {
        server.reverseProxies.calibre = {
            subdomain = "books";
            hostAddressSuffix = "1";
            localAddressSuffix = "8";
            ports.primary = 8083;
            faviconOverrideUrl = "https://calibre-ebook.com/favicon.ico";
        };

        containers.calibre = let
            proxy = config.server.reverseProxies.calibre;
        in
            mkContainer proxy {
                services.calibre-server = {
                    enable = true;
                    host = "0.0.0.0";
                    # doesnt need to be opened in firewall
                    port = 8080;
                };

                services.calibre-web = {
                    enable = true;
                    listen = {
                        ip = proxy.localAddress;
                        port = proxy.ports.primary;
                    };
                    options = {
                        enableBookUploading = true;
                        enableKepubify = true;
                        # this points to the calibre server directory, not an actual library
                        # calibreLibrary = builtins.head config.services.calibre-server.libraries;
                    };
                };
            };
    };
}
