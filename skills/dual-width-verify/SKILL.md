---
name: dual-width-verify
description: Run a deterministic 1440px desktop and 390px mobile visual and DOM audit after building or modifying any web page.
---

# Dual-Width Verification Protocol (1440px & 390px)

Run this check after building or editing any page before declaring a UI task complete. Never claim a page is responsive from source code inspection alone.

## Required Checks at Both `1440x900` and `390x844`

Run this snippet in Playwright, Puppeteer, or DevTools console on every modified route:

```js
(() => {
  const overflow = Math.max(0, document.documentElement.scrollWidth - window.innerWidth);
  const h1s = [...document.querySelectorAll('h1')].map((el) => el.textContent?.trim());
  const brokenImages = [...document.images]
    .filter((img) => img.complete && img.naturalWidth === 0)
    .map((img) => img.src);
  const occludedCtas = [...document.querySelectorAll('a, button')]
    .filter((el) => {
      const r = el.getBoundingClientRect();
      if (r.width < 20 || r.height < 20 || r.bottom < 0 || r.top > window.innerHeight) return false;
      const hit = document.elementFromPoint(r.left + r.width / 2, r.top + r.height / 2);
      return hit && !el.contains(hit) && !hit.contains(el);
    })
    .map((el) => el.textContent?.trim().slice(0, 40));
  return { width: window.innerWidth, overflow, h1Count: h1s.length, brokenImages, occludedCtas };
})();
```

## Pass Criteria

1. `overflow <= 1` at both `1440px` and `390px`.
2. `h1Count === 1` on every public page.
3. `brokenImages.length === 0`.
4. `occludedCtas.length === 0` (sticky bars, floating banners, and chat widgets must not cover interactive controls).
5. Keyboard `Tab` reaches navigation, primary CTAs, and form inputs with a visible `:focus-visible` indicator; mobile drawer closes on `Escape`.

## Honest Reporting Rule

Always report which checks actually ran in a real browser and explicitly list anything that could not be verified (e.g., if no browser was available in the current environment).
