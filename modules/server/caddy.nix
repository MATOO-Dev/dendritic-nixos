{
    flake.nixosModules.caddy = {
        config,
        pkgs,
        lib,
        ...
    }: {
        homelab.services.caddy = {
            subdomain = null;
            iconUrl = null;
            localSuffix = 2;
            port = null;
            publicAccess = true;
        };

        containers.caddy = {
            localAddress = config.homelab.services.caddy.localAddress;

            config = {...}: {
                services.caddy = {
                    enable = true;
                    httpPort = 80;
                    httpsPort = 443;
                    openFirewall = true;
                    # extraConfig = ''
                    #     (anubis) {
                    #     	route {
                    #     		reverse_proxy /.within.website/* anubic:8923
                    #     		forward_auth anubis:8923 {
                    #     			uri /.within.website/x/cmd/anubis/api/check
                    #     			trusted_proxies private_ranges
                    #     			@unauthorized status 401
                    #     			handle_response @unauthorized {
                    #     				redir * /.within/webite/?redir={uri} 307
                    #     			}
                    #     		}
                    #     	}
                    #     }
                    #     (authelia) {
                    #     	forward_auth ${auth.localAddress}:${toString auth.ports.primary} {
                    #     		uri /api/authz/forward-auth
                    #     		copy_headers Remote-User Remote-Groups Remote-Email Remote-Name
                    #     	}
                    #     }
                    #     (tailscale/netbird) {
                    #     }
                    # '';

                    # apply settings for all reverse proxies
                    virtualHosts =
                        pkgs.lib.mapAttrs' (
                            _: service: {
                                name = "https://${service.subdomain}.${config.homelab.domain}";
                                value.extraConfig = let
                                    port = service.port;
                                in ''
                                    tls internal
                                    # if public and not auth (anubis)
                                    # if not public (tailscale/netbird)
                                    # (authelia)
                                    reverse_proxy ${service.localAddress}:${toString port};
                                '';
                            }
                        )
                        # filter out caddy so it doesnt build a reverse proxy to itself
                        (lib.filterAttrs (name: _: name != "caddy") config.homelab.services);
                };
            };
        };
    };
}
