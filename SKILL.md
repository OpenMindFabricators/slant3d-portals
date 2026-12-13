---
name: slant3d-portals
description: Sell 3D prints on Slant 3D Portals — listings, pricing, copy, links, promo.
version: 1.1.0
metadata:
  hermes:
    tags: [3d-printing, ecommerce, portals, slant3d, print-on-demand, marketplace]
    category: ecommerce
---

# Slant 3D Portals — Seller Workflow

Help the user open, stock, price, copywrite, and promote a **Portals** storefront (Slant 3D print-on-demand). Portals is free; production is deducted from each sale; seller keeps the margin. Slant prints, packs, ships, and handles support.

## When to Use

- User mentions Portals, teleportpod.com/portals, Slant 3D selling, or "print on demand 3D"
- Creating/improving product listings (title, description, price, photos)
- Pricing strategy, margin math, promo copy, QR/share links
- Choosing models, materials, hardware bundles, or niches
- Researching live listings / competitor portals
- License/attribution checks before listing third-party STLs

Not this skill: raw manufacturing API integration, Teleport Shopify/Etsy connectors as the primary flow, or operating a personal print farm.

## Official entry points

| What | URL |
|------|-----|
| Marketing page | https://www.slant3d.com/portals |
| Open / manage Portals | https://teleportpod.com/portals |
| Explore marketplace | https://teleportpod.com/portals/explore |
| Seller tips blog | https://www.slantpod.com/ |
| Print farm API (advanced) | https://slant3dapi.com/documentation/introduction |

Link shapes:

- Product: `https://teleportpod.com/portal/<portal-uuid>?item=<id>&template=minimal`
- Profile: `https://teleportpod.com/portals/profile/<profile-uuid>`

## Platform facts (verify if UI changed)

- **Cost to list:** free — no subscription, no listing fees, no MOQ
- **Seller pays:** production (print + pack + ship + hosting, shown after upload) out of each sale
- **Seller keeps:** retail minus production
- **Fulfillment:** Slant farms; typical ship under ~36 hours
- **Shipping:** worldwide
- **Upload:** STL (and other supported 3D files); instant production quote
- **Extras:** materials/colors; hardware bundles from catalog; QR + share link; Explore discovery
- **No need for** Shopify/Etsy for a basic Portal

Always prefer live UI quotes over memorized material prices.

## Core seller loop

```
idea / model → rights check → upload STL → read production cost C
→ set retail P → buyer-facing title + description → photos
→ publish → share link / QR → iterate on winners
```

### 1. Account and first Portal

1. https://teleportpod.com/portals → Sign up / Sign in
2. New product / plus
3. Upload model → wait for production quote **C**
4. Title, description, photos, retail **P**
5. Publish → copy share link and QR

If this environment cannot log in, give browser steps; drive UI with browser tools only when the user has a session and asked you to.

### 2. Model sourcing and rights (do not skip)

Before listing, confirm the user may **commercially sell** physical prints.

| Source | Check |
|--------|--------|
| Own CAD | OK if they own IP |
| Commissioned designer | Written commercial license |
| Printables / MakerWorld / Thingiverse / Cults | License must allow commercial physical sales |
| Remixes of branded products | Trademark risk — careful "compatible with" wording; no logo/IP theft |

**Common OK-with-attribution:** BSD, MIT, CC0, CC-BY (keep attribution).  
**Usually NOT OK to sell:** CC-BY-NC, many "personal use only" repo licenses, pure counterfeits.

If unclear: stop and say so. Do not help list clearly non-commercial or infringing designs.

Include designer name, source URL, license name, and required notice text in the listing (footer is fine).

### 3. Listing voice: buyer first

End buyers do **not** care about slicer settings, supports, infill, or filament grams.

Lead with:

- Problem solved (lost dice, missing part, messy desk…)
- What arrives and how it’s used
- Fitment / compatibility
- What’s included / not included

Put manufacturing/license/fulfillment **below** the buy pitch (or in a short footer).

