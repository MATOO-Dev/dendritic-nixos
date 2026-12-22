{
    inputs,
    self,
    ...
}: {
    flake.nixosModules.admin = {pkgs, ...}: {
        users.users.matoo = {
            isNormalUser = true;
            description = "Admin";
            shell = pkgs.fish;
            extraGroups = [
                "networkmanager"
                "wheel"
            ];
            # only used once right after installing
            # dont forget to set password after installing
            initialPassword = "12345";
        };
        programs.zsh.enable = true;
        programs.fish.enable = true;
    };

    flake.homeConfigurations.admin = inputs.home-manager.lib.homeManagerConfiguration {
        # TODO: figure out how to set this automatically
        # may also be useful for secondary pkgs-unstable
        pkgs = import inputs.nixpkgs {system = "x86_64-linux";};
        modules = with self.homeModules; [
            coding # programs and settings for software development
            defaultApps # mime type associations
            files # external usb devices
            git # version control system
            input # input devices
            kitty # terminal
            launcher # app launcher
            admin # user settings
            nix # nix settings
            noctalia # desktop shell
            notifications # notification settings
            nvim # text editor, new config
            shells # terminal shells
            starship # terminal prompt
            theming # apply themes system-wide
        ];
    };

    flake.homeModules.admin = {pkgs, ...}: {
        programs.home-manager.enable = true;

        home = {
            username = "matoo";
            homeDirectory = "/home/matoo";
            packages = with pkgs; [
                kitty
                git
            ];
            stateVersion = "26.11";
        };

        # mute home manager news
        news.display = "silent";
    };
}
