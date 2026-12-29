{
    flake.nixosModules.navidrome-old = {
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.navidrome = {
            subdomain = "music";
            hostAddressSuffix = "1";
            localAddressSuffix = "10";
            ports.primary = 4533;
            faviconOverrideUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/navidrome.svg";
        };

        containers.navidrome = let
            proxy = config.server.reverseProxies.navidrome;
        in
            mkContainer proxy {
                services.navidrome = {
                    enable = true;
                    settings = {
                        Address = proxy.localAddress;
                        Port = proxy.ports.primary;
                        MusicFolder = "/mnt/audio/music";
                    };
                };
            };
    };
}
