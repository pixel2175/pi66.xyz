const root = document.documentElement;
const media = matchMedia("(prefers-color-scheme: dark)");

function toggle() {
	const now = root.dataset.theme || (media.matches ? "dark" : "light");
	const next = now === "dark" ? "light" : "dark";
	root.dataset.theme = next;

	try {
		localStorage.setItem("theme", next);
	} catch {}
}

document.querySelectorAll("#theme").forEach((button) => {
	button.addEventListener("click", toggle);
});
