{
    flake.nixosModules.stirling-old = {
        pkgs,
        config,
        mkContainer,
        ...
    }: {
        server.reverseProxies.stirling = {
            subdomain = "pdf";
            hostAddressSuffix = "1";
            localAddressSuffix = "12";
            ports.primary = 8080;
        };

        containers.stirling = let
            proxy = config.server.reverseProxies.stirling;
        in
            mkContainer proxy {
                services.stirling-pdf = {
                    enable = true;
                    package = pkgs.stirling-pdf-free;
                    environment = {
                        SERVER_HOST = proxy.localAddress;
                        SERVER_PORT = 8080;
                        SYSTEM_SHOWUPDATE = false;
                        SYSTEM_SHOWUPDATEONLYADMIN = false;
                        SECURITY_ENABLELOGIN = true;
                        UI_LANGUAGES = ''["en_US" "de_DE"]'';
                    };
                };
            };
    };
}
