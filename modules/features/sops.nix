{inputs, ...}: {
    flake.nixosModules.sops = {pkgs, ...}: {
        environment.systemPackages = with pkgs; [
            age
            ssh-to-age
            sops
        ];

        imports = [inputs.sops-nix.nixosModules.sops];

        sops.defaultSopsFile = ../../secrets/secrets.yaml;
        sops.defaultSopsFormat = "yaml";
        sops.age.keyFile = "/home/matoo/.config/sops/age/keys.txt";
    };
}
