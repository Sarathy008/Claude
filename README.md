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

## Power BI plugins and the borghei skills library

A third script installs these. It needs Claude Code, git, uv, curl and Python 3.

```sh
bash install-powerbi-skills.sh
```

| Source | What it is for |
|---|---|
| [power-bi-agentic-development](https://github.com/data-goblin/power-bi-agentic-development) | 14 plugins for reports, semantic models, DAX, PBIP projects and Fabric |
| [Proxuma powerbi-claude-skills](https://github.com/Proxuma/powerbi-claude-skills) | Ask questions of your Power BI data and get HTML reports. Commands: `/powerbi`, `/powerbireport`, `/powerbidashboard`, `/powerbireportQBR`, `/projectreport` |
| [power-bi-visualization-expert](https://github.com/davila7/claude-code-templates/blob/main/cli-tool/components/agents/expert-advisors/power-bi-visualization-expert.md) | An agent that advises on report design |
| [borghei Claude-Skills](https://github.com/borghei/Claude-Skills) | 400+ business skills in 21 sets. Project management, data analytics, finance, business operations and documents are on; the rest are installed but off |

Notes

- Proxuma needs a Microsoft sign-in before it can read data. The script prints the command. Read its data protection limits first.
- Turn on another borghei set with `claude plugin enable legal-skills@claude-code-skills`.
- borghei Claude-Skills is under MIT with the Commons Clause, which restricts selling it, including paid services based mainly on it.

## Game art tools

A fourth script installs these. It only needs git.

```sh
bash install-game-skills.sh
```

| Repository | What it is for |
|---|---|
| [Game Assets Enhancer](https://github.com/adamlyttleapps/claude-skill-game-assets-enhancer) | A skill that improves a game's art, depth and polish. Making new images needs a paid fal.ai key |
| [LYGIA](https://github.com/patriciogonzalezvivo/lygia) | A library of shader functions for lighting, colour and effects |
| [GTAV-Claude-MCP](https://github.com/TabbedScamper/GTAV-CLAUDE-MCP) | Downloaded only: needs GTA V story mode on a Windows PC. It changes the running game's memory, so antivirus may flag it, and it must never be used in GTA Online |
| [MCP for Blender](https://github.com/ahujasid/mcp-for-blender) | Already installed by `install-tools.sh` |

Notes

- LYGIA is free for noncommercial use. Commercial use needs its [paid or sponsor licence](https://lygia.xyz/license), except for the functions marked MIT in their own file.
