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
			config = {
				common."org.freedesktop.impl.portal.FileChooser" = ["luciole"];
				niri."org.freedesktop.impl.portal.FileChooser" = ["luciole"];
			};
		};

		# prevent building luciole from source
		nix.settings = {
			extra-substituters = ["https://noctalia.cachix.org"];
			# for the key, see https://docs.noctalia.dev/luciole/installation/?section=binary-cache
			extra-trusted-public-keys = ["noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
		};
	};

	flake.homeModules.files = {pkgs, ...}: {
		xdg.userDirs.enable = true; # show correct icons for default xdg directories

		# additional icons
		gtk.iconTheme = {
			name = "MoreWaita";
			package = pkgs.morewaita-icon-theme;
		};

		gtk.gtk3.extraConfig = {
			"gtk-dialogs-use-header" = true;
		};

		# mount daemon
		services.udiskie = {
			enable = true;
			settings = {
				program_options.file_manager = inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default;
			};
		};

		home.packages = with pkgs; [
			# ffmpegthumbnailer # create file explorer thumbnails
			# kdePackages.dolphin # kde file browser
			# kdePackages.filelight # disk usage analyzer
			# nautilus # gnome file browser
			ripgrep # grep through files
			tree # print file tree
			wget2 # cli file downloader
			# yazi # cli file browser
		];

		imports = [inputs.luciole.homeModules.default];

		# noctalia file browser
		programs.luciole = {
			enable = true;
			settings = {
				browser = {
					# general
					drop_action = "move"; # drag and drop with no modifier key
					single_click_location_edit = true;
					# appearance
					background_opacity = .5;
					always_show_tab_bar = false;
					always_show_status_bar = true;
					show_search_field = false; # TODO: re-evaluate
					show_new_folder_button = true; # TODO: re-evalute
					# views
					view_mode = "grid"; # as a default
					remember_folder_views = true; # view/sort settings per folder
					directories_first = true; # TODO: re-evaluate
					grid_icon_size = 192; # big chonccy icons for nice previews
					show_size_caption = true;
					show_preview = false;
					sort_by = "modified";
					sort_descending = true;
					# list columns
					expandable_folders = true; # TODO: re-evaluate
					# thumbnails
					thumbnail_policy = "all"; # show for mounted drives
					# file picker
					chooser_view_mode = "grid";
					chooser_grid_icon_size = 192;
					chooser_sort_by = "modified";
					chooser_sort_descending = true;
					chooser_directories_first = true; # TODO: re-evaluate
				};
			};
		};
	};
}
