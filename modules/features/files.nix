{inputs, ...}: {
	flake.nixosModules.files = {pkgs, ...}: {
		# userspace virtual file system for trash and remote directories
		services.gvfs.enable = true;
		# dbus service to query and manipulate sttorage
		services.udisks2.enable = true;

		# enable luciole file picker
		xdg.portal = {
			enable = true;
			extraPortals = [
				inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
			];
			config.common = {
				"org.freedesktop.impl.portal.FileChooser" = ["luciole"];
				niri."org.freedesktop.impl.portal.FileChooser" = ["luciole"];
			};
		};
	};

	flake.homeModules.files = {pkgs, ...}: {
		# mount daemon
		services.udiskie = {
			enable = true;
			settings = {
				program_options.file_manager = inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default;
			};
		};

		imports = [inputs.luciole.homeModules.default];

		home.packages = with pkgs; [
			ffmpegthumbnailer # create file explorer thumbnails
			kdePackages.dolphin # kde file browser
			kdePackages.filelight # disk usage analyzer
			nautilus # gnome file browser
			ripgrep # grep through files
			tree # print file tree
			wget2 # cli file downloader
			yazi # cli file browser
		];

		# noctalia file browser
		programs.luciole = {
			enable = true;
			settings = {
				browser = {
					view_mode = "grid";
					show_hidden = false;
				};
			};
		};
	};
}
