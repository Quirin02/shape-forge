# Shape Forge

A browser-based idle/incremental game where you forge shapes, combine them into bigger shapes, and prestige for permanent multipliers.

Single-file HTML5 canvas game — no build step or dependencies, just open `index.html` in a browser.

## Play

- **Click** the central circle to forge circles
- **Buy Forgers** to auto-generate circles and squares
- **Combine** shapes up the chain: 5 circles + 5 squares → triangle, 3 triangles → pentagon, 2 pentagons → hexagon, 1 hexagon + 2 pentagons + 5 triangles → star
- Each shape gives a permanent production bonus
- **Prestige** to reset and earn Shards (×1.10 production each, multiplicative)
- Spend Shards on **auto-combines**, **offline cap upgrades**, and tackle **challenges** for permanent rewards
- 30 **achievements** to unlock, each giving +1% production

## Build for itch.io

Produces `dist/shape-forge.zip` ready to upload to your itch.io project page.

```sh
# Windows
build.bat

# macOS/Linux/Git Bash
./build.sh
```

## Credits

Built as a learning project. Vibe-coded with [Claude Code](https://claude.ai/code).
