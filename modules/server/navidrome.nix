{
    flake.nixosModules.navidrome = {config, ...}: {
        homelab.services.navidrome = {
            subdomain = "music";
            iconUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/navidrome.svg";
            port = 4533;
        };

        containers.navidrome = let
            cfg = config.homelab.services.navidrome;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.navidrome = {
                    enable = true;
                    settings = {
                        Address = cfg.localAddress;
                        Port = cfg.port;
                        MusicFolder = "/mnt/audio/music";
                    };
                };
            };
        };
    };
}
