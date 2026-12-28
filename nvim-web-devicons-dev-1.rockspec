rockspec_format = "3.1"
package = "nvim-web-devicons"
version = "dev-1"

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
	tag = "e1ffd3e7d549496902ee531fe3bf4da4b1d87f08",
}

build = {
	type = "builtin",
	copy_directories = {
		"plugin",
	},
}
