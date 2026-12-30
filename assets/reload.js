// Only for `bloodpress dev`: loads the page again after each build.
const events = new EventSource("/__reload");
events.addEventListener("reload", () => location.reload());
