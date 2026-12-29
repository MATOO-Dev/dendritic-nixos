{inputs, ...}: {
    flake.nixosModules.calibre-old = {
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
            faviconOverrideUrl = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/calibre.svg";
        };

        containers.calibre = let
            proxy = config.server.reverseProxies.calibre;
        in
            mkContainer proxy {
                services.calibre-server = {
                    enable = false;
                    host = "0.0.0.0";
                    # doesnt need to be opened in firewall
                    port = 8080;
                    # todo: figure out how to create new lib
                    libraries = [
                        # TODO: this is not the default directory, its created using systemd tmpfiles
                        # need to figure out alternative way to create library before service start
                        "/srv/books/library"
                    ];
                };

                services.calibre-web = {
                    enable = false;
                    listen = {
                        ip = proxy.localAddress;
                        port = proxy.ports.primary;
                    };
                    options = {
                        enableBookUploading = true;
                        enableKepubify = true;
                        # this points to the calibre server directory, not an actual library
                        calibreLibrary = builtins.head config.services.calibre-server.libraries;
                    };
                };

                systemd.tmpfiles.rules = [
                    "d /srv/books/library 0750 calibre-web calibre-web -"
                    "d /srv/books/ingest 0750 calibre-web calibre-web -"
                ];

                imports = [inputs.calibre-web-nextgen.nixosModules.default];
                services.calibre-web-nextgen = {
                    enable = true;
                    listenAddress = proxy.localAddress;
                    port = proxy.ports.primary;
                    libraryDir = "/srv/books/library";
                    ingestDir = "/srv/books/ingest";
                };
            };
    };
}
