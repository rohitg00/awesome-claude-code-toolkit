---
name: saas-pricing-to-signup
description: Build a SaaS pricing page with billing toggle or volume slider that reliably preserves plan, interval, and usage selection across navigation into signup and page reloads.
---

# SaaS Pricing-to-Signup Flow

Use this skill when building or fixing a SaaS pricing page and its handoff to signup or checkout.

## The Bug Almost Every AI Pricing Page Ships

AI coding agents routinely build a working billing toggle or usage slider on `/pricing`, then wire the CTA button to a static `href="/signup"` or `#`. The moment a user clicks "Start with Annual / 5,000 units", `/signup` resets to Monthly / starter tier.

## Required Contract

1. **Single source of truth for pricing**:
   - Read tiers, intervals, and usage prices from one shared data object or the repository's existing billing config. Never duplicate hardcoded numbers across cards, FAQs, and signup summaries.
   - Ask before inventing real prices if none exist in the repo.
2. **Explicit URL state handoff**:
   - Encode the selected state in the URL query string: `?plan=<slug>&interval=<month|year>&volume=<number>`.
   - Update CTA `href`s dynamically whenever the slider or billing toggle changes (do not rely solely on `localStorage` or ephemeral React state).
   - Keep the URL synchronized via `history.replaceState` so refreshing `/pricing` or pressing Back from `/signup` preserves the exact selection.
3. **Signup page receipt**:
   - Parse `plan`, `interval`, and `volume` on `/signup`, validate against allowed tiers (fallback safely on unknown values), and display a clear summary of the exact selected tier and total price beside the form.
4. **Mobile tap-target check (`390x844`)**:
   - Ensure sticky footers, floating chat/demo buttons, or range slider thumbs never occlude the primary plan CTA button at `390px` width.
   - Minimum tap target height: `44px`.

## Verification Checklist

- Switch Monthly -> Yearly and move the volume slider to two different tiers.
- Click the tier CTA, verify URL params and displayed price on `/signup`, reload `/signup`, then hit browser Back and confirm `/pricing` still reflects the chosen tier.
- Verify `document.documentElement.scrollWidth <= window.innerWidth + 1` at `1440px` and `390px`.
