---
name: hatched-ink-story
description: Make a short (30-60 s, 16:9 or 9:16) metaphorical story video in the "hatched ink night" illustration style distilled from the user's reference m2-res_720p.mp4 — flat muted fills under fine diagonal hatching, thin ink outlines, deep navy night palette with warm amber light sources (campfire, match flame, sunrise), simple symbolic motifs (one giant eye, faceless profile heads, rain, paper-cut mountains, cartoon clouds, constellations, a chain). Use when the user asks for a video "like m2", "hatched / ink / rain-and-fire style", a calm philosophical or motivational short, or says "use the hatched ink skill". Everything is free and local (PIL/numpy + ffmpeg, edge-tts), no paid APIs.
---

# Hatched Ink Story: style + template

Reference: a 41 s, 1280x720, 30 fps reference clip. Only the VISUALS were analysed (the user asked for the art); re-listen to it for the voice/music before copying pacing.

## 1. The look (style bible)

**Medium feel**: digital editorial illustration that imitates printmaking. Every surface is a FLAT fill + a layer of fine parallel diagonal hatching (≈45°, lines 1-1.5 px, spacing 5-7 px at 720p, 10-25 % opacity, slightly darker or lighter than the fill). Hatching density = shading: denser on the shadow side, none on lit highlights. No gradients on objects except soft radial GLOWS around light sources and a vertical sky gradient at dawn/dusk.

**Line**: thin uniform ink outlines (2-3 px at 720p), near-black `#1A1410` on warm scenes, pale `#DCE3F0` (white-ish) on night scenes (outline-only faces glowing on navy). Lines are clean, slightly hand-wobbly, round caps. Small "motion ticks" (3-4 short curved strokes) beside things that move or vibrate (eyebrow lifting, eye trembling).

**Palette** (sampled):
| role | hex |
|---|---|
| night base (most frames) | `#141B33` `#0E1626` |
| night mid / mountains | `#20304C` `#2C384F` `#30415E` |
| clouds (grey, hatched) | `#97928D` `#5A5F6A` |
| skin, warm scene | `#D29C75` `#AB7454` `#835D4B` |
| eye white / paper | `#F2EDE3` `#D7B395` |
| amber light (fire, iris, sun) | `#E8A33A` `#F5C04A` `#CF8A44` |
| dusk earth / mountains | `#3A291F` `#633923` `#9A6439` |
| sky at sunrise | `#E0A96C` → `#F5C04A` gradient |
| cool accent (blue iris, rain) | `#7FB2E8` `#A9C2E0` |
| plant green (bamboo) | `#6E8C4A` |
Rule: 80 % of the runtime is navy night; warm amber appears only as LIGHT (a flame, an iris, the sun) so the eye goes straight to it. The story's emotional arc = the amount of amber on screen.

**Motif library** (each is a few vector shapes):
- *The Eye*: almond white with hatching, round iris (amber or blue) with radial strokes + white catchlight, black pupil, a separate thick "eyebrow plank" (rounded rectangle with ticks). Sometimes construction lines over it (dashed circle + crosshair, like a technical drawing) → "looking closely / focusing".
- *Profile heads*: faceless-ish side profiles, pointed hood-like skull, one eye, ear as an oval, nose + lips by a single contour. Night version = outline only in pale blue with a dark navy fill; warm version = skin gradient lit from the fire. Pairs face each other (dialogue, connection); a third faded head behind = memory/others.
- *Rain*: short slanted strokes (2 px, 14-24 px long, same angle as hatching but steeper), `#A9C2E0` at 40-70 % alpha, falling fast (≈900 px/s at 720p) — present in almost every night shot.
- *Ripples*: flat ellipses on water, concentric, expanding.
- *Mountains*: 2-3 layers of triangle silhouettes, each layer a step darker, hatched; parallax.
- *Clouds*: cartoon bumpy clouds (circles union) in grey with a little "smile" arc for the inner curl, hatched, drifting slowly.
- *Small flame*: a tiny teardrop flame with a big soft radial glow (radius 8-10x the flame) in a vast dark frame = hope/persistence.
- *Campfire*: crossed logs + layered flame (yellow core, orange, red tips), glow lighting faces.
- *Match / bamboo ignition*: macro close-up on a cream background, starburst of thin rays + 4-point sparkle + wavy heat lines.
- *Constellation*: thin amber lines joining star dots on deep navy, a few twinkle crosses.
- *Lightning*: a single jagged pale-yellow line cutting across the frame (crack = conflict).
- *Chain*: the ONE semi-realistic object (rusty metal links, dark, almost 3D) = being trapped; contrast with the flat world.
- *Sunrise/sunset*: sun disk with ink outline on a gradient sky, horizon water with short horizontal amber glints; bokeh-like gold dots in the foreground at the finale.

**Composition**: one idea per frame, huge negative space, subject centred or on a third, horizon low (≈70 % down) for landscapes, extreme close-ups for the eye and the match. No text on screen (no captions in the reference).

