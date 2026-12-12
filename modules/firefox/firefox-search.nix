{
	flake.homeModules.firefox = {
		programs.firefox.profiles.matoo = {
			search = {
				default = "searxng";
				privateDefault = "searxng";
				force = true; # fix firefox search config file being in the way of rebuilds

				engines = {
					google.metaData.alias = "@g";
					bing.metaData.hidden = true;
					duckduckgo.metaData.hidden = false;
					searxng = {
						name = "SearXNG search";
						icon = "https://searx.ononoki.org/favicon.ico";
						urls = [{template = "https://searx.ononoki.org/search?q={searchTerms}";}];
						definesAliases = ["@x"];
					};
					ecosia = {
						name = "Ecosia search";
						icon = "https://ecosia.org/favicon.ico";
						urls = [{template = "https://ecosia.org/search?q={searchTerms}";}];
						definesAliases = ["@e"];
					};
					qwant = {
						name = "Qwant search";
						icon = "https://qwant.com/favicon.ico";
						urls = [{template = "https://qwant.com/?q={searchTerms}";}];
						definesAliases = ["@q"];
					};
					nix-packages = {
						name = "Nix package search";
						urls = [{template = "https://search.nixos.org/packages?query={searchTerms}";}];
						icon = "https://nixos.org/favicon.ico";
						definesAliases = ["@np"];
					};
					nix-options = {
						name = "Nix option search";
						urls = [{template = "https://search.nixos.org/options?query={searchTerms}";}];
						icon = "https://nixos.org/favicon.ico";
						definesAliases = ["@no"];
					};
					nixos-wiki = {
						name = "NixOS wiki";
						urls = [{template = "https://wiki.nixos.org/w/index.php?search={searchTerms}";}];
						icon = "https://wiki.nixos.org/favicon.ico";
						definesAliases = ["@nw"];
					};
					mynixos = {
						name = "MyNixOS";
						urls = [{template = "https://mynixos.com/search?q={searchTerms}";}];
						icon = "https://mynixos.com/favicon.ico";
						definesAliases = ["@mn"];
					};
					youtube = {
						name = "YouTube";
						urls = [{template = "https://youtube.com/results?search_query={searchTerms}";}];
						icon = "https://youtube.com/favicon.ico";
						definesAliases = ["@y"];
					};
				};
			};
		};
	};
}
