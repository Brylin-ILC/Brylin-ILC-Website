// Brylin site behaviour: menu, hero slider, testimonials, popup, contact form.
(function () {
  // Mobile menu
  const toggle = document.querySelector(".nav-toggle");
  const nav = document.querySelector(".nav");
  if (toggle && nav) {
    toggle.addEventListener("click", () => {
      const open = nav.classList.toggle("open");
      toggle.setAttribute("aria-expanded", open);
    });
  }

  // Generic rotator: cycles .active through a set of elements
  function rotate(items, ms) {
    if (items.length < 2) return null;
    let i = 0;
    const show = (n) => {
      items[i].classList.remove("active");
      i = (n + items.length) % items.length;
      items[i].classList.add("active");
    };
    let timer = setInterval(() => show(i + 1), ms);
    return {
      go(step) { clearInterval(timer); show(i + step); timer = setInterval(() => show(i + 1), ms); },
    };
  }

  rotate([...document.querySelectorAll(".hero .slide")], 6000);

  const t = rotate([...document.querySelectorAll(".t-slide")], 7000);
  document.querySelectorAll("[data-t]").forEach((b) =>
    b.addEventListener("click", () => t && t.go(Number(b.dataset.t)))
  );

  // Fade sections in as they scroll into view
  const io = "IntersectionObserver" in window
    ? new IntersectionObserver((entries) => entries.forEach((e) => {
        if (e.isIntersecting) { e.target.classList.add("in"); io.unobserve(e.target); }
      }), { threshold: 0.12 })
    : null;
  document.querySelectorAll(".reveal").forEach((el) => (io ? io.observe(el) : el.classList.add("in")));

  // Announcement popup: shows once per browser session
  const popup = document.getElementById("popup");
  if (popup) {
    let seen = false;
    try { seen = sessionStorage.getItem("brylin-popup") === "1"; } catch (e) {}
    if (!seen) setTimeout(() => popup.classList.add("open"), 800);
    const close = () => {
      popup.classList.remove("open");
      try { sessionStorage.setItem("brylin-popup", "1"); } catch (e) {}
    };
    popup.addEventListener("click", (e) => { if (e.target === popup || e.target.closest(".popup-close")) close(); });
    document.addEventListener("keydown", (e) => { if (e.key === "Escape") close(); });
  }

  // Contact form → Web3Forms (free). Set the access key in the form's hidden field.
  document.querySelectorAll("form.form").forEach((form) => {
    const status = form.querySelector(".form-status");
    form.addEventListener("submit", async (e) => {
      e.preventDefault();
      status.textContent = "Sending…";
      try {
        const res = await fetch(form.action, {
          method: "POST",
          headers: { Accept: "application/json" },
          body: new FormData(form),
        });
        const data = await res.json();
        if (data.success) {
          form.reset();
          status.textContent = "Thank you! We'll get back to you soon.";
        } else {
          throw new Error(data.message);
        }
      } catch (err) {
        status.textContent = "Sorry, that didn't send. Please email admin@brylin.co.za.";
      }
    });
  });

  // Footer year
  document.querySelectorAll("[data-year]").forEach((el) => (el.textContent = new Date().getFullYear()));
})();
