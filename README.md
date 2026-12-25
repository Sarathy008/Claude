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
