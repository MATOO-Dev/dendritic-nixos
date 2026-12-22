{
    flake.nixosModules.caddy = {config, ...}: {
        containers.caddy = {
            # these are all example values from the nixos wiki
            autoStart = true;
            privateNetwork = true;
            hostAddress = "192.168.100.1";
            localAddress = "192.168.100.2";
            # forwardPorts = [
            #     {
            #         hostPort = 80;
            #         containerPort = 80;
            #         protocol = "tcp";
            #     }
            #     {
            #         hostPort = 443;
            #         containerPort = 443;
            #         protocol = "tcp";
            #     }
            # ];

            config = {
                pkgs,
                lib,
                ...
            }: {
                system.stateVersion = "26.11";
                services.resolved.enable = true;
                networking.useHostResolvConf = lib.mkForce false;
                networking.firewall.allowedTCPPorts = [80 443];

                services.caddy = {
                    enable = true;
                    virtualHosts."git.test".extraConfig = ''reverse_proxy http://192.168.101.2:3000'';
                };
            };
        };
    };
}
