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

		xdg.userDirs.enable = true; # show correct icons for default xdg directories

		gtk.iconTheme = {
			name = "Adwaita";
			package = pkgs.adwaita-icon-theme;
		};

		gtk.gtk3.extraConfig = {
			"gtk-dialogs-use-header" = true;
		};

		home.packages = with pkgs; [
			# adwaita-icon-theme
			morewaita-icon-theme
		];

		# xdg.configFile.kdeglobals = {
		#     enable = true;
		#     # fix for dolphin theming, see https://github.com/nix-community/stylix/issues/2183
		#     text = ''
		#         [UiSettings]
		#         ColorScheme=*
		#     '';
		# };
	};
}
