# Brief: Jellyprint Park for Xogot (video 3 of the 6 month agreement)

## The video

* Client: Xogot (Joseph Hill). Xogot for Mac is a native Godot editor for macOS.
* Video: **GPT-6.3 Astra builds Jellyprint Park in Xogot for Mac**, 100 percent dedicated to GPT-6.3 Astra (OpenAI, released 2026-12-11), no comparison. Confirmed by Joseph on 2026-12-11: "Do it. Also, please make a big deal of the fact that you're also using the Xogot for Mac based on the just released Godot 4.8."
* So the build must visibly use **Xogot for Mac 4.8** (the app `Xogot 4.8.app`, Godot 4.8). Log every visible moment where you use Xogot (editor tools, xo codemode, running the game, screenshots) in a `## Video moments` section of `docs/records/BUILD_NOTES.md` with the time, the tool and what it did. Note anything new in Godot 4.8 you rely on.
* Previous videos of this series: Heartwood Hollow and Critter Raft (Gemini 4 Neon). The bar is the same: a polished, cozy, product ready 3D game, short to play (5 parks of 30 to 90 seconds).
* At the end Marco publishes the game on games.xogot.com himself, on camera. You do not publish, export or share anything.

## The game

The approved idea is `docs/context/idea-196-jellyprint-park.es.md` (Spanish) with `Concepts/Jellyprint Park - concept.png`. In short: a cozy color puzzle. You are a little jelly blob hopping tile by tile across a town park plaza; hop into the red, yellow and blue paint fountains to load paint (two fountains in a row mix: yellow plus blue is green), every hop stamps your color on the tile you land on, and you complete the picture shown on the poster. Finishing it triggers a crane shot from above that reveals the picture while the animal crowd cheers, and unlocks a new playground piece. Third person perspective camera around 50 degrees behind and above the blob, trees on the horizon, never isometric. Grid movement with WASD or arrows, swipe on touch. 5 parks, pictures from 6x6 to 10x10, 3 base colors and 3 mixes, 5 stamps per load, stars for fewer hops.

## Assets (all CC0)

| Pack | Where | Use |
| :-- | :-- | :-- |
| Quaternius Ultimate Monsters | Marco drops the zip in `assets/_incoming/` | the hero is a Blob (jump among its clips); recolor by translucent material |
| Tiny Treats Pretty Park | Marco drops the zip in `assets/_incoming/` | fountains (paint fountains = the fountain with colored water), benches, lamps, hedges, trees |
| Tiny Treats Fun Playground | Marco drops the zip in `assets/_incoming/` | swings, slide, the unlockable playground pieces |
| Gobkit Free Animal Pack | already in `assets/gobkit/animals-1/` (CC0, LICENSE.txt inside) | the cheering crowd behind the hedge |

Unpack each zip from `assets/_incoming/` into `assets/<vendor>/<pack>/` (for example `assets/quaternius/ultimate-monsters/`, `assets/tinytreats/pretty-park/`, `assets/tinytreats/fun-playground/`), keep only the formats Godot imports best (glTF or GLB first, FBX only if there is no glTF), add a `LICENSE.txt` with the CC0 statement and the source URL in each folder, log them in `docs/ASSETS.md`, and never commit the zips. If a zip is missing when you start, build with what is there, write it in the report under "Missing packs", and keep going: the tiles are primitives with one material per cell anyway. Never Kenney, never another pack, never a 3D or image generator.

## Tools on this Mac

* Xogot for Mac 4.8: `/Applications/Xogot 4.8.app`, CLI `xo` at `/Applications/Xogot 4.8.app/Contents/MacOS/xo` (add it to PATH for your shell if `which xo` is empty). Use `xo --help`, `xo doctor`, `xo list` and codemode as the Xogot skill file describes. Never use the older `Xogot.app` (1.7).
* If you run inside Xogot Chat as an external agent (ACP), the Xogot editor tools are already connected; still use `xo` codemode where the skill file says it is the better tool.
* Usage: `python3 -E -P tools/usage_snapshot.py "label" --since <build start ISO local time>` (Codex edition: reads this folder's Codex sessions in `~/.codex/sessions`, exact tokens plus the account's five hour and weekly used percent).

## Records (create them in `docs/records/`)

`MEASUREMENT_LOG.md` (build start and end, wall clock, the GDD done time, time to first playable, each milestone, plan limits at start and end from the usage snapshot, interventions with the time or "none", and last the API pricing equivalent from OpenAI's official pricing page that day, labelled as not what was paid: Marco runs a flat ChatGPT plan), `USAGE_LOG.md` (written by the snapshot), `BUILD_NOTES.md` (decisions and the Video moments section), `BUILD_STATUS.md` (every test and QA gate with evidence), `PERFORMANCE.md` (frame times with a screen capture running), `AUDIO_LICENSES.md`.
