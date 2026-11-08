(() => {
  const scriptUrl = document.currentScript.src;
  const imageNames = [
    "anchor.webp",
    "cannon.webp",
    "cask.webp",
    "chest.webp",
    "coin.webp",
    "flag.webp",
    "hat.webp",
    "hook.webp",
    "lantern.webp",
    "map.webp",
    "moneybag.webp",
    "musket.webp",
    "parrot.webp",
    "skull.webp",
    "spyglass.webp",
    "sword.webp",
    "wheel.webp",
    "whisky.webp"
  ];

  const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)");

  const onReady = (callback) => {
    if (document.readyState === "loading") {
      document.addEventListener("DOMContentLoaded", callback, { once: true });
    } else {
      callback();
    }
  };

  const debounce = (callback, delay) => {
    let timer;
    return () => {
      window.clearTimeout(timer);
      timer = window.setTimeout(callback, delay);
    };
  };

  /* ---- Seeded randomness: a page always gets the same doodles ------------- */

  const hashString = (text) => {
    let hash = 2166136261;
    for (let index = 0; index < text.length; index += 1) {
      hash ^= text.charCodeAt(index);
      hash = Math.imul(hash, 16777619);
    }
    return hash >>> 0;
  };

  // mulberry32
  const createRandom = (seed) => () => {
    seed = (seed + 0x6d2b79f5) | 0;
    let value = Math.imul(seed ^ (seed >>> 15), 1 | seed);
    value = (value + Math.imul(value ^ (value >>> 7), 61 | value)) ^ value;
    return ((value ^ (value >>> 14)) >>> 0) / 4294967296;
  };

  const pagePath = () => location.pathname.replace(/index\.html$/, "").replace(/\/+$/, "") || "/";

  const shuffle = (items, random) => {
    for (let index = items.length - 1; index > 0; index -= 1) {
      const swapIndex = Math.floor(random() * (index + 1));
      [items[index], items[swapIndex]] = [items[swapIndex], items[index]];
    }
    return items;
  };

  const shuffledImages = (count, random) => {
    const images = [];

    while (images.length < count) {
      images.push(...shuffle([...imageNames], random));
    }

    return images.slice(0, count);
  };

  const cssNumber = (propertyName, fallback) => {
    const value = Number.parseFloat(getComputedStyle(document.documentElement).getPropertyValue(propertyName));
    return Number.isFinite(value) ? value : fallback;
  };

  const cssLengthInPixels = (propertyName) => {
    const probe = document.createElement("div");
    probe.style.cssText = `position:absolute;visibility:hidden;width:var(${propertyName});`;
    document.body.append(probe);
    const pixels = probe.getBoundingClientRect().width;
    probe.remove();
    return pixels;
  };

  /* ---- Doodle layer -------------------------------------------------------- */

  // Anything that carries text; the doodles are placed in the gaps between these.
  const obstacleSelector = [
    "main h1", "main h2", "main h3", "main h4", "main h5", "main h6",
    "main p", "main li", "main pre", "main table", "main dl", "main blockquote",
    "main .section-desc", "main section.level3", "main .pp-note", "main .pp-tip", "main .pp-warning",
    "aside > *", "footer"
  ].join(",");

  const obstacleRects = (bodyRect) => {
    const rects = [];
    const navbar = document.querySelector("nav.navbar");

    if (navbar) {
      // fixed, so it always sits at the top of the page
      rects.push({ left: 0, top: 0, right: bodyRect.width, bottom: navbar.getBoundingClientRect().height + 24 });
    }

    document.querySelectorAll(obstacleSelector).forEach((element) => {
      const rect = element.getBoundingClientRect();

      if (rect.width > 0 && rect.height > 0) {
        rects.push({
          left: rect.left - bodyRect.left,
          top: rect.top - bodyRect.top,
          right: rect.right - bodyRect.left,
          bottom: rect.bottom - bodyRect.top
        });
      }
    });

    return rects;
  };

  const overlapFraction = (box, rects) => {
    let overlap = 0;

    for (const rect of rects) {
      const width = Math.min(box.right, rect.right) - Math.max(box.left, rect.left);
      const height = Math.min(box.bottom, rect.bottom) - Math.max(box.top, rect.top);

      if (width > 0 && height > 0) {
        overlap += width * height;
      }
    }

    return overlap / ((box.right - box.left) * (box.bottom - box.top));
  };

  let layer = null;
  let layoutSignature = "";

  const addBackgroundImages = () => {
    const body = document.body;
    const bodyRect = body.getBoundingClientRect();
    const pageWidth = Math.round(bodyRect.width);
    // the layer is absolutely positioned, so it never counts towards the body's own height
    const pageHeight = Math.ceil(body.offsetHeight);
    const signature = `${pageWidth}x${pageHeight}`;

    if (layer && signature === layoutSignature) {
      return;
    }

    const isNarrow = pageWidth < 768;
    const density = cssNumber("--pp-background-images-per-viewport", 6);
    const maximum = Math.round(cssNumber("--pp-background-images-max", 14) * (isNarrow ? 0.55 : 1));
    const viewportArea = window.innerWidth * window.innerHeight;
    const imageCount = Math.min(maximum, Math.max(0, Math.round((density * pageWidth * pageHeight) / viewportArea)));
    const random = createRandom(hashString(pagePath()));
    const images = shuffledImages(imageCount, random);
    const sizes = [cssLengthInPixels("--pp-background-image-min-size"), cssLengthInPixels("--pp-background-image-max-size")];
    const minimumSize = Math.min(...sizes);
    const maximumSize = Math.max(...sizes);
    const rects = obstacleRects(bodyRect);
    // on wide screens a doodle must sit in clear space; phones have no gutters, so some overlap is tolerated
    const tolerance = isNarrow ? 0.55 : 0.08;
    const top = 90;
    const maxRotation = 20; // degrees, either way
    // the least distance allowed between two doodles: a share of the area each would get if spread evenly
    const spacing = Math.max(200, 0.55 * Math.sqrt((pageWidth * pageHeight) / Math.max(1, imageCount)));
    const placed = [];
    const fragment = document.createDocumentFragment();

    for (let index = 0; index < imageCount; index += 1) {
      const size = minimumSize + random() * (maximumSize - minimumSize);
      const reach = size * 0.75;
      let best = null;

      // best-candidate sampling: of many random spots in clear space, take the one farthest from the
      // doodles already placed, so they spread out instead of bunching up (the same seed gives the same spots)
      for (let attempt = 0; attempt < 80; attempt += 1) {
        const x = reach + random() * Math.max(1, pageWidth - 2 * reach);
        const y = top + random() * Math.max(1, pageHeight - top - 60);
        const box = { left: x - reach, top: y - reach, right: x + reach, bottom: y + reach };
        const overlap = overlapFraction(box, rects);

        if (overlap > tolerance) {
          continue;
        }

        let nearest = Infinity;

        for (const spot of placed) {
          nearest = Math.min(nearest, Math.hypot(spot.x - x, spot.y - y));
        }

        if (nearest < spacing) {
          continue;
        }

        const score = Math.min(nearest, spacing * 3) * (1 - overlap);

        if (!best || score > best.score) {
          best = { x, y, overlap, score };
        }
      }

      const angle = (random() * 2 - 1) * maxRotation;
      const bobDuration = 14 + random() * 10;
      const bobDelay = -random() * bobDuration;

      if (best) {
        placed.push(best);
        const image = document.createElement("img");

        image.alt = "";
        image.src = new URL(images[index], scriptUrl).href;
        image.style.left = `${best.x.toFixed(1)}px`;
        image.style.top = `${best.y.toFixed(1)}px`;
        image.style.width = `${size.toFixed(1)}px`;
        image.style.setProperty("--pp-image-angle", `${angle.toFixed(1)}deg`);
        image.style.setProperty("--pp-bob-duration", `${bobDuration.toFixed(1)}s`);
        image.style.setProperty("--pp-bob-delay", `${bobDelay.toFixed(1)}s`);
        fragment.append(image);
      }
    }

    const fresh = document.createElement("div");
    const firstBuild = !layer;

    fresh.className = "pp-background-images";
    fresh.setAttribute("aria-hidden", "true");
    fresh.style.height = `${pageHeight}px`;
    fresh.append(fragment);

    if (layer) {
      layer.remove();
    }

    body.prepend(fresh);
    layer = fresh;
    layoutSignature = signature;

    // fade in once on the first build; rebuilds after a resize appear at once
    if (firstBuild && !reducedMotion.matches) {
      window.requestAnimationFrame(() => window.requestAnimationFrame(() => fresh.classList.add("is-ready")));
    } else {
      fresh.classList.add("is-ready");
    }
  };

  const scheduleBackgroundImages = debounce(addBackgroundImages, 250);

  /* ---- Small touches ------------------------------------------------------- */

  const setSearchPlaceholder = () => {
    const search = document.querySelector('input[type="search"]');

    if (search) {
      search.placeholder = "Search the seven seas…";
    }
  };

  // Pirata One's zero has an inner bar and reads like an 8, so digits in the
  // blackletter headings are set in the body face
  const wrapNumerals = () => {
    document.querySelectorAll("main h1, main h2").forEach((heading) => {
      const walker = document.createTreeWalker(heading, NodeFilter.SHOW_TEXT, {
        acceptNode: (node) =>
          /\d/.test(node.nodeValue) && !node.parentElement.closest(".anchor, .pp-num")
            ? NodeFilter.FILTER_ACCEPT
            : NodeFilter.FILTER_REJECT
      });
      const nodes = [];

      while (walker.nextNode()) {
        nodes.push(walker.currentNode);
      }

      nodes.forEach((node) => {
        const fragment = document.createDocumentFragment();

        node.nodeValue.split(/(\d[\d.]*\d|\d)/).forEach((part, index) => {
          if (index % 2 === 1) {
            const span = document.createElement("span");
            span.className = "pp-num";
            span.textContent = part;
            fragment.append(span);
          } else if (part) {
            fragment.append(part);
          }
        });

        node.replaceWith(fragment);
      });
    });
  };

  const scrollToTop = (event) => {
    event.preventDefault();
    window.scrollTo({ top: 0, behavior: reducedMotion.matches ? "auto" : "smooth" });
  };

  // an anchor-badge button on long pages, once the reader has scrolled a bit
  const addBackToTop = () => {
    const button = document.createElement("a");

    button.className = "pp-top";
    button.href = "#";
    button.title = "Back to the crow's nest";
    button.setAttribute("aria-label", "Back to the top of the page");
    button.addEventListener("click", scrollToTop);
    document.body.append(button);

    const update = () => {
      const isLong = document.documentElement.scrollHeight > window.innerHeight * 2;
      button.classList.toggle("is-visible", isLong && window.scrollY > window.innerHeight * 0.6);
    };

    window.addEventListener("scroll", update, { passive: true });
    window.addEventListener("resize", update);
    update();
  };

  // pkgdown writes "Site built with pkgdown <version>." itself, so the version stays
  // current; only the opening words are changed (left alone if pkgdown's wording differs)
  const rephraseFooter = () => {
    const note = document.querySelector(".pkgdown-footer-right");

    if (!note) {
      return;
    }

    const walker = document.createTreeWalker(note, NodeFilter.SHOW_TEXT);

    while (walker.nextNode()) {
      const node = walker.currentNode;

      if (node.nodeValue.includes("Site built with")) {
        node.nodeValue = node.nodeValue.replace("Site built with", "Hull hammered together with");
        break;
      }
    }
  };

  onReady(() => {
    setSearchPlaceholder();
    wrapNumerals();
    rephraseFooter();
    addBackToTop();
  });

  /* ---- Start-up ------------------------------------------------------------ */

  const initializePage = () => {
    addBackgroundImages();

    window.addEventListener("resize", scheduleBackgroundImages);

    // late layout changes (web fonts, expanding output) move the page height
    if (document.fonts && document.fonts.ready) {
      document.fonts.ready.then(scheduleBackgroundImages);
    }

    if ("ResizeObserver" in window) {
      new ResizeObserver(scheduleBackgroundImages).observe(document.body);
    }
  };

  if (document.readyState === "complete") {
    initializePage();
  } else {
    window.addEventListener("load", initializePage, { once: true });
  }
})();
