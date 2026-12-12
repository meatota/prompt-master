[中文](README.md) | [English](README.en.md)

# Prompt Master · The Twelve-Ring Photography Chain

**Decide the expression first. Then decide the light.**

One image looks great, then the series falls apart. The face changes from frame to frame. You tweak the outfit color and the background and lighting shift with it. You described the clothing in detail, and what comes out is only a rough idea of it.

I kept running into this, and eventually I realized the problem is rarely that the model isn't strong enough. Most of the time, the prompt was written in the wrong order. Before deciding what the image is supposed to say, we pile on style names, camera gear, quality words, and lighting parameters. Each item looks fine on its own, but together they have no basis, so the model has to guess. And the guesses differ from image to image, which is why the series never holds together.

The twelve-ring photography chain does something simple: it writes down, ring by ring, the order a photographer actually thinks in before pressing the shutter. Each ring answers one question and hands over one checkable deliverable. What one ring produces is exactly what the next ring needs.

This is not a collection of prompt tricks. Tricks can be picked and chosen; a process can't skip steps. Decide the light before the expression and the light has no reason. Write the outfit before the casting and you don't know whose body the clothes are on.

## The Twelve Rings

### Set the Expression

Answer what you're shooting before how you'll shoot it.

| Ring | Deliverable |
|---|---|
| 1. Expression | A one-sentence statement |
| 2. Viewer Position | Where the viewer stands |

### Set the Person

Person first, then what they wear, where they are, and what they're doing.

| Ring | Deliverable |
|---|---|
| 3. Casting | A casting card |
| 4. Scene / Outfit / Props | An element list |
| 5. Performance | A situation sentence |

### Set the Frame

Composition and lens choices aren't templates. They follow from the expression.

| Ring | Deliverable |
|---|---|
| 6. Composition | Where the eye lands first |
| 7. Lens Language | The sense of distance |

### Set the Light, Color, and Finish

Light and color are answers, not parameters.

| Ring | Deliverable |
|---|---|
| 8. Lighting | The reason for the light |
| 9. Color | A color decision |
| 10. Post-Processing | A finishing level |
| 11. Texture | Where the texture lands |
| 12. Series Narrative | The through-line of the set |

## Why the Order Matters

Every ring's decision is derived from the ring before it, so the order can't be reversed. And when an image feels off, don't tear up the whole prompt and start over. Walk back up the chain, find the ring that came loose, and fix only that one.

This method wasn't thought up at a desk. It was measured. A few results from our own testing:

- In one batch of 46 full-body images, 17 were rejected. The group that used a tight face crop as reference lost 13; the same prompts run as pure text-to-image lost only 4. Full- and half-body shots need a reference that includes the body. Tight face crops are for close-ups only.
- One brief left the outfit, scene, and lighting unspecified, and the model filled in 17 decisions on its own. Whatever you don't decide, the model decides for you — differently in every image.
- When identity and style conflict, which one wins? We tested that with 40 conflict questions. The most recent full run scored 34/40. After fixing the misses, we retested 8 of them and got 8/8. That 8/8 is a subset result, not 40/40.

What the method guarantees is order and completeness. It doesn't guarantee every image is a keeper. Drawing lots and culling frames is still part of the job; nobody gets to skip that.

## The Article

The full reasoning, a worked example, and the measured data are in the article:

[The Twelve Rings overview (English)](articles/twelve-rings-overview.en.md) · [中文版](articles/twelve-rings-overview.zh.md)

Zhihu (Chinese full text): https://zhuanlan.zhihu.com/p/2115076824690583394

X daily thread: https://x.com/meatotaai

When an image goes wrong, start with the [troubleshooting table](反查表.en.md). Find the ring that came loose and fix only that one.

## The Series

After the overview, the twelve rings get one article each: one ring a week, twelve weeks to walk the whole chain.

Each piece takes a single ring apart — the principle, the common failures, how to diagnose them, and the practical steps. Finish one piece and you can take that ring's rules back to your own images right away. No need to wait for all twelve.

## The Toolkit

A companion toolkit is in the works.

The direction is method plus tools, not tied to any single model. It will be released in this repository when it's ready. You don't need to wait for it — take the twelve rings in order and run a round yourself.

## License

The twelve-ring method and its documentation in this repository are shared under [CC BY 4.0](LICENSE-CC-BY-4.0.md). Attribution: 大肉 darou.

You may copy, redistribute, and adapt the material, including commercially, as long as you give attribution, link to the license, and indicate whether changes were made.
