# AI Video Skills for Claude Code

Two free [Claude Code](https://claude.com/claude-code) skills that turn one sentence into a short story video.
No paid video generator, no API keys. Everything renders on your own machine.

| Skill | Look | Stack | Output |
|---|---|---|---|
| [`cartoon-3d-short`](skills/cartoon-3d-short) | 2D cartoon characters in a colourful painted 3D world, ink outlines, lens blur, gliding camera | Remotion + three.js, synthesized SFX and music | 55-70 s vertical short |
| [`hatched-ink-story`](skills/hatched-ink-story) | Flat fills under fine diagonal hatching, deep navy night with warm amber light | Python (PIL, numpy) + ffmpeg + edge-tts | 30-60 s, 16:9 or 9:16 |

## Install

```bash
git clone https://github.com/<your-username>/ai-video-skills
cd ai-video-skills && ./install.sh
```

Then in Claude Code:

- *"Use the cartoon short skill and make a short about the 1831 Broughton bridge."*
- *"Use the hatched ink skill and make a calm 40 s video about starting over."*

## Requirements
- Node, Python 3, ffmpeg
- `cartoon-3d-short`: [Remotion](https://www.remotion.dev/) with `@remotion/three`
- `hatched-ink-story`: `pip install pillow numpy edge-tts`

## Credits and license
- `cartoon-3d-short` is based on the free skill "Claude Animated Shorts" by **Mr omi** (MIT, copyright notice kept in [LICENSE](LICENSE)).
  The original's reference frames and contact sheets of third-party shorts are not included here; see the original for them.
- Story, characters and voice should always be your own. Use the references for the look, not the content.

Code and docs: MIT.
