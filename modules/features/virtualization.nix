{
    flake.nixosModules.virtualization = {pkgs, ...}: {
        programs.virt-manager.enable = true;

        virtualisation.libvirtd.enable = true;
        virtualisation.libvirtd.qemu.package = pkgs.qemu;
        virtualisation.libvirtd.qemu.vhostUserPackages = with pkgs; [virtiofsd];

        environment.systemPackages = with pkgs; [
            dnsmasq
        ];

        # TODO: apply to all users
        users.users.matoo.extraGroups = [
            "libvirtd"
        ];
    };
}
