{
    flake.nixosModules.linkwarden = {config, ...}: {
        homelab.services.linkwarden = {
            subdomain = "links";
            iconUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/linkwarden.svg";
            port = 3000;
        };

        sops.secrets."linkwarden/nextauth-secret" = {};
        sops.secrets."linkwarden/postgres-password" = {};

        containers.linkwarden = let
            cfg = config.homelab.services.linkwarden;
        in {
            localAddress = cfg.localAddress;

            bindMounts = {
                "/run/secrets/linkwarden/nextauth-secret" = {};
                "/run/secrets/linkwarden/postgres-password" = {};
            };

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.linkwarden = {
                    enable = true;
                    host = cfg.localAddress;
                    port = cfg.port;
                    secretFiles = {
                        NEXTAUTH_SECRET = "/run/secrets/linkwarden/nextauth-secret";
                        POSTGRES_PASSWORD = "/run/secrets/linkwarden/postgres-password";
                    };
                };
            };
        };
    };
}
