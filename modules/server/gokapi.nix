{
    flake.nixosModules.gokapi = {config, ...}: {
        homelab.services.gokapi = {
            subdomain = "send";
            iconUrl = "https://cdn.jsdelivr.net/gh/selfhst/icons/png/gokapi.png";
            port = 53842;
            publicAccess = true;
        };

        containers.gokapi = let
            cfg = config.homelab.services.gokapi;
        in {
            localAddress = cfg.localAddress;

            config = {...}: {
                networking.firewall.allowedTCPPorts = [cfg.port];

                services.gokapi = {
                    enable = true;
                    mutableSettings = true;
                    settings = {
                        Authentication = {
                            Method = 0;
                            SaltAdmin = "Es6vIE10lGp9b1DsHXxNHjxzXJrYpu"; # placeholder value
                            SaltFiles = "UpFHwtBQlYd8NxnuBymCEKbimqH4vb"; # placeholder value
                            Username = "admin";
                            HeaderKey = "";
                            OauthProvider = "";
                            OAuthClientId = "";
                            OAuthClientSecret = "";
                            OauthGroupScope = "";
                            OAuthRecheckInterval = 12;
                            OAuthGroups = [];
                            OnlyRegisteredUsers = false;
                        };
                        Port = ":53842";
                        ServerUrl = "http://127.0.0.1:53842/";
                        RedirectUrl = "/admin";
                        PublicName = "Gokapi";
                        DataDir = "/var/lib/gokapi/data";
                        DatabaseUrl = "sqlite:///var/lib/gokapi/data/gokapi.sqlite";
                        ConfigVersion = 22;
                        MaxFileSizeMB = 102400;
                        MaxMemory = 50;
                        ChunkSize = 45;
                        MaxParallelUploads = 3;
                        Encryption = {
                            Level = 0;
                            Cipher = null;
                            Salt = "";
                            Checksum = "";
                            ChecksumSalt = "";
                        };
                        UseSsl = false;
                        PicturesAlwaysLocal = false;
                        SaveIp = false;
                        IncludeFilename = false;
                    };
                };
            };
        };
    };
}
