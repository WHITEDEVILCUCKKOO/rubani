
/* =========================================================
   MY RUBANI PROJECT
   Video Manager - Part 05.7
   File: public/assets/video.js
========================================================= */

(() => {
    "use strict";

    // Prevent duplicate initialization
    if (window.rb5VideoInitialized) return;
    window.rb5VideoInitialized = true;

    const f = document.querySelector("#rb5form");

    /* =====================================================
       01. PUBLISH & DELETE CONFIRMATION
    ===================================================== */

    document.addEventListener("submit", e => {

        if (e.target.matches(".rb5-publish")) {
            if (!confirm("Publish this video as the active lecture version?")) {
                e.preventDefault();
            }
        }

        if (e.target.matches(".rb5-delete-form")) {
            if (!confirm(
                "Delete this video from playback? The original file and history will be archived."
            )) {
                e.preventDefault();
            }
        }

    });

    /* =====================================================
       02. COPY VIDEO URL
    ===================================================== */

    document.addEventListener("click", async e => {

        const b = e.target.closest(".rb5-copy");

        if (!b) return;

        const url = new URL(
            b.dataset.url,
            location.href
        ).href;

        try {

            if (!navigator.clipboard) {
                throw new Error("Clipboard unavailable");
            }

            await navigator.clipboard.writeText(url);

            const oldText = b.textContent;

            b.textContent = "Copied!";

            setTimeout(() => {
                b.textContent = oldText;
            }, 2000);

        } catch {

            window.prompt("Copy HLS URL:", url);

        }

    });

    /* =====================================================
       03. TOAST NOTIFICATION
    ===================================================== */

    function toast(message, error = false) {

        const t = document.createElement("div");

        t.className =
            "rb5-toast" + (error ? " rb5-error" : "");

        t.setAttribute(
            "role",
            error ? "alert" : "status"
        );

        t.textContent = message;

        const close = document.createElement("button");

        close.type = "button";
        close.textContent = "×";

        close.setAttribute(
            "aria-label",
            "Dismiss notification"
        );

        close.onclick = () => t.remove();

        t.append(close);

        document.body.append(t);

        setTimeout(() => t.remove(), 8000);

    }

    /* =====================================================
       04. REFRESH VIDEO RECORDS
    ===================================================== */

    async function refresh() {

        const r = await fetch(location.href, {
            cache: "no-store"
        });

        if (!r.ok) {
            throw new Error("List refresh failed");
        }

        const doc = new DOMParser().parseFromString(
            await r.text(),
            "text/html"
        );

        const selectors = [
            ".rb04-record-title",
            ".rb04-table",
            ".rb04-pagination"
        ];

        for (const sel of selectors) {

            const current = document.querySelector(sel);
            const updated = doc.querySelector(sel);

            if (current && updated) {
                current.replaceWith(updated);
            }

        }

    }

    /* =====================================================
       05. VIDEO UPLOAD FORM
    ===================================================== */

    if (f) {

        const course = document.querySelector("#rb5course");

        const module = document.querySelector("#rb5module");

        const lectureSelect = f.elements.lecture;

        const status = document.querySelector("#rb5status");

        const bar = f.querySelector("progress");

        const input = f.querySelector('[type="file"]');

        const button = f.querySelector(
            'button[type="submit"], button:not([type])'
        );

        if (
            !course ||
            !module ||
            !lectureSelect ||
            !status ||
            !bar ||
            !input ||
            !button
        ) {
            console.error("Rubani: Upload form elements missing.");
            return;
        }

        /* ================================================
           06. COURSE / MODULE / LECTURE DROPDOWNS
        ================================================ */

        const options = Array.from(
            lectureSelect.options
        ).filter(o => o.value);

        function fill(el, placeholder, entries) {

            el.replaceChildren(
                new Option(placeholder, "")
            );

            for (const [id, label] of entries) {
                el.add(new Option(label, id));
            }

        }

        fill(
            course,
            "Select course",
            new Map(
                options.map(o => [
                    o.dataset.course,
                    o.dataset.courseTitle
                ])
            )
        );

        function modules() {

            fill(
                module,
                "Select module",
                new Map(
                    options
                        .filter(o =>
                            o.dataset.course === course.value
                        )
                        .map(o => [
                            o.dataset.module,
                            o.dataset.moduleTitle
                        ])
                )
            );

            lectures();

        }

        function lectures() {

            fill(
                lectureSelect,
                "Select lecture",
                options
                    .filter(o =>
                        o.dataset.course === course.value &&
                        o.dataset.module === module.value
                    )
                    .map(o => [
                        o.value,
                        o.textContent
                    ])
            );

        }

        course.addEventListener("change", modules);

        module.addEventListener("change", lectures);

        modules();

        /* ================================================
           07. UPLOAD PROGRESS PANEL
        ================================================ */

        const panel = document.createElement("div");

        panel.className = "rb5-progress-panel";

        panel.setAttribute("aria-live", "polite");

        bar.before(panel);

        panel.append(bar);

        bar.max = 100;

        const summary = document.createElement("strong");

        panel.prepend(summary);

        const items = document.createElement("div");

        panel.append(items);

        panel.hidden = true;

        const mb = n =>
            (n / 1048576).toFixed(2) + " MB";

        /* ================================================
           08. VIDEO API REQUEST
        ================================================ */

        async function api(action, fields) {

            const d = new FormData();

            d.set("csrf", f.elements.csrf.value);

            d.set("action", action);

            for (const [k, v] of Object.entries(fields)) {
                d.set(k, v);
            }

            const r = await fetch("video-api.php", {
                method: "POST",
                body: d,
                credentials: "same-origin"
            });

            let j;

            try {
                j = await r.json();
            } catch {
                throw new Error("Invalid server response");
            }

            if (!r.ok || j.success === false || j.error) {
                throw new Error(j.error || "Request failed");
            }

            return j;

        }

        /* ================================================
           09. CHUNKED & RESUMABLE VIDEO UPLOAD
        ================================================ */

        f.addEventListener("submit", async e => {

            e.preventDefault();

            if (button.disabled) return;

            const files = Array.from(input.files);

            const lecture = lectureSelect.value;
            const partInput = f.elements.starting_part;
            const manual = partInput.value !== "";
            const firstPart = Number(partInput.value);
            if (manual && (!Number.isInteger(firstPart) || firstPart < 1 || firstPart + files.length - 1 > 9999)) { toast("Invalid starting part number", true); return; }

            if (!lecture) {
                toast("Please select a lecture.", true);
                return;
            }

            if (!files.length) {
                toast("Please select a video file.", true);
                return;
            }

            const maxSize = 5 * 1024 * 1024 * 1024;

            for (const file of files) {

                if (file.size === 0) {
                    toast(
                        file.name + " is empty.",
                        true
                    );
                    return;
                }

                if (file.size > maxSize) {
                    toast(
                        file.name + " exceeds the 5 GB limit.",
                        true
                    );
                    return;
                }

            }

            const totalBytes = files.reduce(
                (a, b) => a + b.size,
                0
            );

            let completed = 0;

            let finishedBytes = 0;

            const oldButtonText = button.textContent;

            course.disabled = true;
            module.disabled = true;
            lectureSelect.disabled = true;
            input.disabled = true;
            partInput.disabled = true;
            button.disabled = true;

            button.textContent = "Uploading...";

            panel.hidden = false;

            items.replaceChildren();

            status.textContent = "Starting upload...";

            bar.value = 0;

            summary.textContent = "0%";

            try {

                for (const file of files) {

                    const line = document.createElement("p");

                    items.append(line);

                    const key = "rb5:" + JSON.stringify([
                        lecture,
                        file.name,
                        file.size,
                        file.lastModified
                    ]);

                    let token = localStorage.getItem(key);

                    let state;

                    // Resume interrupted upload
                    if (token) {

                        try {

                            state = await api("status", {
                                token
                            });

                        } catch {

                            token = null;

                        }

                    }

                    // Start new upload
                    if (!token) {

                        const result = await api("start", {
                            lecture,
                            name: file.name,
                            size: file.size,
                            part: manual ? firstPart + completed : ""
                        });

                        token = result.token;

                        if (!token) {
                            throw new Error("Upload token missing");
                        }

                        localStorage.setItem(key, token);

                        state = {
                            chunks: [], part: result.part
                        };

                    }

                    if (manual && state.part != null && Number(state.part) !== firstPart + completed) throw new Error("Resumed upload has a different reserved part. Use automatic mode or its original part.");
                    const done = new Set(
                        (state.chunks || []).map(Number)
                    );

                    // Each chunk = 1 MB
                    const size = 1048576;

                    const total = Math.ceil(
                        file.size / size
                    );

                    let bytes = 0;

                    let network = 0;

                    const start = performance.now();

                    for (const i of done) {

                        if (i >= 0 && i < total) {

                            bytes += Math.min(
                                size,
                                file.size - i * size
                            );

                        }

                    }

                    /* ================================
                       LIVE UPLOAD PROGRESS
                    ================================ */

                    function update() {

                        const pct = Math.min(
                            100,
                            Math.floor(
                                100 * bytes / file.size
                            )
                        );

                        const overall = Math.min(
                            100,
                            Math.floor(
                                100 *
                                (finishedBytes + bytes) /
                                totalBytes
                            )
                        );

                        bar.value = overall;

                        summary.textContent =
                            `${overall}% · ` +
                            `${mb(finishedBytes + bytes)} / ` +
                            `${mb(totalBytes)} · ` +
                            `${completed}/${files.length} completed`;

                        const elapsed = Math.max(
                            0.001,
                            (performance.now() - start) / 1000
                        );

                        const speed = network / elapsed;

                        let remaining = "";

                        if (speed > 0 && bytes < file.size) {

                            const seconds = Math.ceil(
                                (file.size - bytes) / speed
                            );

                            remaining =
                                ` · ${mb(speed)}/s` +
                                ` · ~${seconds}s remaining`;

                        }

                        line.textContent =
                            `${file.name} — ${state.part == null ? "Part pending" : "Part " + state.part} — ${pct}% ` +
                            `(${mb(bytes)} / ${mb(file.size)})` +
                            remaining;

                    }

                    update();

                    /* ================================
                       UPLOAD INDIVIDUAL CHUNKS
                    ================================ */

                    for (let i = 0; i < total; i++) {

                        if (done.has(i)) continue;

                        const chunk = file.slice(
                            i * size,
                            (i + 1) * size
                        );

                        await api("chunk", {
                            token,
                            number: i,
                            chunk
                        });

                        bytes += chunk.size;

                        network += chunk.size;

                        update();

                    }

                    /* ================================
                       FINALIZE VIDEO UPLOAD
                    ================================ */

                    status.textContent =
                        "Verifying and saving video...";

                    await api("finish", {
                        token
                    });

                    localStorage.removeItem(key);

                    finishedBytes += file.size;

                    completed++;

                    line.textContent =
                        file.name +
                        " — 100% · Uploaded; awaiting processing";

                    summary.textContent =
                        `${Math.floor(
                            100 * finishedBytes / totalBytes
                        )}% · ` +
                        `${mb(finishedBytes)} / ${mb(totalBytes)} · ` +
                        `${completed}/${files.length} completed`;

                }

                bar.value = 100;

                status.textContent =
                    "Upload successful. Waiting for background worker.";

                toast(
                    `${completed} video(s) uploaded successfully!`
                );

                input.value = "";

            } catch (err) {

                status.textContent =
                    err.message +
                    " — select the same file to resume.";

                toast(status.textContent, true);

            } finally {

                course.disabled = false;
                module.disabled = false;
                lectureSelect.disabled = false;
                input.disabled = false;
                partInput.disabled = false;
                button.disabled = false;

                button.textContent = oldButtonText;

                if (completed) {

                    try {

                        await refresh();

                    } catch {

                        status.textContent +=
                            " Refresh page to see saved videos.";

                    }

                }

            }

        });

    }

    /* =====================================================
       10. AUTOMATIC VIDEO TABLE REFRESH
       Live FFmpeg tracker is handled by video-57.js
    ===================================================== */

    let busy = false;

    function signature(doc) {

        return Array.from(
            doc.querySelectorAll(".rb04-table tbody tr")
        ).map(row => {

            return Array.from(row.cells).map(cell => {

                const copy = cell.cloneNode(true);

                // Ignore changing live progress values
                copy.querySelectorAll(".rb57-track")
                    .forEach(el => el.remove());

                return copy.textContent.trim();

            }).join("|");

        }).join("|");

    }

    setInterval(async () => {

        // Do not refresh while editing or uploading
        if (
            busy ||
            document.querySelector(".rb04-table details[open]") ||
            document.querySelector(".rb04-table :focus") ||
            f?.querySelector('[type="file"]')?.files.length ||
            f?.querySelector(
                'button[type="submit"], button:not([type])'
            )?.disabled
        ) {
            return;
        }

        busy = true;

        try {

            const r = await fetch(location.href, {
                cache: "no-store"
            });

            if (!r.ok) return;

            const doc = new DOMParser().parseFromString(
                await r.text(),
                "text/html"
            );

            const old = document.querySelector(".rb04-table");

            const next = doc.querySelector(".rb04-table");

            if (!old || !next) return;

            if (signature(document) === signature(doc)) {
                return;
            }

            // Check again before replacing the table
            if (
                document.querySelector(".rb04-table details[open]") ||
                document.querySelector(".rb04-table :focus") ||
                f?.querySelector('[type="file"]')?.files.length ||
                f?.querySelector(
                    'button[type="submit"], button:not([type])'
                )?.disabled
            ) {
                return;
            }

            function rowStatus(row) {

                const cell = row.cells[2];

                if (!cell) return "";

                const copy = cell.cloneNode(true);

                copy.querySelectorAll(".rb57-track")
                    .forEach(el => el.remove());

                return copy.textContent.trim().toLowerCase();

            }

            const ready = Array.from(
                next.querySelectorAll("tbody tr")
            ).some(row => {

                return rowStatus(row) === "ready" &&

                    Array.from(
                        old.querySelectorAll("tbody tr")
                    ).some(prev =>

                        prev.cells[0]?.textContent.trim() ===
                        row.cells[0]?.textContent.trim() &&

                        rowStatus(prev) !== "ready"

                    );

            });

            const selectors = [
                ".rb04-record-title",
                ".rb04-table",
                ".rb04-pagination"
            ];

            for (const sel of selectors) {

                const a = document.querySelector(sel);

                const b = doc.querySelector(sel);

                if (a && b) {
                    a.replaceWith(b);
                }

            }

            if (ready) {

                toast(
                    "Video processing completed. Ready to publish."
                );

            }

        } catch (error) {

            console.warn(
                "Rubani video refresh:",
                error.message
            );

        } finally {

            busy = false;

        }

    }, 5000);

})();
