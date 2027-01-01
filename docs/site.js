(() => {
	const KEY = "language";
	const WAVE = 26;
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

		for (const button of document.querySelectorAll(".buttons a, .actions > *")) menuButton(button);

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

	// The button of the game's menu: capitals run through the word, a red line grows under it.
	function menuButton(button) {
		const language = document.documentElement.lang;
		const shown = document.createElement("span");
		let letters = [];
		let count = 0;
		let target = 0;
		let last = 0;
		let frame = 0;

		function write() {
			shown.textContent = letters.map((letter, index) => (index < count ? letter.toLocaleUpperCase(language) : letter)).join("");
		}

		function setText(text) {
			letters = [...text];
			write();
		}

		function step(now) {
			const move = ((now - last) / 1000) * WAVE;
			last = now;
			count = count < target ? Math.min(target, count + move) : Math.max(target, count - move);
			write();
			frame = count === target ? 0 : requestAnimationFrame(step);
		}

		function light(on) {
			button.classList.toggle("lit", on);
			target = on ? letters.length : 0;
			if (matchMedia("(prefers-reduced-motion: reduce)").matches) count = target;
			last = performance.now();
			if (!frame) frame = requestAnimationFrame(step);
		}

		const text = button.textContent;
		button.setAttribute("aria-label", text);
		button.classList.add("menu-button");
		shown.className = "shown";
		shown.ariaHidden = "true";
		button.replaceChildren(shown);
		button.setText = setText;
		setText(text);

		button.addEventListener("pointerenter", () => light(true));
		button.addEventListener("pointerleave", () => light(false));
		button.addEventListener("focus", () => light(true));
		button.addEventListener("blur", () => light(false));
	}

	async function copy(text, button, done) {
		const before = button.ariaLabel ?? button.textContent;
		const write = button.setText ?? ((words) => (button.textContent = words));
		await navigator.clipboard.writeText(text);
		write(done);
		setTimeout(() => write(before), 1500);
	}
})();
