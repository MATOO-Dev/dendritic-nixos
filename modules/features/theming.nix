{inputs, ...}: {
	flake.homeModules.theming = {pkgs, ...}: {
		imports = [inputs.stylix.homeModules.stylix];

		stylix = {
			enable = true;
			polarity = "dark";
			autoEnable = false;
			# base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-frappe.yaml";
			base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-macchiato.yaml";
			targets = {
				gnome.enable = true;
				gtk.enable = true;
				qt.enable = true;
				vesktop.enable = true;
				vicinae.enable = true;
			};
		};
	};
}
