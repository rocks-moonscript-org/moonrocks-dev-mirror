rockspec_format = "3.1"
package = "nvim-web-devicons"
version = "scm-1"

description = {
	summary = "Nerd Font icons for neovim",
	detailed = [[
Coloured Nerd Font file icons for neovim.
Dark and light background variants.
https://www.nerdfonts.com/]],
	license = "MIT",
	homepage = "https://github.com/nvim-tree/nvim-web-devicons",
	labels = {
		"neovim",
	},
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "git+https://github.com/nvim-tree/nvim-web-devicons.git",
	tag = "567ab1b3bf6c4ee39ed80e3ef0bf2514df0923f3",
}

build = {
	type = "builtin",
	copy_directories = {
		"plugin",
	},
}
