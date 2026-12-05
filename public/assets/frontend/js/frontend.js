(function () {
    "use strict";

    const site = document.querySelector(".rb06-site");
    const theme = document.getElementById("rb06-theme");
    const menu = document.getElementById("rb06-menu");
    const nav = document.getElementById("rb06-navigation");

    if (!site) return;

    // Restore saved theme.
    try {
        if (localStorage.getItem("rb06-theme") === "dark") {
            site.classList.add("rb06-dark");
        }
    } catch (error) {
        // Default light theme.
    }

    // Day / Night mode.
    theme?.addEventListener("click", function () {

        const dark = site.classList.toggle("rb06-dark");

        try {
            localStorage.setItem(
                "rb06-theme",
                dark ? "dark" : "light"
            );
        } catch (error) {
            // Theme still works without storage.
        }

    });

    // Mobile navigation.
    menu?.addEventListener("click", function () {

        if (!nav) return;

        const open = nav.classList.toggle("rb06-open");

        menu.setAttribute("aria-expanded", String(open));

    });

    // Close mobile navigation after selecting a link.
    nav?.querySelectorAll("a").forEach(function (link) {

        link.addEventListener("click", function () {

            nav.classList.remove("rb06-open");
            menu?.setAttribute("aria-expanded", "false");

        });

    });

})();