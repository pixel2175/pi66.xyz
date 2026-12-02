merodi.enable.GFM()
merodi.enable.HTMLAttr()
log = merodi.log


merodi.hook("get_port", function() 
	print(port)
end)

for _, name in ipairs({ "site", "home", "about", "gaza", "lost" }) do
	merodi.jinja.set(name, require("data." .. name))
end

merodi.hook("update_static", function() 
	merodi.log.info("Copying static directory")
	os.execute("cp -rf " .. "./src/static " .. merodi.config.tree.release_dest)
end)

if merodi.action() == "watch" then
	log.info("Start Watching")
end

merodi.watch.add("src")
merodi.watch.add("src/plugins")
merodi.watch.add("src/plugins/data")
merodi.watch.add("src/templates")
merodi.watch.add("src/static")
merodi.watch.add("src/static/img")

merodi.watch.add("md")
merodi.watch.add("md/html")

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

merodi.hook("read_md", function()
	local name = merodi.build.md_path.get():match("([^/]+)%.md$")
	local content = merodi.build.content.get()

	if name == "index" then
		name = "home"
	elseif name == "404" then
		name = "lost"
	end

	merodi.build.content.set(
		"{% set page_title = " .. name .. ".page_title %}\n"
		.. '{% include "head.md" %}\n\n'
		.. content
		.. '\n\n{% include "foot.md" %}'
	)
end)
