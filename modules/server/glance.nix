{
    flake.nixosModules.glance = {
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
            proxies = config.server.reverseProxies;
        in
            mkContainer proxies.glance {
                services.glance = {
                    enable = true;
                    settings = {
                        server = {
                            host = proxies.glance.localAddress;
                            port = proxies.glance.ports.primary;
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
                                                sites = [
                                                    {
                                                        title = "Forgejo";
                                                        url = mkDomain proxies.forgejo;
                                                        icon = getFavicon proxies.forgejo;
                                                    }
                                                    {
                                                        title = "Vaultwarden";
                                                        url = mkDomain proxies.vaultwarden;
                                                        icon = getFavicon proxies.vaultwarden;
                                                    }
                                                    {
                                                        title = "Immich";
                                                        url = "https://photos.test.com";
                                                        icon = getFavicon proxies.immich;
                                                    }
                                                ];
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
