{
    flake.nixosModules.anubis = {config, ...}: {
        homelab.services.anubis = {
            subdomain = null;
            iconUrl = null;
            port = 8923;
        };

        containers.anubis = let
            cfg = config.homelab.services.anubis;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.anubis.instances.main = {
                    enable = true;
                    settings = {
                        BIND_NETWORK = "tcp";
                        BIND = "${cfg.localAddress}:${toString cfg.port}";
                        TARGET = " "; # subrequests only
                        SERVE_ROBOTS_TXT = true;
                        USE_REMOTE_ADDRESS = false;
                        COOKIE_SECURE = true;
                        COOKIE_DOMAIN = config.homelab.domain;
                        REDIRECT_DOMAINS = config.homelab.domain;
                    };
                    policy = {
                        extraBots = [
                            # {
                            #     name = "my-bot";
                            #     user_agent_regex = "MyBot/.*";
                            #     action = "ALLOW";
                            # }
                        ];
                    };
                };
            };
        };
    };
}
