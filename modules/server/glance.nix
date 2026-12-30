{
    flake.nixosModules.glance = {
        config,
        lib,
        pkgs,
        ...
    }: {
        homelab.services.glance = {
            subdomain = "";
            iconUrl = null;
            port = 8080;
            publicAccess = true;
        };

        containers.glance = let
            cfg = config.homelab.services.glance;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.glance = {
                    enable = true;
                    settings = {
                        server = {
                            host = cfg.localAddress;
                            port = cfg.port;
                        };
                        pages = [
                            {
                                name = "Home";
                                slug = "home";
                                hide-desktop-navigation = true;
                                columns = [
                                    {
                                        size = "small";
                                        widgets = [
                                            {
                                                type = "clock";
                                                hour-format = "24h";
                                            }
                                            # {
                                            #     type = "server-stats";
                                            #     servers = {
                                            #         type = "local";
                                            #         # name = config.server.domain;
                                            #         name = "Hermit";
                                            #     };
                                            # }
                                            # {
                                            #     type = "dns-stats";
                                            #     service = "adguard or similar";
                                            #     url = "adguard url";
                                            #     username = "adguard user";
                                            #     password = "adguard pass";
                                            # }
                                            {
                                                type = "bookmarks";
                                                groups = [
                                                    {
                                                        title = "Nix";
                                                        color = "205 59 66";
                                                        links = [
                                                            {
                                                                title = "Packages";
                                                                url = "https://search.nixos.org/packages";
                                                            }
                                                            {
                                                                title = "Options";
                                                                url = "https://search.nixos.org/options";
                                                            }
                                                            {
                                                                title = "MyNixOS";
                                                                url = "https://mynixos.com/";
                                                            }
                                                            {
                                                                title = "Wiki";
                                                                url = "https://wiki.nixos.org/wiki/NixOS_Wiki";
                                                            }
                                                            {
                                                                title = "Issues";
                                                                url = "https://github.com/NixOS/nixpkgs/issues";
                                                            }
                                                            {
                                                                title = "PR Tracker";
                                                                url = "https://nixpk.gs/pr-tracker.html";
                                                            }
                                                            {
                                                                title = "Noogle";
                                                                url = "https://noogle.dev/";
                                                            }
                                                        ];
                                                    }
                                                ];
                                            }
                                        ];
                                    }
                                    {
                                        size = "full";
                                        widgets = [
                                            {
                                                type = "search";
                                                search-engine = "duckduckgo";
                                            }
                                            {
                                                type = "monitor";
                                                cache = "1m";
                                                title = "Services";
                                                ## automatically map all proxy definitions to a list of sets
                                                sites =
                                                    pkgs.lib.mapAttrsToList (name: service: {
                                                        title = lib.toSentenceCase name;
                                                        url = "$https://${service.subdomain}.${config.homelab.domain}";
                                                        icon =
                                                            if service.iconUrl == null
                                                            then ""
                                                            else service.iconUrl;
                                                    }) (
                                                        ## but filter out unwanted elements first
                                                        lib.filterAttrs (name: _:
                                                            !(builtins.elem name [
                                                                "authelia"
                                                                "anubis"
                                                                "caddy"
                                                                "glance"
                                                            ]))
                                                        config.homelab.services
                                                    );
                                            }
                                        ];
                                    }
                                ];
                            }
                        ];
                    };
                };
            };
        };
    };
}
