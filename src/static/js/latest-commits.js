(async () => {
	const COUNT = 4;
	const status = document.getElementById("gh-latest");

	function element(tag, text) {
		const node = document.createElement(tag);
		node.textContent = text;
		return node;
	}

	function row(item) {
		const a = document.createElement("a");
		a.href = item.html_url;
		a.style.color = "var(--fg)";
		a.append(
			element("strong", item.repository.name),
			": " + item.commit.message.split("\n")[0],
		);

		const li = document.createElement("li");
		li.style.overflowWrap = "anywhere";
		const date = element("small", item.commit.author.date.slice(0, 10));
		date.style.whiteSpace = "nowrap";
		li.append(a, " ", date);
		return li;
	}

	try {
		const res = await fetch("https://api.github.com/search/commits?q=author:pixel2175"
			+ "&sort=author-date&order=desc&per_page=" + COUNT);
		if (!res.ok) {
			throw new Error();
		}

		const list = document.createElement("ul");
		list.append(...(await res.json()).items.map(row));

		if (list.children.length === 0) {
			status.textContent = "No commits found.";
			return;
		}

		const box = document.createElement("div");
		box.className = "thanks panel";
		box.style.marginBottom = "1.5rem";
		box.append(list);
		status.replaceWith(box);
	} catch {
		status.textContent = "Could not load the commits.";
	}
})();
