{
	flake.homeModules.git = {pkgs, ...}: {
		# home.packages = with pkgs; [libsecret];
		services.gnome-keyring.enable = true;

		programs.git = {
			enable = true;

			settings = {
				user = {
					name = "MATOO-Dev";
					email = "matoo-dev@tuta.com";
				};
				credential.helper = "${pkgs.gitFull}/bin/git-credential-libsecret";
				core.askPass = "${pkgs.seahorse}/libexec/seahorse/ssh-askpass";
				diff.algorithm = "histogram";
				init.defaultBranch = "main";
			};

			lfs.enable = true;

			maintenance = {
				enable = true;
				timers = {
					weekly = "Mon 08:00:00";
				};
			};
		};

		programs.lazygit = {
			enable = true;
			settings = {
				gui = {
					theme.authorColors.MATOO-Dev = "blue";
					spinner = {
						rate = 50;
						frames = [
							"|"
							"/"
							"-"
							"\\"
						];
					};
				};
			};
		};

		# programs.ssh.settings."github.com" = {
		# 	user = "git";
		# 	identityFile = "~/.ssh/id_ed25519";
		# };
	};
}
