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
            default = "local";
        };

        # reusable reverse proxy definition
        options.server.reverseProxies = lib.mkOption {
            type = lib.types.attrsOf (lib.types.submodule {
                options = {
                    subdomain = lib.mkOption {type = lib.types.str;};
                    localAddress = lib.mkOption {type = lib.types.str;};
                    hostAddress = lib.mkOption {type = lib.types.str;};
                    proxyPort = lib.mkOption {type = lib.types.port;};
                    extraPorts = lib.mkOption {
                        default = {};
                        type = lib.types.attrsOf lib.types.port;
                    };
                };
            });
        };

        # helper functions
        config._module.args = {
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
                    networking.firewall.allowedTCPPorts = [proxy.proxyPort] ++ builtins.attrValues (proxy.extraPorts or {});

                    imports = [serviceConfig];
                };
            };
        };
    };
}
