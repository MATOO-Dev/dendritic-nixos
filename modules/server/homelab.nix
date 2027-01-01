{
    flake.nixosModules.homelab = {
        config,
        options,
        lib,
        ...
    }: {
        # apply default settings to all service containers
        options.containers = lib.mkOption {
            type = lib.types.attrsOf (lib.types.submodule ({...}: {
                # config of the containers option
                config = {
                    # container settings
                    autoStart = lib.mkDefault true;
                    privateNetwork = lib.mkDefault true;
                    hostAddress = lib.mkDefault config.homelab.hostAddress;
                    # nixos config of the container instance
                    config = {
                        # regular nixos config options
                        system.stateVersion = lib.mkDefault config.homelab.stateVersion;
                        services.resolved.enable = lib.mkDefault true;
                        networking.useHostResolvConf = lib.mkOverride 999 false; # mkDefault is 1000
                    };
                };
            }));
        };

        # custom data for container & service configuration
        options.homelab = lib.mkOption {
            type = lib.types.submodule {
                options = {
                    subnetMask = lib.mkOption {
                        type = lib.types.str;
                        description = "subnet mask for container host & local addresses";
                        readOnly = true;
                        default = "10.0.0";
                    };

                    hostSuffix = lib.mkOption {
                        type = lib.types.int;
                        description = "host address suffix after subnet mask";
                        readOnly = true;
                    };

                    hostAddress = lib.mkOption {
                        type = lib.types.str;
                        description = "host address for all containers";
                        readOnly = true;
                        default = "${config.homelab.subnetMask}.${toString config.homelab.hostSuffix}";
                    };

                    domain = lib.mkOption {
                        type = lib.types.str;
                        description = "domain to be used for all configurations";
                        readOnly = true;
                        default = "matoo.dev";
                    };

                    stateVersion = lib.mkOption {
                        type = lib.types.str;
                        description = "stateVersion for all installed containers";
                        readOnly = true;
                        default = "26.11";
                    };

                    services = lib.mkOption {
                        type = lib.types.attrsOf (lib.types.submodule (submoduleArgs @ {...}: {
                            options = {
                                subdomain = lib.mkOption {
                                    type = lib.types.nullOr lib.types.str;
                                    description = "subdomain for exposing this service";
                                    readOnly = true;
                                };

                                iconUrl = lib.mkOption {
                                    type = lib.types.nullOr lib.types.str;
                                    description = "url for service icon";
                                    readOnly = true;
                                };

                                localSuffix = lib.mkOption {
                                    type = lib.types.int;
                                    description = "local address suffix after subnet mask";
                                    readOnly = true;
                                };

                                localAddress = lib.mkOption {
                                    type = lib.types.str;
                                    description = "local address of the container";
                                    readOnly = true;
                                    default = "${config.homelab.subnetMask}.${toString submoduleArgs.config.localSuffix}";
                                };

                                port = lib.mkOption {
                                    type = lib.types.nullOr lib.types.port;
                                    description = "main port used for outside communication";
                                    readOnly = true;
                                };

                                publicAccess = lib.mkOption {
                                    type = lib.types.bool;
                                    description = "whether to make this service accessible without mesh network";
                                    default = false;
                                };

                                authBypass = lib.mkOption {
                                    type = lib.types.nullOr lib.types.str;
                                    description = "optional caddy bypass snippet to be applied before authelia";
                                    default = null;
                                };
                            };
                        }));
                    };
                };
            };
        };
    };
}