## 2. Motion grammar
- Shot length 2.5-4 s (≈12-14 shots in 41 s). Mostly soft cuts; between scenes of the same world use cross-dissolve 6-10 frames or a match cut (eye → eye, flame → flame, small flame in mountains → small flame under stars).
- Camera: slow push-in (scale 1.00 → 1.06 over the shot) or slow lateral parallax on layered mountains/clouds (back layers move 30-50 % of front). Never fast.
- Secondary loops always on: rain falling, clouds drifting 5-15 px/s, flame flicker (scale ±6 % noise at 8-12 Hz + glow pulse), ripples expanding, stars twinkling, hatching static (it is the "paper", never boils).
- Accent animations: eyebrow plank lifts with motion ticks, eye pupil dilates, lightning appears for 4-6 frames then fades, ignition starburst pops (scale 0 → 1.15 → 1 in 0.3 s), chain links slide/strain.
- Ending: warm takeover — sun rises / sky gradient shifts navy → amber over 3-5 s, gold sparkles float up.

## 3. Story template (what the reference does)
Metaphor arc in 5 beats, ~8 s each for 40 s:
1. **Look** — extreme close-up of an eye (warm), then a profile in the cold night: the person notices their situation.
2. **Storm** — rain on water, rainy mountains and clouds, a tiny flame almost lost in the landscape: hardship, loneliness.
3. **Others / spark** — two or three profiles facing each other, a match/bamboo ignites: connection, a decision.
4. **Endure** — campfire between two faces, constellation over a lone flame, eye in the storm + lightning, the chain: the struggle is real.
5. **Dawn** — storm clouds part, sun rises over mountains, gold sparkles: the payoff.
Write the narration as short spoken lines (one line per shot, 6-12 words), present tense, second person ("You notice the rain before you notice the fire.").

### shots.json template
```json
{
  "aspect": "16:9", "fps": 30, "voice": "en-US-AndrewNeural", "rate": "-6%",
  "palette": "hatched-ink-night",
  "shots": [
    {"dur": 3.0, "scene": "eye_closeup", "warm": true, "anim": ["brow_lift", "construction_lines"], "line": "..."},
    {"dur": 3.0, "scene": "profile_night", "anim": ["push_in"], "line": "..."},
    {"dur": 3.0, "scene": "rain_water_ripples", "line": "..."},
    {"dur": 3.0, "scene": "mountains_clouds_rain", "anim": ["parallax"], "line": "..."},
    {"dur": 3.0, "scene": "mountains_clouds_rain", "flame": [0.45, 0.62], "line": "..."},
    {"dur": 3.0, "scene": "three_profiles", "line": "..."},
    {"dur": 2.5, "scene": "ignition_macro", "anim": ["starburst"], "line": "..."},
    {"dur": 3.0, "scene": "sunset_sea", "line": "..."},
    {"dur": 3.5, "scene": "two_profiles_campfire", "line": "..."},
    {"dur": 3.0, "scene": "constellation_flame", "line": "..."},
    {"dur": 3.0, "scene": "eye_storm", "anim": ["lightning"], "line": "..."},
    {"dur": 3.0, "scene": "chain", "line": "..."},
    {"dur": 5.0, "scene": "dawn_mountains", "anim": ["sky_warmup", "gold_sparkles"], "line": "..."}
  ]
}
```

## 4. How to produce it (free)
Build a small renderer in a new folder (e.g. `MMO/ink-story/`), reusing the patterns of `MMO/vox-docs/render.py` (per-frame PIL compositing piped to ffmpeg, multiprocessing per shot, edge-tts narration, numpy music/mix, loudnorm -15 LUFS):
- Draw everything as vector shapes with `ImageDraw` at 2x and downsample (anti-aliasing).
- **Hatching** = one precomputed full-frame RGBA texture of diagonal lines; for each filled shape, multiply/overlay the texture through that shape's mask (opacity per material: skin 12 %, navy 18 %, clouds 22 %). Darker shadow side: a second denser hatch through a shadow mask. Keep the texture fixed in screen space per shot.
- **Glow** = radial gradient (numpy) added in screen blend: amber `#F5C04A`, radius 8-10x flame, alpha 0.35-0.5, pulsing.
- **Rain** = particle list of slanted lines, respawn at top; draw on a separate layer with 60 % alpha.
- **Outlines** = draw the shape's polygon/ellipse outline with `width=3` after the fill+hatch.
- **Chain** = the only shaded object: draw torus links with a radial gradient + rust specks.
- Music: sparse felt-piano or warm pad in a minor key that resolves to major at the dawn beat; rain ambience (pink noise through a low-pass, -28 dB) under the night shots; a soft "whoomp" on the ignition.
- QA: 30 fps, target 35-55 s; amber pixels should be < 10 % of the frame until the dawn beat, then > 40 %.

If the user wants AI-generated stills instead (paid or free generator), use this prompt skeleton per shot:
"Flat editorial illustration, muted navy night palette, fine diagonal hatching texture over flat colour fills, thin clean ink outlines, minimal composition with large negative space, soft warm amber glow from a single light source, [SCENE], no text, 16:9"
