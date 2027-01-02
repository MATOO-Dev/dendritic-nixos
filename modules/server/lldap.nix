{
    flake.nixosModules.lldap = {config, ...}: {
        homelab.services.lldap = {
            subdomain = "users";
            iconUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/lldap-light.svg";
            port = 17170;
        };

        sops.secrets."lldap/jwt-secret" = {
            uid = config.containers.lldap.config.users.users."lldap".uid;
            gid = config.containers.lldap.config.users.groups."lldap".gid;
        };
        sops.secrets."lldap/user-pass" = {
            uid = config.containers.lldap.config.users.users."lldap".uid;
            gid = config.containers.lldap.config.users.groups."lldap".gid;
        };

        containers.lldap = let
            cfg = config.homelab.services.lldap;
            backend_port = 3890;
        in {
            localAddress = cfg.localAddress;

            bindMounts = {
                "/run/secrets/lldap/jwt-secret" = {};
                "/run/secrets/lldap/user-pass" = {};
            };

            config = {...}: {
                networking.firewall.allowedTCPPorts = [
                    cfg.port
                    # authelia requirement, consider moving to direct bridge
                    backend_port
                ];

                users.users.lldap = {
                    isNormalUser = true;
                    group = "lldap";
                };
                users.groups.lldap = {};

                services.lldap = {
                    enable = true;
                    settings = {
                        http_host = cfg.localAddress;
                        http_port = cfg.port;
                        httl_url = "https://${cfg.subdomain}.${config.homelab.domain}";
                        force_ldap_user_pass_reset = "always";
                        jwt_secret_file = "/run/secrets/lldap/jwt-secret";
                        ldap_base_dn = "dc=example,dc=com";
                        ldap_host = cfg.localAddress;
                        ldap_port = backend_port;
                        ldap_user_dn = "admin";
                        ldap_user_email = "admin@example.com";
                        ldap_user_pass_file = "/run/secrets/lldap/user-pass";
                    };
                };
            };
        };
    };
}
