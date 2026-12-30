{
    flake.nixosModules.authelia = {
        config,
        pkgs,
        ...
    }: {
        homelab.services.authelia = {
            subdomain = "auth";
            iconUrl = null;
            port = 9091;
            # publicAccess = false;
        };

        sops.secrets."authelia/jwt-secret" = {};
        sops.secrets."authelia/session-secret" = {};
        sops.secrets."authelia/storage-encryption-key" = {};

        containers.authelia = let
            cfg = config.homelab.services.authelia;
        in {
            localAddress = cfg.localAddress;

            bindMounts = {
                "/run/secrets/authelia/jwt-secret" = {};
                "/run/secrets/authelia/session-secret" = {};
                "/run/secrets/authelia/storage-encryption-key" = {};
            };

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.authelia.instances.main = {
                    enable = true;

                    secrets = {
                        jwtSecretFile = "/run/secrets/authelia/jwt-secret";
                        sessionSecretFile = "/run/secrets/authelia/session-secret";
                        storageEncryptionKeyFile = "/run/secrets/authelia/storage-encryption-key";
                    };

                    settings = {
                        theme = "dark";
                        default_2fa_method = "totp";
                        log.level = "warn";
                        server.address = "tcp://${cfg.localAddress}:${toString cfg.port}";

                        storage.local.path = "/var/lib/authelia-main/db.sqlite3";
                        notifier.filesystem.filename = "/var/lib/authelia-main/notifications.txt";

                        authentication_backend.file.path = (pkgs.formats.yaml {}).generate "authelia-users.yml" {
                            users.admin = {
                                displayname = "Admin";
                                password = "$argon2id$v=19$m=65536,t=3,p=4$Hy70S7R9ZT2OusoqaNC/5A$VS11HCOZZoxIOOui/NOez/v/bD22MwZoC3ieUdqN9dU";
                                email = "foo@bar.com";
                                groups = ["admins"];
                            };
                        };

                        session.cookies = [
                            {
                                domain = config.homelab.domain;
                                authelia_url = "https://${cfg.subdomain}.${config.homelab.domain}";
                                default_redirection_url = "https://${config.homelab.domain}";
                            }
                        ];

                        access_control = {
                            default_policy = "deny";
                            rules = [
                                {
                                    # allow access to authelia itself
                                    domain = "https://${cfg.subdomain}.${config.homelab.domain}";
                                    policy = "bypass";
                                }
                                {
                                    # everything else is 2fa
                                    domain_regex = "^([^.]+\.)*${config.homelab.domain}$";
                                    # policy = "two_factor";
                                    policy = "one_factor"; # debug
                                    # policy = "bypass"; # debug
                                }
                            ];
                        };
                    };
                };
            };
        };
    };
}
