return {
	page_title = "About - Pi66",
	title = "About",
	image = { src = "static/img/glasses.webp", alt = "Character pushing up glasses", width = "725", height = "1024" },
	intro = "I'm Pixel, based in Blida, Algeria, studying electrical engineering. I've been programming for about 2 years. Most of what I know came from messing around, breaking things and reading source code until I understood it.",

	languages = "Most of my work is in C, especially low-level and systems work with X11 and Wayland. I also use Rust and Python regularly. I'm B2 in English and learning Japanese through the Genki textbooks.",

	setup = "Void Linux. dwl and niri as window managers, wmenu as launcher, foot as terminal, Neovim as editor, LibreWolf as browser.",

	server = "Self-hosted on my local server, with pi66.xyz registered through Porkbun. Generated using Merodi and served by nginx. Static-only setup with no database or backend, keeping resource usage and maintenance minimal. HTTPS configured with Let's Encrypt.",

	philosophy = {
		"KISS and the Unix philosophy: small tools that do one thing well and stay out of your way. I'd rather have something simple and understandable than something bloated.",
		"I learn by building real things and reading other people's source code, not by studying theory first.",
	},

	work = {
		{ name = "walrs", desc = "a Rust tool that pulls color schemes from wallpapers, like Pywal", url="https://github.com/pixel2175/walrs"},
		{ name = "sta", desc = "a minimal status monitoring app in C, like slstatus", url="https://github.com/pixel2175/sta"},
		{ name = "dwl-patches", desc = "my collection of patches for dwl", url="https://codeberg.org/pi66/dwl-patches"},
		{ name = "dots", desc = "my dotfiles", url="https://codeberg.org/pi66/dots "},
		{ name = "merodi", desc = "a markdown-based static site generator", url="https://github.com/pixel2175/merodi"},
	},

	languages_title = "Languages",

	work_title = "Work",
	work_intro = "Projects and configs are public on [GitHub](https://github.com/pixel2175), [Codeberg](https://codeberg.org/pi66) and my [Git server](https://git.pi66.xyz).",

	setup_title = "Setup",
	server_title = "Server",
	philosophy_title = "Philosophy",

	end_image = { src = "static/img/smirk.webp", alt = "Close-up of a smirking character", width = "736", height = "736" },
}
