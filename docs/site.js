const MAPS = ["backrooms", "trenches", "backrooms-2"];
const LETTERS_PER_SECOND = 26;

const view = document.querySelector(".view");
if (view) view.src = `maps/${MAPS[Math.floor(Math.random() * MAPS.length)]}.webp`;

function wave(item) {
	const text = item.textContent;
	const label = document.createElement("span");
	let raised = 0;
	let target = 0;
	let timer;

	label.textContent = text;
	item.dataset.full = text.toUpperCase();
	item.setAttribute("aria-label", text);
	item.replaceChildren(label);

	function step() {
		if (raised === target) return clearInterval(timer);

		raised += Math.sign(target - raised);
		label.textContent = text.slice(0, raised).toUpperCase() + text.slice(raised);
	}

	function moveTo(letters) {
		target = letters;
		clearInterval(timer);
		timer = setInterval(step, 1000 / LETTERS_PER_SECOND);
	}

	for (const event of ["pointerenter", "focus"]) item.addEventListener(event, () => moveTo(text.length));
	for (const event of ["pointerleave", "blur"]) item.addEventListener(event, () => moveTo(0));
}

document.querySelectorAll(".item").forEach(wave);

const drawing = document.querySelector("figure");

for (const row of document.querySelectorAll("[data-show]")) {
	const show = () => (drawing.dataset.shown = row.dataset.show);
	row.addEventListener("pointerenter", show);
	row.addEventListener("click", show);
	row.addEventListener("pointerleave", (event) => {
		if (event.pointerType === "mouse") delete drawing.dataset.shown;
	});
}

const links = [...document.querySelectorAll('.guide nav a[href^="#"]')];
const sections = links.map((link) => document.querySelector(link.hash));

function markCurrent() {
	const atEnd = innerHeight + scrollY >= document.body.scrollHeight - 2;
	const passed = sections.filter((section) => section.getBoundingClientRect().top < innerHeight * 0.3).length;
	const current = atEnd ? sections.length - 1 : Math.max(passed - 1, 0);

	links.forEach((link, index) => link.classList.toggle("current", index === current));
}

if (links.length > 0) {
	addEventListener("scroll", markCurrent, { passive: true });
	markCurrent();
}
