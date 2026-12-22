{
    flake.nixosModules.caddy = {
        pkgs,
        config,
        mkDomain,
        mkContainer,
        ...
    }: {
        server.reverseProxies.caddy = {
            subdomain = "";
            localAddress = "192.168.100.2";
            hostAddress = "192.168.100.1";
            proxyPort = 443;
            extraPorts = {http = 80;};
        };

        containers.caddy = mkContainer config.server.reverseProxies.caddy {
            services.caddy = {
                enable = true;
                # map each proxy entry to virutalHosts.hostname.extraConfig = reverse_proxy upstream:port
                virtualHosts =
                    pkgs.lib.mapAttrs' (
                        _: proxy: {
                            name = mkDomain proxy.subdomain;
                            value.extraConfig = ''
                                reverse_proxy ${proxy.localAddress}:${toString proxy.proxyPort}
                            '';
                        }
                    )
                    config.server.reverseProxies;
            };
        };
    };
}
