// Sets the theme that was picked before the page is painted. blood-tap.js stores it.
try {
  const theme = localStorage.getItem("bw:data-theme");
  if (theme) document.documentElement.setAttribute("data-theme", theme);
} catch {}
