# 🤯 Make Viral 3D Animated Shorts With ONE Prompt. Free. No AI Video Generator.

<p align="center"><img src="assets/demo.gif" width="270" alt="3D animated short demo"></p>
<p align="center"><a href="assets/demo.mp4">▶ Watch the full-quality demo</a></p>

> You type: *"Make a short about the bridge that fell for a song."*
> Claude writes the script, builds the 3D world, animates the camera, mixes the sound, and renders a **vertical short ready for TikTok / Reels / Shorts**.

**No Sora. No Runway. No Midjourney. No subscription. No API key.** Everything renders on your own PC.

## 🔥 Why this blows up
- 🎬 **Real 3D**: painted world, lens blur, gliding camera, ink outlines, not a slideshow
- 🗣️ **Voice, SFX and music** synthesized for you, ducked and loudness-matched
- ⚡ **One sentence in, 55-70 s vertical video out**
- 💸 **$0**: Remotion + three.js + ffmpeg, all open source
- 🧠 Built as a [Claude Code](https://claude.com/claude-code) skill, so Claude follows the whole pipeline (topic → script → voice → shot plan → stills → render) and checks its own frames

## 🚀 Install in 30 seconds

```bash
git clone https://github.com/khoa9894/claude-3d-shorts
cd claude-3d-shorts && ./install.sh
```

Then open Claude Code and say:

> *Use the cartoon short skill and make a short about …*

**You need:** Node, Python 3, ffmpeg, and [Remotion](https://www.remotion.dev/) with `@remotion/three`.

## 📦 What's inside

| Path | What it is |
|---|---|
| `SKILL.md` | The full pipeline, every rule, every fix, and the final look values |
| `templates/bridge/` | Complete source of a finished short: world, characters, ink, lens blur, grade, camera |
| `templates/audio/` | Synthesized SFX, march music, the mix with ducking and loudness |
| `templates/scripts/` | Stills, side-by-side sheets, shot merge and frame-by-frame QA helpers |
| `references/` | Style bible and seven measured reports (motion, depth, textures, characters, lighting, outlines, grade) |

## 💡 Tips
- Set `REMOTION_TMP` to a folder on a big drive. Every bundle copies `public/` (~1.3 GB).
- Story, characters and voice should always be your own. Use the references for the look, not the content.

## ⭐ Like it?
Star the repo, it's how other people find it.

## Credits and license
This is a repackaged copy of the free skill **"Claude Animated Shorts" by Mr omi** (MIT). The original copyright notice is kept in [LICENSE](LICENSE), and all credit for the skill itself goes to the original author. The original's reference frames and contact sheets of third-party shorts are not included here.
Demo clip: made by the repo owner.

MIT.
