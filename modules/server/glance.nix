{
    flake.nixosModules.glance = {
        pkgs,
        lib,
        config,
        mkContainer,
        mkDomain,
        getFavicon,
        ...
    }: {
        server.reverseProxies.glance = {
            subdomain = "";
            hostAddressSuffix = "1";
            localAddressSuffix = "4";
            ports.primary = 8080;
        };

        containers.glance = let
            proxy = config.server.reverseProxies.glance;
        in
            mkContainer proxy {
                services.glance = {
                    enable = true;
                    settings = {
                        server = {
                            host = proxy.localAddress;
                            port = proxy.ports.primary;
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
                                                timezones = [
                                                    {
                                                        timezone = "Europe/Berlin";
                                                        label = "Germany";
                                                    }
                                                ];
                                            }
                                            {
                                                type = "calendar";
                                            }
                                            {
                                                type = "bookmarks";
                                                groups = [
                                                    {
                                                        title = "Foo";
                                                        color = "10 70 50";
                                                        links = [
                                                            {
                                                                title = "foo1";
                                                                url = "https://youtube.com";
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
                                                    pkgs.lib.mapAttrsToList (name: proxy: {
                                                        title = lib.toSentenceCase name;
                                                        url = mkDomain proxy;
                                                        # get favicon from service web interface
                                                        # unless its specified manually
                                                        icon =
                                                            if proxy.faviconOverrideUrl != null
                                                            then proxy.faviconOverrideUrl
                                                            else getFavicon proxy;
                                                    }) (
                                                        ## but filter out unwanted elements first
                                                        lib.filterAttrs (name: _:
                                                            !(builtins.elem name [
                                                                "caddy"
                                                                "glance"
                                                            ]))
                                                        config.server.reverseProxies
                                                    );
                                            }
                                        ];
                                    }
                                    {
                                        size = "small";
                                        widgets = [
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
                                        ];
                                    }
                                ];
                            }
                        ];
                    };
                };
            };
    };
}
