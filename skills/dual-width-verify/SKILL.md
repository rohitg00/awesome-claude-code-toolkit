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
  const step = Math.max(300, Math.floor(window.innerHeight * 0.75));
  const maxScroll = Math.max(0, document.documentElement.scrollHeight - window.innerHeight);
  const positions = [0];
  for (let y = step; y < maxScroll; y += step) positions.push(y);
  if (maxScroll > 0) positions.push(maxScroll);

  const occludedSet = new Set();
  for (const y of positions) {
    window.scrollTo(0, y);
    await sleep(150);
    for (const el of document.querySelectorAll('a, button')) {
      const r = el.getBoundingClientRect();
      if (r.width < 20 || r.height < 20 || r.bottom <= 0 || r.top >= window.innerHeight) continue;
      const top = Math.max(1, r.top + 2);
      const bottom = Math.min(window.innerHeight - 1, r.bottom - 2);
      const left = Math.max(1, r.left + 2);
      const right = Math.min(window.innerWidth - 1, r.right - 2);
      if (bottom <= top || right <= left) continue;
      const points = [
        [(left + right) / 2, (top + bottom) / 2],
        [left, top],
        [right, top],
        [left, bottom],
        [right, bottom],
      ];
      const blocked = points.some(([px, py]) => {
        const hit = document.elementFromPoint(px, py);
        return hit && !el.contains(hit) && !hit.contains(el);
      });
      if (blocked) occludedSet.add(el.textContent?.trim().slice(0, 40) || el.tagName);
    }
  }
  window.scrollTo(0, 0);

  // Wait up to 3s for visible and scrolled images to settle; never treat still-loading images as passed.
  const deadline = Date.now() + 3000;
  while (Date.now() < deadline && [...document.images].some((img) => !img.complete)) {
    await sleep(100);
  }
  const brokenImages = [...document.images]
    .filter((img) => img.complete && img.naturalWidth === 0)
    .map((img) => img.src);
  const unresolvedImages = [...document.images]
    .filter((img) => !img.complete)
    .map((img) => img.src);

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
