---
name: dual-width-verify
description: Run a deterministic 1440px desktop and 390px mobile visual and DOM audit after building or modifying any web page.
---

# Dual-Width Verification Protocol (1440px & 390px)

Run this check after building or editing any page before declaring a UI task complete. Never claim a page is responsive from source code inspection alone.

## Required Checks at Both `1440x900` and `390x844`

Run this async snippet in Playwright, Puppeteer, or DevTools console on every modified route (it scrolls through the page so lazy-loaded images and below-the-fold controls are checked too):

```js
(async () => {
  const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
  const isVisible = (el) => {
    const s = getComputedStyle(el);
    if (s.display === 'none' || s.visibility === 'hidden' || parseFloat(s.opacity) === 0) return false;
    const r = el.getBoundingClientRect();
    return r.width > 0 && r.height > 0;
  };
  const checkControl = (el) => {
    const r = el.getBoundingClientRect();
    if (r.width < 20 || r.height < 20 || r.bottom <= 0 || r.top >= window.innerHeight) return false;
    const insetX = Math.min(8, r.width * 0.2);
    const insetY = Math.min(8, r.height * 0.2);
    const left = Math.max(1, r.left + insetX);
    const right = Math.min(window.innerWidth - 1, r.right - insetX);
    const top = Math.max(1, r.top + insetY);
    const bottom = Math.min(window.innerHeight - 1, r.bottom - insetY);
    if (bottom <= top || right <= left) return false;
    const cx = (left + right) / 2;
    const cy = (top + bottom) / 2;
    // Sample center + axis midpoints so pill-shaped rounded corners never false-positive.
    const points = [[cx, cy], [left, cy], [right, cy], [cx, top], [cx, bottom]];
    return points.some(([px, py]) => {
      const hit = document.elementFromPoint(px, py);
      return hit && !el.contains(hit) && !hit.contains(el);
    });
  };

  // Scroll through full page height using instant scrolling so lazy images trigger and fixed overlays are tested.
  const step = Math.max(250, Math.floor(window.innerHeight * 0.5));
  const maxScroll = Math.max(0, document.documentElement.scrollHeight - window.innerHeight);
  const positions = [0];
  for (let y = step; y < maxScroll; y += step) positions.push(y);
  if (maxScroll > 0) positions.push(maxScroll);

  const occludedSet = new Set();
  for (const y of positions) {
    window.scrollTo({ top: y, left: 0, behavior: 'instant' });
    await sleep(100);
    for (const el of document.querySelectorAll('a, button')) {
      if (isVisible(el) && checkControl(el)) {
        occludedSet.add(el.textContent?.trim().slice(0, 40) || el.tagName);
      }
    }
  }
  // Also scroll each interactive control directly to viewport center so scroll-step gaps cannot miss a blocked CTA.
  for (const el of document.querySelectorAll('a, button')) {
    if (!isVisible(el)) continue;
    el.scrollIntoView({ block: 'center', behavior: 'instant' });
    if (checkControl(el)) {
      occludedSet.add(el.textContent?.trim().slice(0, 40) || el.tagName);
    }
  }
  window.scrollTo({ top: 0, left: 0, behavior: 'instant' });

  // Wait up to 3s for visible images to settle; ignore responsive images hidden by CSS at this viewport width.
  const visibleImages = () => [...document.images].filter((img) => {
    const s = getComputedStyle(img);
    if (s.display === 'none' || s.visibility === 'hidden') return false;
    const r = img.getBoundingClientRect();
    return r.width > 0 || r.height > 0 || img.offsetParent !== null;
  });
  const deadline = Date.now() + 3000;
  while (Date.now() < deadline && visibleImages().some((img) => !img.complete)) {
    await sleep(100);
  }
  const imgs = visibleImages();
  const brokenImages = imgs.filter((img) => img.complete && img.naturalWidth === 0).map((img) => img.src);
  const unresolvedImages = imgs.filter((img) => !img.complete).map((img) => img.src);

  const overflow = Math.max(0, document.documentElement.scrollWidth - window.innerWidth);
  const h1s = [...document.querySelectorAll('h1')].map((el) => el.textContent?.trim());
  return {
    width: window.innerWidth,
    overflow,
    h1Count: h1s.length,
    brokenImages,
    unresolvedImages,
    occludedCtas: [...occludedSet],
  };
})();
```

## Pass Criteria

1. `overflow <= 1` at both `1440px` and `390px`.
2. `h1Count === 1` on every public page.
3. `brokenImages.length === 0` and `unresolvedImages.length === 0` (unresolved images must be reported as unverified, never passed).
4. `occludedCtas.length === 0` across all scroll positions (sticky bars, floating banners, and chat widgets must not partially or fully cover interactive controls).
5. Keyboard `Tab` reaches navigation, primary CTAs, and form inputs with a visible `:focus-visible` indicator; mobile drawer closes on `Escape`.

## Honest Reporting Rule

Always report which checks actually ran in a real browser and explicitly list anything that could not be verified (e.g., if no browser was available in the current environment).
