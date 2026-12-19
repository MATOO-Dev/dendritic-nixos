{
	flake.homeModules.starship = {lib, ...}: {
		programs.starship = {
			enable = true;
			enableBashIntegration = false;
			enableZshIntegration = true;
			enableFishIntegration = true;
			settings = {
				add_newline = true;
				scan_timeout = 10;
				line_break = true;

				palette = "rosepine";

				palettes.rosepine = {
					theme01 = "#1f1d2e";
					theme02 = "#e0e2d1";
					theme08 = "#eb6f92";
					theme09 = "#f6c177";
					theme0a = "#ebbcba";
					theme0b = "#31748f";
					theme0c = "#9ccfd8";
					theme0d = "#c4a7e7";
				};

				format =
					lib.strings.concatStrings [
						"$os"
						"[](bg:theme0a fg:theme09)"
						"$directory"
						"[](bg:theme0b fg:theme0a)"
						"$git_branch"
						"$nix_shell"
						"[](bg:theme0c fg:theme0b)"
						"$git_status"
						"[](fg:theme0c)"
						" "
					];

				right_format =
					lib.strings.concatStrings [
						# "$character"
						# "\${env_var.ZVM_MODE}"
						"$cmd_duration"
						" "
						"[](fg:theme0d)"
						"$time"
						"[](fg:theme0d)"
					];

				os = {
					disabled = false;
					format = "[ $symbol ](bg:theme09 fg:theme01)";
					symbols.NixOS = " ";
				};

				directory = {
					disabled = false;
					format = "[ $path ](bg:theme0a fg:theme01)";
					truncation_length = 2;
					truncation_symbol = "../";
					home_symbol = " ";
					substitutions = {
						"Downloads" = "  ";
						"Documents" = " 󰈙 ";
						"Repos" = "  ";
						"Rust" = "  ";
						"dendritic-nixos" = "  ";
					};
				};

				git_branch = {
					disabled = false;
					symbol = "";
					format = "[ $symbol$branch ](bg:theme0b fg:theme02)";
				};

				git_status = {
					disabled = false;
					ahead = "󰁝$count ";
					behind = "󰁅$count ";
					untracked = "?$count ";
					modified = "~$count ";
					staged = "+$count ";
					renamed = "󰄾$count ";
					deleted = "⨯$count ";
					format = "[ $ahead$behind$staged$modified$untracked$renamed$deleted](bg:theme0c fg:theme01)";
				};

				time = {
					disabled = false;
					time_format = "%R";
					format = "[$time](bg:theme0d fg:theme01)";
				};

				cmd_duration = {
					disabled = false;
					min_time = 30000;
					format = "[$duration]($style)";
					show_notifications = false;
					min_time_to_notify = 60000;
					# style = "bold yellow";
				};

				nix_shell = {
					disabled = false;
					format = "[$symbol ](bg:theme0b fg:theme02)";
					symbol = " ";
				};
			};
		};
	};
}
