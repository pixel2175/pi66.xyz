local config = require("config")
local pages = config.pages
local set = merodi.jinja.set
_G.expose = merodi.jinja.set

require("components.keiko-blushing")

merodi.enable.GFM()
merodi.enable.HTMLAttr()

set("site", require("site"))

merodi.hook("before_read", function(page)
	local name = page.mdpath:match("([^/]+)%.md$")
	local title = pages[name]

	if not title then
		merodi.log.die(name .. ".md is not listed in src/plugins/pages.lua")
	end

	set("page_title", title)
	set("current", name .. ".html")
end)

merodi.hook("read_md", function(page)
	page.content = table.concat({
		'{% include "head.md" %}',
		"",
		page.content,
		"",
		'{% include "foot.md" %}',
	}, "\n")
end)

merodi.hook("before_write", function(page)
	page.content = (page.content:gsub("<head>", '<head>\n<meta charset="utf-8">', 1))
end)

if merodi.action() == "watch" then
	merodi.watch.http(config.http.host, config.http.port)
	merodi.watch.add_recursive("md")
	merodi.watch.add_recursive("src")
	merodi.watch.http_mount("draft/html", "/")
	merodi.watch.http_mount("draft/static", "/static")
end

merodi.hook("on_start_watching", function ()
	local url = "http://" .. config.http.host .. ":" .. config.http.port
	merodi.log.info("Start watching on: " .. url)

	if os.execute('xdg-open ' .. url) ~= 0 then
		merodi.log.warn("failed in open the website")
	end
end)

merodi.hook("on_file_changed", function(mode, path, server)
	if mode:find("WRITE") and os.execute("merodi build") == 0 then
		server.reload()
	end
end)
