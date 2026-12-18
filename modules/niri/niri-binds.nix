{
	self,
	inputs,
	...
}: {
	flake.modules.niri.binds = {
		pkgs,
		lib,
		...
	}: {
		settings.binds = {
			################
			## show binds ##
			################
			"Mod+Shift+Slash".show-hotkey-overlay = _: {};

			##################
			## run programs ##
			##################
			"Mod+Q" = _: {
				props.hotkey-overlay-title = "Open Terminal: kitty";
				content.spawn = lib.getExe pkgs.kitty;
			};
			# "Mod+R" = _: {
			# 	props.hotkey-overlay-title = "Run app launcher: vicinae";
			# 	content.spawn = [
			# 		"${lib.getExe pkgs.vicinae}"
			# 		"toggle"
			# 	];
			# };
			"Mod+R" = _: {
				props.hotkey-overlay-title = "Run app launcher: noctalia";
				content.spawn = [
					"${lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.noctalia}"
					"msg"
					"panel-toggle"
					"launcher"
				];
			};
			# "Mod+N" = _: {
			# 	props.hotkey-overlay-title = "Open file manager: dolphin";
			# 	# dolphin doesnt have meta.mainProgram set
			# 	# use lib.getExe' over lib.getExe, and define the main program manually
			# 	content.spawn = lib.getExe' pkgs.kdePackages.dolphin "dolphin";
			# };
			"Mod+N" = _: {
				props.hotkey-overlay-title = "Open file manager: luciole";
				content.spawn = lib.getExe inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default;
			};
			"Mod+Pause" = _: {
				props.hotkey-overlay-title = "Save replay; gpu screen recorder";
				content.spawn =
					lib.getExe (pkgs.writeShellApplication {
							name = "save-replay";
							runtimeInputs = with pkgs; [killall libnotify];
							text = ''
                								if killall -SIGUSR1 gpu-screen-recorder
                								then notify-send "GPU Screen Recorder" "🟢 Replay saved"
                								else notify-send "GPU Screen Recorder" "❌ Failed to save replay"
                								fi
              '';
						});
			};
			"Pause" = _: {
				props.hotkey-overlay-title = "Discord: toggle mute";
				content.spawn-sh = ''
          					${lib.getExe pkgs.discover-overlay} --rpc --toggle-mute
        '';
			};
			"Ctrl+Shift+Escape" = _: {
				props.hotkey-overlay-title = "Launch process manager: mission center";
				content.spawn = lib.getExe pkgs.mission-center;
			};
			"Alt+Z" = _: {
				props.hotkey-overlay-title = "Open UI: gpu screen recorder";
				content.spawn-sh = ''
          					SECONDS=0
          					while [[ 2 -gt $SECONDS ]]; do
          					if niri msg windows | grep 'App ID: "gsr-ui"' > /dev/null; then
          						niri msg action move-window-to-floating
          						niri msg action set-window-width 2560
          						niri msg action set-window-height 1440
          						exit
          					fi
          					done
        '';
			};

			#################
			## screenshots ##
			#################
			"Print".screenshot = _: {};
			"Ctrl+Print".screenshot-screen = _: {};
			"Alt+Print".screenshot-window = _: {};

			#################
			## lock / exit ##
			#################
			"Super+Alt+L" = _: {
				props.hotkey-overlay-title = "Lock the screen: hyprlock";
				content.spawn = lib.getExe pkgs.hyprlock;
			};
			"Mod+Shift+E".quit = _: {};

			########################
			## hardware functions ##
			########################
			"XF86MonBrightnessUp" = _: {
				props.allow-when-locked = true;
				content.spawn = [
					"${lib.getExe pkgs.brightnessctl}"
					"--class=backlight"
					"set"
					"+10%"
				];
			};
			"XF86MonBrightnessDown" = _: {
				props.allow-when-locked = true;
				content.spawn = [
					"${lib.getExe pkgs.brightnessctl}"
					"--class=backlight"
					"set"
					"-10%"
				];
			};

			#####################
			## window controls ##
			#####################
			"Mod+O" = _: {
				props.repeat = false;
				content.toggle-overview = _: {};
			};
			"Mod+C" = _: {
				props.repeat = false;
				content.close-window = _: {};
			};
			"Mod+Shift+F".fullscreen-window = _: {};
			"Mod+V".toggle-window-floating = _: {};

			#####################
			## column controls ##
			#####################
			"Mod+BracketLeft".consume-or-expel-window-left = _: {};
			"Mod+BracketRight".consume-or-expel-window-right = _: {};
			"Mod+Comma".consume-window-into-column = _: {};
			"Mod+Period".expel-window-from-column = _: {};
			"Mod+T".switch-preset-column-width = _: {};
			"Mod+F".maximize-column = _: {};
			"Mod+Ctrl+F".expand-column-to-available-width = _: {};
			"Mod+Shift+C".center-column = _: {};
			"Mod+Ctrl+C".center-visible-columns = _: {};
			"Mod+W".toggle-column-tabbed-display = _: {};

			##########################
			## move through columns ##
			##########################
			"Mod+H".focus-column-left = _: {};
			"Mod+L".focus-column-right = _: {};

			#########################
			## move columns around ##
			#########################
			"Mod+Shift+H".move-column-left = _: {};
			"Mod+Shift+L".move-column-right = _: {};

			#############################
			## move through workspaces ##
			#############################
			"Mod+J" = _: {
				props.cooldown-ms = 150;
				content.focus-workspace-down = _: {};
			};
			"Mod+K" = _: {
				props.cooldown-ms = 150;
				content.focus-workspace-up = _: {};
			};

			##############################
			## move column to workspace ##
			##############################
			"Mod+Shift+J" = _: {
				props.cooldown-ms = 150;
				content.move-column-to-workspace-down = _: {};
			};
			"Mod+Shift+K" = _: {
				props.cooldown-ms = 150;
				content.move-column-to-workspace-up = _: {};
			};
		};
	};
}
