# Claude tools

One script that installs a video, animation and 3D toolset for Claude Code.

```sh
bash install-tools.sh
```

It needs Ubuntu 24.04 (x86-64), with Claude Code, git, Node 20+, npm, Python 3, curl and [uv](https://docs.astral.sh/uv/)
already installed. It uses `sudo` for system packages and is safe to run again. Restart Claude Code afterwards.

| Tool | What it is for | How to use it |
|---|---|---|
| [Lemo-Opuscar](https://github.com/lemomo-ai/lemo-opuscar) | Short films in 99 styles, made in code | `/lemo-opuscar:lemo-opuscar` |
| [Pixel FX](https://github.com/patch-gg/pixelfx) | Pixel art effects and sprite sheets | Ask Claude for an effect |
| [Manim](https://github.com/ManimCommunity/manim) | Maths and explainer animations | `manim` |
| [librosa](https://github.com/librosa/librosa) | Music and audio analysis | `~/claude-tools/media-venv/bin/python` |
| [VideoShotCraft](https://github.com/Vincentwei1021/video-shotcraft) | Product promo videos | Ask Claude for a promo video |
| [React Three Rapier](https://github.com/pmndrs/react-three-rapier) | 3D physics for React | Starter in `~/claude-tools/rapier-app` |
| [MCP for Blender](https://github.com/ahujasid/mcp-for-blender) | Lets Claude control Blender | Open Blender first (`blender-headless` if there is no screen) |

Notes

- The script turns off MCP for Blender's usage telemetry.
- MCP for Blender can run any code inside Blender, so save your work first.
- Each tool keeps its own licence. Check them before commercial use.

## Video, motion graphics and Power BI skills

A second script installs 16 more repositories.

```sh
bash install-video-skills.sh
```

It needs git, Node 22+, npm, Python 3, curl and uv. Run it again to update.

| Repository | What it is for |
|---|---|
| [yt-dlp](https://github.com/yt-dlp/yt-dlp) | Download video and audio you have the right to use |
| [Whisper](https://github.com/openai/whisper) | Turn speech into text and subtitles |
| [ffmpeg-skill](https://github.com/kajisho5/ffmpeg-skill), [claude-ffmpeg-skill](https://github.com/ychoi-kr/claude-ffmpeg-skill) | Cut, resize and convert video |
| [ghost-editor](https://github.com/kurbaitaev/ghost-editor) | Edit a talking video into a reel (needs a Gemini key for B-roll checks) |
| [claude-shorts](https://github.com/AgriciDaniel/claude-shorts) | Cut a long video into vertical shorts |
| [claude-animated-shorts](https://github.com/mromidev/claude-animated-shorts) | 3D cartoon story shorts |
| [HyperFrames](https://github.com/heygen-com/hyperframes) | Make videos from HTML |
| [motion-skills](https://github.com/iart-ai/motion-skills), [motion-graphics](https://github.com/Barty-Bart/motion-graphics), [Motion-graphics-skill](https://github.com/mattypark/Motion-graphics-skill) | Explainers, B-roll and motion graphics |
| [claude-animation-skills](https://github.com/artemnovitckii/claude-animation-skills) | Animated graphs, maps and explainers |
| [threejs-skills](https://github.com/CloudAI-X/threejs-skills) | 3D for the web |
| [MotionClone](https://github.com/LPengYang/MotionClone) | Downloaded only: needs an NVIDIA GPU and separate model files |
| [awesome-claude-video-skills](https://github.com/zhuyansen/awesome-claude-video-skills) | A reference list, nothing to install |
| [powerbi-claude-skills](https://github.com/lukasreese/powerbi-claude-skills) | Gather Power BI report requirements, and build report pages in PBIP projects |
