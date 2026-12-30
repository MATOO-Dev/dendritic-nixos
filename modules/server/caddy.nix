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
            port = null;
            publicAccess = true;
        };

        containers.caddy = let
            anubis = config.homelab.services.anubis;
        in {
            localAddress = config.homelab.services.caddy.localAddress;

            config = {...}: {
                services.caddy = {
                    enable = true;
                    httpPort = 80;
                    httpsPort = 443;
                    openFirewall = true;
                    extraConfig = ''
                        (anubis) {
                        	route {
                        		reverse_proxy /.within.website/* ${anubis.localAddress}:${toString anubis.port} {
                        			 header_up X-Real-IP {remote_host}
                        		}
                        		forward_auth ${anubis.localAddress}:${toString anubis.port} {
                        			uri /.within.website/x/cmd/anubis/api/check
                        			header_up X-Real-IP {remote_host}
                        			trusted_proxies private_ranges
                        			@unauthorized status 401
                        			handle_response @unauthorized {
                        				redir * /.within.website/?redir={uri} 307
                        			}
                        		}
                        	}
                        }
                    '';

                    # route anubis failures to tarpit
                    # @denied status 403
                    # handle_response @denied {
                    # 	rewrite * /
                    # 	reverse_proxy ${tarpit.localAddress}:${toString tarpit.port} {
                    # 		header_up X-Prefix /archive-index
                    # 		flush_interval = -1
                    # 	}
                    # }

                    # endless loop for tarpit
                    # 	handle_path = /archive-index/* {
                    # 	reverse_proxy ${tarpit.localAddress}:${toString tarpit.port} {
                    #                		header_up X-Prefix /archive-index
                    #                		flush_interval = -1
                    # 	}
                    # }

                    # extraConfig = ''
                    #     (authelia) {
                    #     	forward_auth ${auth.localAddress}:${toString auth.ports.primary} {
                    #     		uri /api/authz/forward-auth
                    #     		copy_headers Remote-User Remote-Groups Remote-Email Remote-Name
                    #     	}
                    #     }
                    #     (meshnet) {
                    #     }
                    # '';

                    # debug
                    # apply settings for all reverse proxies
                    # virtualHosts."test.com".extraConfig = ''
                    #     tls internall
                    #     import anubis
                    #     respond "passed anubis check"
                    # '';

                    virtualHosts =
                        pkgs.lib.mapAttrs' (
                            _: service: {
                                name = "https://${service.subdomain}.${config.homelab.domain}";
                                value.extraConfig = let
                                    port = service.port;
                                in ''
                                    tls internal
                                    ${lib.optionalString service.publicAccess "import anubis"} 
                                    # ${lib.optionalString service.publicAccess == false "import meshnet"} 
                                    # (authelia)
                                    reverse_proxy ${service.localAddress}:${toString port};
                                '';
                            }
                        )
                        # filter out services caddy should not build reverse proxies to
                        (builtins.removeAttrs config.homelab.services ["caddy" "anubis"]);
                };
            };
        };
    };
}
