{ config, pkgs, ... }:

{
	programs.neovim = {
		enable = true;
		viAlias = true;
		vimAlias = true;

		extraConfig = ''
			colorscheme dracula
		'';

		plugins = [
			pkgs.vimPlugins.dracula-nvim
		];
	};
}
