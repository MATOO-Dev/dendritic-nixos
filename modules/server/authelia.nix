{
    flake.nixosModules.authelia = {
        config,
        mkContainer,
        mkDomain,
        ...
    }: {
        server.reverseProxies.authelia = {
            subdomain = "auth";
            hostAddressSuffix = "1";
            localAddressSuffix = "3";
            ports.primary = 9091;
        };

        sops.secrets = {
            "authelia/jwt-secret" = {};
            "authelia/session-secret" = {};
            "authelia/storage-encryption-key" = {};
        };

        containers.authelia = let
            proxy = config.server.reverseProxies.authelia;
        in
            mkContainer proxy {
                services.authelia.instances.main = {
                    enable = true;

                    secrets = {
                        jwtSecretFile = config.sops.secrets."authelia/jwt-secret".path;
                        storageEncryptionKeyFile = config.sops.secrets."authelia/session-secret".path;
                        sessionSecretFile = config.sops.secrets."authelia/storage-encryption-key".path;
                    };

                    settings = {
                        theme = "dark";
                        default_2fa_method = "totp";
                        log.level = "warn";
                        server.address = "tcp://${proxy.localAddress}:${proxy.ports.primary}";

                        session.cookies = [
                            {
                                domain = config.server.domain;
                                authelia_url = mkDomain proxy;
                                default_redirection_url = config.server.domain;
                            }
                        ];

                        # examples
                        # access_control = {
                        #     default_policy = "deny";
                        #     rules = [
                        #         {
                        #             domain = [mkDomain proxy];
                        #             policy = "bypass";
                        #         }
                        #         {
                        #             domain = ["git.local" "photos.local"];
                        #             policy = "one_factor";
                        #         }
                        #     ];
                        # };
                    };
                };
            };
    };
}
