{
    flake.nixosModules.stirling = {
        config,
        pkgs,
        ...
    }: {
        homelab.services.stirling = {
            subdomain = "pdf";
            iconUrl = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/stirling-pdf.svg";
            port = 8080;
        };

        containers.stirling = let
            cfg = config.homelab.services.stirling;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.stirling-pdf = {
                    enable = true;
                    package = pkgs.stirling-pdf-free;
                    environment = {
                        SERVER_HOST = cfg.localAddress;
                        SERVER_PORT = cfg.port;
                        SYSTEM_SHOWUPDATE = false;
                        SYSTEM_SHOWUPDATEONLYADMIN = false;
                        SECURITY_ENABLELOGIN = true;
                        UI_LANGUAGES = ''["en_US" "de_DE"]'';
                    };
                };
            };
        };
    };
}