**Title pattern:** `[What it is] — [who/use] [key benefit]`

Good: `Spiral Stone Dice Tower — RPG Dice Roller with Catch Tray`  
Bad: `Dice Tower single piece no supports 10% infill STL`

**Description skeleton:**

```text
[One sentence: problem → solution.]

What you get
• ...

Great for
• ...

Fit / size
• ...

Not included
• ...

[Optional: how to use in 2–4 short steps]

Photos show a real printed unit.

Design credit
[Designer], [source URL], [license].
[Required license notice if any.]

Printed, packed, and shipped by Slant 3D (Portals).
```

**Photos (buyer brain):**

1. Hero on a real-use surface  
2. In use / action  
3. Result state (e.g. dice in tray)  
4. Scale (next to known object)  
5. Detail / texture  
6. Optional lifestyle  

Prefer the seller’s own photos over repo gallery shots. No “look, zero supports” maker flex shots as the hero.

### 4. Pricing

After upload, production cost `C` is known.

```
P = retail
margin $ = P - C
margin % of retail = (P - C) / P
markup on cost = (P - C) / C
```

Use the terminal/calculator for money math — do not mental-math.

Starting tiers (after C is known):

| Goal | Approach |
|------|----------|
| Validate | P ≈ C × 1.35–1.5 |
| Standard | P ≈ C × 1.6–1.9 |
| Gift / centerpiece | P ≈ C × 2.0–2.3 or match Explore comps |

Also:

1. Peek Explore comps for similar products  
2. Round to .99 only if margin still holds  
3. Heavy/large parts → C rises fast; don’t race to the bottom  
4. Offer 2–3 price options when helpful  

Message shape:

```text
Production (Portals): $C
Suggested retail: $P → margin $M (M% of retail)
Rationale: ...
Comps: ...
```

### 5. Share kit (after publish)

Produce:

1. Canonical portal URL  
2. One-sentence pitch (buyer language)  
3. Captions: TikTok / IG / X / Reddit (rules-aware)  
4. QR reminder (Portals can generate)  
5. Bio / Linktree line  

Tactics: niche communities, 5–10 short demo videos, boost winners, kill losers (zero listing cost).

### 6. Research live Portals

1. https://teleportpod.com/portals/explore  
2. Note price, title pattern, photo style  
3. Profile pages for multi-SKU sellers  
4. Summarize patterns; never copy unique text/images  

### 7. Agent procedure by ask

| User ask | Do this |
|----------|---------|
| Start on Portals | Loop → rights → signup link → ask STL/niche |
| Write listing | Facts → buyer title options → full description → photo order → price only if C known |
| What to charge? | Need C + comps → 2–3 prices with margins |
| Promo / captions | Need live link + audience |
| OK to sell this model? | License review; block NC/infringing |
| Product ideas | Niche interview → Explore → ideas |
| Audit my portal | Fetch URL → critique → concrete edits |

### 8. Tools

- `web_extract` / browser — Explore, product pages, licenses, slantpod tips  
- `vision_analyze` — user product photos / draft screenshots  
- Terminal — margin math  
- Image gen — mock creatives only if asked; prefer real product shots for listings  

## Pitfalls

- Listing without commercial rights  
- Pricing at or below C  
- Maker-centric copy (supports, infill, filament) as the hero message  
- Vague titles with no use case  
- Renders only, no scale  
- Promising materials/colors the quote didn’t offer  
- Confusing Portals (D2C link) with Teleport (shop connectors) or the developer API  
- Implying the seller prints at home  

## Verification

Done when the user has:

1. Live portal URL that loads  
2. C and P with positive margin  
3. Buyer-facing title + description  
4. Photo plan or uploaded images  
5. Attribution/license footer when required  
6. Share kit (link + at least one caption)  

## Related

- Batch quotes: https://www.slant3d.com/quoter  
- API: https://slant3dapi.com/  
- Teleport (Etsy/Shopify): https://teleportpod.com/  
