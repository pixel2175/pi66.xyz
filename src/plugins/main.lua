log = merodi.log


merodi.enable.GFM()
merodi.enable.AutoHeadingID()
merodi.enable.HTMLAttr()

for _, name in ipairs({ "site", "home", "about", "gaza", "lost" }) do
	merodi.jinja.set(name, require("data." .. name))
end

if merodi.action() == "watch" then
	log.info("Start Watching")
end

merodi.watch.add("src")
merodi.watch.add("src/plugins")
merodi.watch.add("src/plugins/data")
merodi.watch.add("src/templates")

merodi.watch.add("md")
merodi.watch.add("md/static")
merodi.watch.add("md/static/img")

merodi.hook("on_file_changed", function(mode, path)
	if mode == "WRITE" then

		log.info("file_changed: " .. path)
		os.execute("merodi build")
	end
end)

merodi.hook("before_read", function()
	local name = merodi.build.md_path.get():match("([^/]+)%.md$")
	merodi.jinja.set("current", name .. ".html")
end)
