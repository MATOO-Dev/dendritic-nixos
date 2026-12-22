{
    flake.nixosModules.forgejo = {config, ...}: {
        containers.forgejo = let
            cfg = config.services.forgejo;
            srv = cfg.settings.server;
        in {
            # these are all example values from the nixos wiki
            autoStart = true;
            privateNetwork = true;
            hostAddress = "192.168.101.1";
            localAddress = "192.168.101.2";

            config = {
                pkgs,
                lib,
                ...
            }: {
                system.stateVersion = "26.11";
                services.resolved.enable = true;
                networking.useHostResolvConf = lib.mkForce false;
                networking.firewall.allowedTCPPorts = [3000];

                services.forgejo = {
                    enable = true;
                    settings.server.ROOT_URL = "http://git.test/";
                };

                # services.forgejo = {
                #     enable = true;
                #     database.type = "postgres";
                #     lfs.enable = true;
                #     settings = {
                #         server = {
                #             DOMAIN = "example.com";
                #             ROOT_URL = "https://${srv.DOMAIN}/";
                #             HTTP_PORT = 3000;
                #             SSH_PORT = lib.lists.head config.services.openssh.ports;
                #         };
                #         service.DISABLE_REGISTRATION = true;
                #         actions = {
                #             ENABLED = true;
                #             DEFAULT_ACTIONS_URL = "github";
                #         };
                #         mailer = {
                #             ENABLED = true;
                #             SMTP_ADDR = "mail.example.com";
                #             FROM = "noreply@${srv.DOMAIN}";
                #             USER = "noreply@${srv.DOMAIN}";
                #         };
                #     };
                #     secrets = {
                #         mailer.PASSWD = config.age.secrets.forgejo-mailer-password.age;
                #         mode = "400";
                #         owner = "forgejo";
                #     };
                # };

                # services.forgejo-runner = {
                #     package = pkgs.forgejo-runner;
                #     instances.default = {
                #         enable = true;
                #         runtimes.host = true;
                #         settings.runner.labels = [
                #             "native:host"
                #         ];
                #         secrets.server.connections."forgejo".token_url = "/var/lib/forgejo/forgejoToken.key";
                #         settings.server.connections.forgejo = {
                #             url = "https://locdalhost:3000";
                #             uuid = "aaaaaaaa-bbbbbbbb-cccccccc-dddddddd";
                #         };
                #     };
                # };

                # # ensure admin account always exists
                # sops.secrets.forgejo-admin-password.owner = "forgejo";
                # systemd.services.forgejo.preStart = let
                #     adminCMD = "${lib.getExe cfg.package} admin user";
                #     pwd = config.sops.secrets.forgejo-admin-password;
                #     user = "joe"; # forgejo doesnt allow accounts named 'admin'
                # in ''
                #     # || true prevents the command from failing if the user already exists
                #     ${adminCMD} create --admin --email "root@localhost" --username ${user} --password "$(tr -d '\n' < ${pwd.path})" || true
                # '';
            };
        };
    };
}
