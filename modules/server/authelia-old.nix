{
    flake.nixosModules.authelia-old = {
        pkgs,
        config,
        mkContainer,
        mkDomain,
        mkSecret,
        ...
    }: {
        server.reverseProxies.authelia = {
            subdomain = "auth";
            hostAddressSuffix = "1";
            localAddressSuffix = "3";
            ports.primary = 9091;
            secrets = [
                "authelia/jwt-secret"
                "authelia/session-secret"
                "authelia/storage-encryption-key"
            ];
        };

        containers.authelia = let
            proxy = config.server.reverseProxies.authelia;
        in
            mkContainer proxy {
                services.authelia.instances.main = {
                    enable = true;

                    secrets = {
                        jwtSecretFile = mkSecret "authelia/jwt-secret";
                        sessionSecretFile = mkSecret "authelia/session-secret";
                        storageEncryptionKeyFile = mkSecret "authelia/storage-encryption-key";
                    };

                    settings = {
                        theme = "dark";
                        default_2fa_method = "totp";
                        log.level = "warn";
                        server.address = "tcp://${proxy.localAddress}:${toString proxy.ports.primary}";

                        storage.local.path = "/var/lib/authelia-main/db.sqlite3";
                        notifier.filesystem.filename = "/var/lib/authelia-main/notifications.txt";

                        authentication_backend.file.path = (pkgs.formats.yaml {}).generate "authelia-users.yml" {
                            users.admin = {
                                displayname = "Admin";
                                password = "$argon2id$v=19$m=65536,t=3,p=4$wM5uDfyUABkbqqKZLcXbRA$e3OoVGddSjcMtqISfdBiTQ4LfI18UfkppSkfmivO0kY";
                                email = "foo@bar.com";
                                groups = ["admins"];
                            };
                        };

                        session.cookies = [
                            {
                                domain = config.server.domain;
                                authelia_url = mkDomain proxy;
                                default_redirection_url = "https://${config.server.domain}";
                            }
                        ];

                        access_control = {
                            default_policy = "deny";
                            rules = [
                                {
                                    # allow access to authelia itself
                                    domain = mkDomain proxy;
                                    policy = "bypass";
                                }
                                # {
                                #     # allow access to shared files, but not to share itself
                                #     domain_regex = "https://send.${config.server.domain}/download/.+";
                                #     policy = "bypass";
                                # }
                                {
                                    # everything else is 2fa
                                    domain_regex = "^([^.]+\.)*${config.server.domain}$";
                                    # policy = "two_factor";
                                    policy = "bypass";
                                }
                            ];
                        };
                    };
                };
            };
    };
}
