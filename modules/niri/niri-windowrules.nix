{
	flake.modules.niri.windowrules = {
		settings.layer-rules = [
			# block notifications from screenshare
			{
				matches = [{namespace = "^notifications$";}];
				block-out-from = "screen-capture";
			}
			{
				matches = [{namespace = "^launcher$";} {namespace = "^notifications$";}];
				background-effect = {blur = true;};
			}
		];

		settings.window-rules = [
			# general rules for all windows
			{
				# rounded corners
				geometry-corner-radius = 10; # previously 10
				# disable / cut off client side shadows etc
				clip-to-geometry = true;
				draw-border-with-background = false;
			}

			# float these windows in the center
			{
				matches = [
					# goodot games launched from editor
					{
						# app-id = "Godot";
						title = ".*(DEBUG)";
					}
					# gpu screen recorder ui
					{app-id = "gsr-ui";}
					# learnopengl projects
					{title = "LearnOpenGL";}
					# uni computer graphics projects
					{title = ".* -  (.* fps)";}
					# progress bars
					{title = "Copying.*Dolphin";}
					{title = "Moving.*Dolphin";}
					{title = "Loading.*Ark";}
					# 2FA codes popup
					{app-id = "proton-authenticator";}
					# firefox picture in picture
					{
						app-id = "firefox";
						title = "Picture-in-Picture";
					}
					# uni exercise outputs
					{app-id = ".*-Exercise-.*";}
					{app-id = "berg.exe";}
					# password manager popup
					{
						app-id = "firefox";
						title = "Extension: (Bitwarden Password Manager) - Bitwarden — Mozilla Firefox";
					}
				];
				open-floating = true;
				open-fullscreen = false;
			}

			# gsr-ui refuses to float by itself, see corresponding script in binds.kdl
			{
				matches = [{app-id = "gsr-ui";}];
				open-floating = true;
				geometry-corner-radius = 0;
				focus-ring = {off = _: {};};
				default-floating-position = _: {
					props = {
						x = 0;
						y = -35;
						relative-to = "top-left";
					};
				};
			}

			# change default column width for these windows to 1
			{
				matches = [
					# main steam window
					{
						app-id = "steam";
						title = "Steam";
					}
					# main godot editor window
					{
						app-id = "Godot";
						title = ".*GodotEngine";
					}
					# videos
					{app-id = "vlc";}
					{app-id = "mpv";}
					# discord
					# {app-id = "discord";}
				];
				default-column-width = {proportion = 1.0;};
				default-window-height = {proportion = 1.0;};
			}

			# float, disable rounding and focus ring border for these windows
			{
				matches = [
					# kruler
					{app-id = "org.kde.kruler";}
				];
				open-floating = true;
				geometry-corner-radius = 0;
				focus-ring = {off = _: {};};
			}

			# fullscreen these windows
			{
				matches = [{app-id = "Minecraft";}];
				open-fullscreen = true;
			}

			# tile these float-by-default windows
			{
				matches = [
					# steam friends list
					{
						app-id = "steam";
						title = "Friends List";
					}
					# steam startup popup
					{
						app-id = "steam";
						title = "Sign in to Steam";
					}
					# steam shutdown popup
					{
						app-id = "steam";
						title = "Shutdown";
					}
					# discord updating popup
					{
						app-id = "steam";
						title = "Discord Updater";
					}
				];
				open-floating = false;
				default-window-height = {proportion = 1.0;};
			}

			# place these popups in the top right corner
			{
				matches = [
					# gpu screen recorder popup
					{title = "gsr notify";}
					# steam notifications & now playing popups
					{
						app-id = "steam";
						title = "notificationtoasts_\\d+desktop";
					}
				];
				open-focused = false;
				default-floating-position = _: {
					props = {
						x = -65;
						y = 10;
						relative-to = "top-right";
					};
				};
			}

			# make urgent popups floating with red-orange border
			{
				matches = [{is-urgent = true;}];
				open-floating = true;
				open-focused = true;
				focus-ring = {
					active-gradient = _: {
						props.from = "#FF0000FF";
						props.to = "#FF7700FF";
						props.angle = 135;
					};
				};
			}

			# blur (future, testing)
			{
				matches = [
					{app-id = "kitty";}
					{app-id = "org.gnome.Nautilus";}
				];
				background-effect = {blur = true;};
			}

			# # overview background
			# {
			# 	matches = [
			# 		{namespace = "noctalia-wallpaper";}
			# 	];
			# 	place-within-backdrop = true;
			# }
		];
	};
}
