{
    flake.nixosModules.caddy-old = {
        pkgs,
        lib,
        config,
        mkDomain,
        mkContainer,
        ...
    }: let
        auth = config.server.reverseProxies.authelia;
    in {
        # i think this might build reverse proxy from caddy to itself. might break things
        # if it ever breaks, define this one container manually instead
        server.reverseProxies.caddy = {
            subdomain = "caddy";
            hostAddressSuffix = "1";
            localAddressSuffix = "2";
            ports.primary = 443;
            ports.tcp.http = 80;
        };

        containers.caddy = let
            proxy = config.server.reverseProxies.caddy;
        in
            mkContainer proxy {
                services.caddy = {
                    enable = true;
                    extraConfig = ''
                        (anubis) {
                        	route { 
                        		reverse_proxy /.within.website/* anubic:8923
                        		forward_auth anubis:8923 {
                        			uri /.within.website/x/cmd/anubis/api/check
                        			trusted_proxies private_ranges
                        			@unauthorized status 401
                        			handle_response @unauthorized {
                        				redir * /.within/webite/?redir={uri} 307
                        			}
                        		}
                        	}
                        }
                    '';
                    # map each proxy entry to virutalHosts.hostname.extraConfig = reverse_proxy upstream:port
                    virtualHosts =
                        pkgs.lib.mapAttrs' (
                            _: container-proxy: {
                                name = mkDomain container-proxy;
                                # TODO: check forward-auth shoud really be http instead of https
                                value.extraConfig = ''
                                    tls internal
                                    ${lib.optionalString (container-proxy.subdomain != "auth") ''
                                        		forward_auth ${auth.localAddress}:${toString auth.ports.primary} {
                                        			uri /api/authz/forward-auth
                                        			copy_headers Remote-User Remote-Groups Remote-Email Remote-Name
                                        		}
                                    ''}
                                    reverse_proxy ${container-proxy.localAddress}:${toString container-proxy.ports.primary}
                                '';
                            }
                        )
                        config.server.reverseProxies;
                };
            };
    };
}
