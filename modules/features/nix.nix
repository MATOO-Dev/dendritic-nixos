{
	inputs,
	self,
	...
}: {
	imports = [
		inputs.flake-parts.flakeModules.modules
		inputs.home-manager.flakeModules.home-manager
		inputs.wrapper-modules.flakeModules.wrappers
		inputs.disko.flakeModules.default
	];

	systems = [
		"x86_64-linux"
	];

	perSystem = {
		pkgs,
		system,
		...
	}: {
		_module.args.pkgs =
			import inputs.nixpkgs {
				inherit system;
				config.allowUnfree = true;
				overlays = [inputs.self.overlays.unstable];
			};

		# alejandra is formatted using a config file
		# create a custom version of alejandra that interpolates the config as cmdline arg
		# allows settings to apply to all nix files without requiring the config there
		packages.alejandra =
			pkgs.writeShellApplication {
				name = "alejandra";
				runtimeInputs = with pkgs; [alejandra];
				text = let
					alejandraConfig =
						pkgs.writers.writeTOML "alejandra.toml" {
							indentation = "FourSpaces";
						};
				in ''alejandra --experimental-config ${alejandraConfig} "$@"'';
			};
	};

	flake.overlays.unstable = final: prev: {
		unstable =
			import inputs.nixpkgs-unstable {
				inherit (final.stdenv.hostPlatform) system;
				inherit (final) config;
			};
	};

	flake.nixosModules.nix = {
		nix = {
			settings.experimental-features = [
				"nix-command"
				"flakes"
			];
			optimise = {
				automatic = true;
				dates = ["04:00"];
			};
		};

		# see https://github.com/hercules-ci/flake-parts/issues/74
		nixpkgs.config.allowUnfree = true;
		nixpkgs.overlays = [inputs.self.overlays.unstable];

		# nix helper
		programs.nh = {
			enable = true;
			clean.enable = true;
			clean.extraArgs = "--keep 5 --keep-since 7d";
			flake = "/home/matoo/dendritic-nixos";
		};
	};

	flake.homeModules.nix = {pkgs, ...}: {
		imports = [inputs.nix-index-database.homeModules.default];
		# see https://github.com/hercules-ci/flake-parts/issues/74
		nixpkgs.config.allowUnfree = true;
		nixpkgs.overlays = [inputs.self.overlays.unstable];
		# run programs without installing them
		programs.nix-index-database.comma.enable = true;
		programs.man.generateCaches = false;
		home.packages = [
			self.packages.${pkgs.stdenv.hostPlatform.system}.nvim
		];
	};
}
