{
    # flake.nixosModules.forgejo = {
    #     config,
    #     mkDomain,
    #     ...
    # }: {
    #     server.reverseProxies.git = {
    #         subdomain = "git";
    #         upstream = "192.168.101.2";
    #         downstream = "192.168.101.1";
    #         proxyPort = 3000;
    #         extraPorts = {
    #             ssh = 2222;
    #         };
    #     };
    #
    #     containers.forgejo = let
    #         proxy = config.server.reverseProxies.git;
    #     in {
    #         autoStart = true;
    #         privateNetwork = true;
    #         hostAddress = proxy.downstream;
    #         localAddress = proxy.upstream;
    #
    #         config = {
    #             pkgs,
    #             lib,
    #             ...
    #         }: {
    #             system.stateVersion = "26.11";
    #             services.resolved.enable = true;
    #             networking.useHostResolvConf = lib.mkForce false;
    #             networking.firewall.allowedTCPPorts = [proxy.port];
    #
    #             services.forgejo = {
    #                 enable = true;
    #                 database.type = "postgres";
    #                 lfs.enable = true;
    #                 settings = {
    #                     server = {
    #                         DOMAIN = config.server.domain;
    #                         ROOT_URL = mkDomain proxy.subdomain;
    #                         HTTP_PORT = proxy.port;
    #                         SSH_PORT = proxy.extraPorts.ssh;
    #                     };
    #                 };
    #             };
    #
    #             # services.forgejo = {
    #             #     enable = true;
    #             #     settings.server.ROOT_URL = proxy.hostname;
    #             # };
    #
    #             # services.forgejo = {
    #             #     enable = true;
    #             #     database.type = "postgres";
    #             #     lfs.enable = true;
    #             #     settings = {
    #             #         server = {
    #             #             DOMAIN = config.server.domain;
    #             #             ROOT_URL = mkDomain proxy.subdomain;
    #             #             HTTP_PORT = proxy.port;
    #             #             SSH_PORT = proxy.extraPorts.ssh;
    #             #         };
    #             #         service.DISABLE_REGISTRATION = true;
    #             #         actions = {
    #             #             ENABLED = true;
    #             #             DEFAULT_ACTIONS_URL = "github";
    #             #         };
    #             #         mailer = {
    #             #             ENABLED = true;
    #             #             SMTP_ADDR = "mail.example.com";
    #             #             FROM = "noreply@${proxy.hostname}";
    #             #             USER = "noreply@${proxy.hostname}";
    #             #         };
    #             #     };
    #             #     secrets = {
    #             #         mailer.PASSWD = "12345"; # TODO: secrets integration
    #             #         mode = "400";
    #             #         owner = "forgejo";
    #             #     };
    #             # };
    #
    #             # services.forgejo-runner = {
    #             #     package = pkgs.forgejo-runner;
    #             #     instances.default = {
    #             #         enable = true;
    #             #         runtimes.host = true;
    #             #         settings.runner.labels = [
    #             #             "native:host"
    #             #         ];
    #             #         secrets.server.connections."forgejo".token_url = "/var/lib/forgejo/forgejoToken.key";
    #             #         settings.server.connections.forgejo = {
    #             #             url = "${proxy.hostname}:${proxy.port}";
    #             #             uuid = "aaaaaaaa-bbbbbbbb-cccccccc-dddddddd";
    #             #         };
    #             #     };
    #             # };
    #
    #             # # ensure admin account always exists
    #             # sops.secrets.forgejo-admin-password.owner = "forgejo";
    #             # systemd.services.forgejo.preStart = let
    #             #     adminCMD = "${lib.getExe config.package} admin user";
    #             #     pwd = config.sops.secrets.forgejo-admin-password;
    #             #     user = "matoo"; # forgejo doesnt allow accounts named 'admin'
    #             # in ''
    #             #     # || true prevents the command from failing if the user already exists
    #             #     ${adminCMD} create --admin --email "root@localhost" --username ${user} --password "$(tr -d '\n' < ${pwd.path})" || true
    #             # '';
    #         };
    #     };
    # };
}
