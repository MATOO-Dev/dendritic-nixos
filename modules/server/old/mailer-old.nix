{
    flake.nixosModules.mailer-old = {
        config,
        mkContainer,
        mkDomain,
        ...
    }: {
        server.reverseProxies.mailer = {
            subdomain = "smtp";
            hostAddressSuffix = "1";
            localAddressSuffix = "n";
            ports.primary = 587;
        };

        containers.mailer = let
            proxy = config.server.reverseProxies.mailer;
        in
            mkContainer proxy {
                services.msmtp = {
                    enable = true;
                    accounts = {
                        noreply = {
                            auth = true;
                            host = mkDomain proxy;
                            user = "noreply";
                            passwordeval = "secret_path";
                        };
                        help = {
                            auth = true;
                            host = mkDomain proxy;
                            user = "help";
                            passwordeval = "secret_path";
                        };
                    };
                };
            };
    };
}
