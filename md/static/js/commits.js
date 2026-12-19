(async () => {
	const status = document.getElementById("commits");
	if (!status) return;

	try {
		const res = await fetch("https://api.github.com/search/commits?q=author:pixel2175&sort=author-date&order=desc&per_page=4");
		if (!res.ok) throw new Error();

		const { items } = await res.json();
		if (!items.length) {
			status.textContent = "No commits found.";
			return;
		}

		const list = document.createElement("ul");
		for (const item of items) {
			const li = document.createElement("li");
			const a = document.createElement("a");
			const name = document.createElement("strong");
			const date = document.createElement("small");

			a.href = item.html_url;
			name.textContent = item.repository.name;
			a.append(name, ": " + item.commit.message.split("\n")[0]);
			date.textContent = " " + item.commit.author.date.slice(0, 10);
			li.append(a, date);
			list.append(li);
		}
		status.replaceWith(list);
	} catch {
		status.textContent = "Could not load the commits.";
	}
})();
