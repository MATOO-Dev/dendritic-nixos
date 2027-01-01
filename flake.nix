{
    description = "MATOO's dendritic NixOS config";

    outputs = inputs: inputs.flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree ./modules);

    inputs = {
        # packages
        nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
        nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

        # home manager
        home-manager.url = "github:nix-community/home-manager/release-26.11";
        home-manager.inputs.nixpkgs.follows = "nixpkgs";

        # impermanence
        # preservation.url = "github:nix-community/preservation";
        impermanence.url = "github:nix-community/impermanence";

        # config architecture
        flake-parts.url = "github:hercules-ci/flake-parts";
        import-tree.url = "github:vic/import-tree/latest";

        # hardware
        disko.url = "github:nix-community/disko";
        disko.inputs.nixpkgs.follows = "nixpkgs-unstable";
        # lanzaboote.url = "github:nix-community/lanzaboote"; # secure boot

        # nvim
        nvf.url = "github:notashelf/nvf";
        nvf.inputs.nixpkgs.follows = "nixpkgs-unstable";

        # theming
        stylix.url = "github:nix-community/stylix/release-26.11";
        stylix.inputs.nixpkgs.follows = "nixpkgs";

        # search nixpkgs files
        nix-index-database.url = "github:nix-community/nix-index-database";
        nix-index-database.inputs.nixpkgs.follows = "nixpkgs";

        # run arbitrary binaries
        nix-alien.url = "github:thiagokokada/nix-alien";
        nix-alien.inputs.nixpkgs.follows = "nixpkgs";

        # discord plugins
        nixcord.url = "github:FlameFlag/nixcord";
        nixcord.inputs.nixpkgs.follows = "nixpkgs";

        # module wrappers
        wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";

        # music
        spicetify-nix.url = "github:Gerg-L/spicetify-nix";

        # calibre plugins
        calibre-plugins.url = "github:nydragon/calibre-plugins";

        # plymouth boot splash screens
        plymouth-spin.url = "github:DanielTallon/nix-packages";

        # luciole file manager
        luciole.url = "github:noctalia-dev/luciole/cachix";

        # calibre-web fork
        calibre-web-nextgen.url = "github:new-usemame/Calibre-Web-NextGen";

        # simple file server
        copyparty.url = "github:9001/copyparty";

        # file sharing service
        sharry.url = "github:eikek/sharry";

        # secrets
        sops-nix.url = "github:Mic92/sops-nix";
        sops-nix.inputs.nixpkgs.follows = "nixpkgs";
    };
}
