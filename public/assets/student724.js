(() => { 'use strict'; const root = document.querySelector('#profile'); if (!root) return; const menu = root.querySelector('.rb724-menu'), camera = root.querySelector('[data-photo-menu]'); function closeMenu() { menu.hidden = true; camera.setAttribute('aria-expanded', 'false') } camera.addEventListener('click', () => { menu.hidden = !menu.hidden; camera.setAttribute('aria-expanded', String(!menu.hidden)) }); document.addEventListener('click', e => { if (!e.target.closest('.rb724-photo')) closeMenu() }); document.addEventListener('keydown', e => { if (e.key === 'Escape') closeMenu() }); root.querySelectorAll('[data-open]').forEach(b => b.addEventListener('click', () => { closeMenu(); document.getElementById('rb724-' + b.dataset.open)?.showModal() })); root.querySelectorAll('[data-close]').forEach(b => b.addEventListener('click', () => b.closest('dialog').close())); const input = root.querySelector('input[name=avatar]'), canvas = root.querySelector('.rb724-preview'), error = root.querySelector('[data-photo-error]'); let seq = 0; input.addEventListener('change', async () => { const n = ++seq; canvas.hidden = true; error.textContent = ''; input.setCustomValidity(''); const f = input.files[0]; if (!f) return; try { if (f.size > 20 * 1024 * 1024 || !['image/jpeg', 'image/png', 'image/webp'].includes(f.type)) throw Error('Choose JPG, PNG or WebP up to 20 MB.'); const im = await createImageBitmap(f); if (n !== seq) { im.close(); return } if (im.width * im.height > 12000000) { im.close(); throw Error('Image dimensions exceed 12 megapixels.'); } const side = Math.min(im.width, im.height); canvas.getContext('2d').drawImage(im, (im.width - side) / 2, (im.height - side) / 2, side, side, 0, 0, 240, 240); im.close(); canvas.hidden = false } catch (e) { if (n === seq) { error.textContent = e.message; input.setCustomValidity('Choose a valid image.') } } }); })();
/* Show / Hide Password */
/* ==========================================
   GLOBAL SHOW / HIDE PASSWORD
========================================== */

(function () {

    function initPasswordToggle() {

        document.querySelectorAll(
            '.rb72 input[type="password"]'
        ).forEach(function (input) {

            // Prevent duplicate buttons
            if (input.closest(".rb724-password-wrap")) {
                return;
            }

            const wrapper = document.createElement("div");

            wrapper.className = "rb724-password-wrap";

            input.parentNode.insertBefore(wrapper, input);

            wrapper.appendChild(input);

            const button = document.createElement("button");

            button.type = "button";
            button.className = "rb724-password-toggle";

            button.setAttribute("aria-label", "Show password");
            button.setAttribute("aria-pressed", "false");

            button.innerHTML = `
                <svg viewBox="0 0 24 24"
                     fill="none"
                     stroke="currentColor"
                     stroke-width="1.8">

                    <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7Z"/>

                    <circle cx="12" cy="12" r="3"/>

                    <path class="rb724-eye-slash"
                          d="M3 3l18 18"/>

                </svg>
            `;

            wrapper.appendChild(button);

        });
    }

    // Handle all password toggle buttons
    document.addEventListener("click", function (event) {

        const button = event.target.closest(
            ".rb724-password-toggle"
        );

        if (!button) return;

        const wrapper = button.closest(
            ".rb724-password-wrap"
        );

        const input = wrapper?.querySelector("input");

        if (!input) return;

        const show = input.type === "password";

        input.type = show ? "text" : "password";

        button.classList.toggle("is-visible", show);

        button.setAttribute(
            "aria-label",
            show ? "Hide password" : "Show password"
        );

        button.setAttribute(
            "aria-pressed",
            String(show)
        );

    });

    function startPasswordToggle() {

        initPasswordToggle();

        // Support dynamically added password fields
        const observer = new MutationObserver(function () {
            initPasswordToggle();
        });

        observer.observe(document.body, {
            childList: true,
            subtree: true
        });

    }

    if (document.readyState === "loading") {

        document.addEventListener(
            "DOMContentLoaded",
            startPasswordToggle
        );

    } else {

        startPasswordToggle();

    }

})();