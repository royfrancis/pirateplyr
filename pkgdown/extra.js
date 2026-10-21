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

  const shuffle = (items) => {
    for (let index = items.length - 1; index > 0; index -= 1) {
      const swapIndex = Math.floor(Math.random() * (index + 1));
      [items[index], items[swapIndex]] = [items[swapIndex], items[index]];
    }
    return items;
  };

  const shuffledImages = (count) => {
    const images = [];

    while (images.length < count) {
      images.push(...shuffle([...imageNames]));
    }

    return images.slice(0, count);
  };

  const cssLengthInPixels = (propertyName) => {
    const probe = document.createElement("div");
    probe.style.cssText = `position:absolute;visibility:hidden;width:var(${propertyName});`;
    document.body.append(probe);
    const pixels = probe.getBoundingClientRect().width;
    probe.remove();
    return pixels;
  };

  const moveHomeLogoToSidebar = () => {
    const logo = document.querySelector(".template-home .pirateplyr-logo");
    const links = document.querySelector(".template-home aside.col-md-3 .links");

    if (logo && links) {
      links.before(logo);
    }
  };

  const addBackgroundImages = () => {
    const pageWidth = document.documentElement.clientWidth;
    const pageHeight = Math.max(document.body.scrollHeight, document.documentElement.scrollHeight);
    const configuredDensity = Number.parseFloat(
      getComputedStyle(document.documentElement).getPropertyValue("--pp-background-images-per-viewport")
    );
    const viewportArea = window.innerWidth * window.innerHeight;
    const pageArea = pageWidth * pageHeight;
    const imageCount = Number.isFinite(configuredDensity)
      ? Math.max(0, Math.round(configuredDensity * pageArea / viewportArea))
      : imageNames.length;
    const proportionalColumns = Math.ceil(Math.sqrt((imageCount * pageWidth) / pageHeight));
    const columns = Math.max(1, Math.min(Math.ceil(pageWidth / 320), proportionalColumns));
    const rows = Math.ceil(imageCount / columns);
    const cells = shuffle(Array.from({ length: columns * rows }, (_, index) => index)).slice(0, imageCount);
    const images = shuffledImages(imageCount);
    const configuredSizes = [
      cssLengthInPixels("--pp-background-image-min-size"),
      cssLengthInPixels("--pp-background-image-max-size")
    ];
    const minimumImageSize = Math.min(...configuredSizes);
    const maximumImageSize = Math.max(...configuredSizes);
    const layer = document.createElement("div");

    layer.className = "pp-background-images";
    layer.setAttribute("aria-hidden", "true");
    layer.style.height = `${pageHeight}px`;

    for (let index = 0; index < imageCount; index += 1) {
      const cell = cells[index];
      const column = cell % columns;
      const row = Math.floor(cell / columns);
      const image = document.createElement("img");

      image.alt = "";
      image.src = new URL(images[index], scriptUrl).href;
      image.style.left = `${((column + 0.2 + Math.random() * 0.6) / columns) * 100}%`;
      image.style.top = `${((row + 0.2 + Math.random() * 0.6) / rows) * 100}%`;
      image.style.width = `${minimumImageSize + Math.random() * (maximumImageSize - minimumImageSize)}px`;
      image.style.setProperty("--pp-image-angle", `${(Math.random() * 120 - 60).toFixed(1)}deg`);
      layer.append(image);
    }

    document.body.prepend(layer);
  };

  const initializePage = () => {
    moveHomeLogoToSidebar();
    addBackgroundImages();
  };

  if (document.readyState === "complete") {
    initializePage();
  } else {
    window.addEventListener("load", initializePage, { once: true });
  }
})();