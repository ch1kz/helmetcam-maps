(() => {
	const KEY = "language";
	const links = () => [...document.querySelectorAll("[data-language]")];

	let chosen = null;
	try {
		chosen = localStorage.getItem(KEY);
	} catch {}

	const first = document.documentElement.lang === "en";
	const wanted = chosen ?? navigator.languages.map((tag) => tag.slice(0, 2).toLowerCase()).find((tag) => ["en", "ru", "es", "pt", "id"].includes(tag));
	if (first && wanted && wanted !== "en") location.replace(`/${wanted}${location.pathname}${location.hash}`);

	addEventListener("DOMContentLoaded", () => {
		for (const link of links()) {
			link.addEventListener("click", () => {
				try {
					localStorage.setItem(KEY, link.dataset.language);
				} catch {}

				link.hash = location.hash;
			});
		}

		const contents = document.querySelector(".contents");
		if (contents && matchMedia("(max-width: 900px)").matches) contents.open = false;

		const words = document.querySelector("main")?.dataset;
		for (const block of document.querySelectorAll("pre")) {
			const button = document.createElement("button");
			button.type = "button";
			button.textContent = words.copyCode;
			button.addEventListener("click", () => copy(block.querySelector("code").textContent, button, words.done));
			block.append(button);
		}

		for (const button of document.querySelectorAll("[data-copy]")) {
			button.addEventListener("click", async () => copy(await (await fetch(button.dataset.copy)).text(), button, button.dataset.done));
		}
	});

	async function copy(text, button, done) {
		const before = button.textContent;
		await navigator.clipboard.writeText(text);
		button.textContent = done;
		setTimeout(() => (button.textContent = before), 1500);
	}
})();
