{
    flake.nixosModules.server = {
        config,
        lib,
        ...
    }: {
        # reusable domain definition
        options.server.domain = lib.mkOption {
            type = lib.types.str;
            example = "example.com";
            default = "test";
        };

        # reusable reverse proxy definition
        options.server.reverseProxies = lib.mkOption {
            type = lib.types.attrsOf (lib.types.submodule {
                options = {
                    subdomain = lib.mkOption {type = lib.types.str;};
                    localAddress = lib.mkOption {type = lib.types.str;};
                    hostAddress = lib.mkOption {type = lib.types.str;};
                    ports = lib.mkOption {
                        type = lib.types.submodule {
                            # primary is assumed to be tcp. if udp is ever a primary port, add an identifying fied
                            # in that case, also adjust the mkContainer helper to put primary in the correct set
                            options.primary = lib.mkOption {type = lib.types.port;};
                            options.tcp = lib.mkOption {
                                default = {};
                                type = lib.types.attrsOf lib.types.port;
                            };
                            options.udp = lib.mkOption {
                                default = {};
                                type = lib.types.attrsOf lib.types.port;
                            };
                        };
                    };
                };
            });
        };

        # helper functions
        config._module.args = {
            # TODO: once i have a proper domain rather than local debug, remove http:// so i use https
            # build a full subdomain.domain specification
            mkDomain = subdomain: "http://${subdomain}.${config.server.domain}";

            # turn a proxy definition + service definition into a container definition
            mkContainer = proxy: serviceConfig: {
                autoStart = true;
                privateNetwork = true;
                hostAddress = proxy.hostAddress;
                localAddress = proxy.localAddress;

                config = {lib, ...}: {
                    system.stateVersion = "26.11";
                    services.resolved.enable = true;
                    networking.useHostResolvConf = lib.mkForce false;
                    networking.firewall.allowedTCPPorts = [proxy.ports.primary] ++ builtins.attrValues (proxy.ports.tcp or {});
                    networking.firewall.allowedUDPPorts = builtins.attrValues proxy.ports.udp;

                    imports = [serviceConfig];
                };
            };
        };
    };
}
