# Sprite editors and AI-agent tools for 2D games

Which open-source sprite tools to use when an AI agent does part of the work, usually over [MCP](https://modelcontextprotocol.io). Checked 25 December 2026.

> **Part of the Game Factory ecosystem**: see the [Game Factory Handbook](https://github.com/bilGameForge/game-factory-handbook).

## Recommendation

Use **Pixelorama with Pixelorama-MCP** as the main editor. It is the only pairing here that is open source on both sides, lets the agent and a person work on the same live canvas, and also exports sheets from the command line.

| Job | Use | Why |
|---|---|---|
| Edit and animate sprites | [Pixelorama](https://github.com/Orama-Interactive/Pixelorama) + [Pixelorama-MCP](https://github.com/abidoo22/Pixelorama-MCP) | Both MIT. The agent draws in the open editor. Exports Godot 4 SpriteFrames, GIF and sheets |
| Batch export in scripts or CI | [Pixelorama's own CLI](https://github.com/Orama-Interactive/Pixelorama-Docs/blob/master/docs/user_manual/cli.md) | `--headless`, `--spritesheet`, `--json`, frame ranges. No MCP needed |
| Agent work with no editor open | [piskel-mcp-server](https://github.com/yafeiaa/piskel-mcp-server) | Apache-2.0, Node only. Palette checks, atlases, and reads and writes Piskel and Aseprite files |
| Repair AI "pixel art" | [unfake.js](https://github.com/jenissimo/unfake.js) | MIT. Finds the true pixel grid, limits colours, hardens alpha |
| Remove backgrounds | [rembg](https://github.com/danielgatis/rembg) | MIT, runs locally. Skip it if the generator gives real transparency |
| Levels | [LDtk](https://github.com/deepnight/ldtk) + [ldtk-mcp](https://github.com/gazure/ldtk-mcp) | Both MIT. The agent edits the level file directly. The MCP server is small (7 stars) |
| Game engine | [Godot](https://github.com/godotengine/godot) + [satelliteoflove/godot-mcp](https://github.com/satelliteoflove/godot-mcp) | Both MIT. Can freeze time, send input and read game state, so an agent can test its own work |

## If you already own Aseprite

Aseprite has the strongest agent tooling, but **it is not open source**. Its [licence](https://github.com/aseprite/aseprite/blob/main/EULA.txt) lets you read the source and compile it for personal use, and forbids redistribution. That rules it out as a dependency for other people or for shared build machines. As a personal tool it is a very good choice:

- [diivi/aseprite-mcp](https://github.com/diivi/aseprite-mcp): by far the most used sprite MCP server (1,278 stars). 145 tools, snapshots, loop and foot-sliding checks.
- [asugan/aseprite-mcp-rust](https://github.com/asugan/aseprite-mcp-rust): 144 tools in one small executable, no Python. First published 14 December 2026, so little track record.

Both work on saved files and need an Aseprite install.

## Editors compared

| Editor | Licence | Agent route | Verdict |
|---|---|---|---|
| Pixelorama | MIT | MCP and CLI | **First choice** |
| LibreSprite | GPL-2.0 | Several MCP servers, none with a following | Good free editor for Aseprite users; weak agent support |
| Piskel | Apache-2.0 | piskel-mcp-server | Simple browser editor. Last tagged release was 2018, though the code is still being changed |
| Krita | GPL-3.0 | [krita-mcp](https://github.com/nanayax3/krita-mcp) | For painted backdrops, not pixel animation |
| Aseprite | Source-available, paid | Best MCP choice | Best product, but not open source |

## Hosted generators

Not open source, and they cost money. Worth a trial when you need new animation rather than editing, such as a walk cycle for a character that has only one pose.

- [PixelLab MCP](https://github.com/pixellab-code/pixellab-mcp): characters, walk and run animations, tilesets.
- [Retro Diffusion MCP](https://github.com/Retro-Diffusion/retro-diffusion-mcp): grid-aligned pixels, animation, parallax layers.

I did not confirm current prices. Check them before subscribing.

## Suggested setup

1. Generate art with transparent backgrounds, facing right, one pose per row.
2. Cut and align frames with a script. This is mechanical and repeatable, so it does not need an agent.
3. Fix individual frames in Pixelorama, by hand or through MCP.
4. Export with the Pixelorama CLI in the build.

Start with step 3 on one character before connecting anything else. Every MCP server adds tools to the agent's context, so enable only those the current task needs.

## How this was checked

- Stars, licences and last push came from the GitHub API: [data/stats.tsv](data/stats.tsv). Run `./refresh.sh` to update them.
- Features come from each project's own README or manual. **None of these tools was installed or tested for this report**, so claims about output quality are the projects' own.
- MCP servers run with your permissions, and some can execute scripts inside the editor (Pixelorama-MCP has a GDScript hook, diivi/aseprite-mcp a Lua one). Read the code or pin a version before installing.
- The ranking is a judgement based on licence, live editing, activity and scriptable export.

## Licence

[Apache License 2.0](LICENSE).
