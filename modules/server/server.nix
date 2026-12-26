{
    flake.nixosModules.server = {
        config,
        lib,
        ...
    }: {
        # reusable domain definition
        options.server.domain = lib.mkOption {
            type = lib.types.str;
            description = "root domain for dns";
            example = "example.com";
            default = "test.com";
        };

        options.server.containerSubnet = lib.mkOption {
            type = lib.types.str;
            description = "subnet address for service containers";
            example = "10.0.0";
            default = "10.0.0";
        };

        # reusable reverse proxy definition
        options.server.reverseProxies = lib.mkOption {
            type = lib.types.attrsOf (lib.types.submodule (submoduleArgs @ {...}: {
                options = {
                    subdomain = lib.mkOption {
                        type = lib.types.str;
                        description = "subdomain for this service, will be prepended to domain";
                    };
                    faviconOverrideUrl = lib.mkOption {
                        type = lib.types.nullOr lib.types.str;
                        description = "ovverride url to favicon";
                        default = null;
                    };

                    localAddressSuffix = lib.mkOption {
                        type = lib.types.str;
                        description = "suffix for container local address, will be appended to subnet prefix";
                    };
                    localAddress = lib.mkOption {
                        type = lib.types.str;
                        description = "container local address generated from subnet + suffix";
                        readOnly = true;
                    };

                    hostAddressSuffix = lib.mkOption {
                        type = lib.types.str;
                        description = "suffix for container host address, will be appended to subnet prefix";
                    };
                    hostAddress = lib.mkOption {
                        type = lib.types.str;
                        description = "container host address generated from subnet + suffix";
                        readOnly = true;
                    };

                    ports = lib.mkOption {
                        type = lib.types.submodule {
                            # primary is assumed to be tcp. if udp is ever a primary port, add an identifying fied
                            # in that case, also adjust the mkContainer helper to put primary in the correct set
                            options.primary = lib.mkOption {
                                type = lib.types.port;
                                description = "primary tcp port to unblock, used for reverse proxy";
                            };
                            options.tcp = lib.mkOption {
                                type = lib.types.attrsOf lib.types.port;
                                description = "optional additional tcp ports to unblock";
                                default = {};
                            };
                            options.udp = lib.mkOption {
                                type = lib.types.attrsOf lib.types.port;
                                description = "optional additional udp ports to unblock";
                                default = {};
                            };
                        };
                    };
                };

                config = {
                    localAddress = "${config.server.containerSubnet}.${submoduleArgs.config.localAddressSuffix}";
                    hostAddress = "${config.server.containerSubnet}.${submoduleArgs.config.hostAddressSuffix}";
                };
            }));
        };

        # helper functions
        config._module.args = rec {
            # build a full subdomain.domain specification
            # if subdomain is an empty string, the period between subdomain and domain will be omitted
            mkDomainNoHttps = proxy: "${lib.optionalString (proxy.subdomain != "") "${proxy.subdomain}."}${config.server.domain}";
            mkDomain = proxy: "https://${mkDomainNoHttps proxy}";
            getFavicon = proxy: "${mkDomain proxy}/favicon.ico";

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
