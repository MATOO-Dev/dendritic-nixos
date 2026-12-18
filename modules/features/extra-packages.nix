{
	flake.nixosModules.extraPackages = {pkgs, ...}: {
		# these are only here so i have them on a fresh install
		# even before setting up my home-manager environment
		environment.systemPackages = with pkgs; [
			git # version control
			home-manager # manage home environment
			vim # text editor
		];
	};

	flake.homeModules.extraPackages = {pkgs, ...}: {
		home.packages = with pkgs; [
			anki # flashcards
			audacity # audio editor
			unstable.ausweisapp # id verification
			bitwarden-desktop # password manager
			bitwarden-cli # password manager
			blender # 3d modeling
			# chromium # backup browser, main is firefox
			drawio # diagram maker
			ente-auth # 2FA code generator
			ente-desktop # photo backups
			eog # gnome image viewer
			evince # gnome pdf viewer
			ffmpeg # media transcoder
			foliate # ebook reader # TODO: consider readest or koreader
			gimp # image editor
			gnome-disk-utility # disk management tool
			gnome-obfuscate # information censor
			gnucash # personal finace manager
			# gnuplot # graph plotting
			handbrake # ffmpeg frontend
			identity # media comparer
			kdePackages.ark # kde zip tool
			kdePackages.kolourpaint # paint scribbles
			kdePackages.kruler # measuring tool
			kdePackages.partitionmanager # disk management tool
			# masterpdfeditor # pdf editor
			mission-center # task manager
			numbat # scientific calculation lang
			unstable.obsidian # note taking tool
			# onlyoffice-desktopeditors # office suite
			openfortivpn # vpn client
			pandoc # document converter
			pdfarranger # reorder and merge pdfs
			pdfpc # pdf presentation presenter
			pixieditor # image editor
			proton-authenticator # 2FA code generator
			proton-pass # password-manager
			scrcpy # mirror android to pc
			tuxedo # cli todo list manager
			typst # typst compiler
			unzip # unzipping from cli
			xournalpp # pdf annotation tool
			# unstable.windscribe # vpn client, not packaged yet
		];
	};
}
