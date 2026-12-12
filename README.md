# Jellyprint Park

Hop across a town square as a little jelly stamp. Dip into a fountain, mix two colors and fill in the postcard. Each finished picture brings a playground ride to life.

![A smiling sun in the plaza](docs/records/evidence/reveal-Sun.png)

## Play

Open this folder in [Xogot for Mac](https://xogot.com/) with Godot 4.8. Run the project or open [Main](scenes/Main.tscn) and run that scene. All five parks are available in Choose park. Play continues at the first unfinished postcard. Best stars persist locally.

|Action|Keyboard|Controller|Mouse or touch|
|---|---|---|---|
|Hop one tile|Arrows or WASD|D-pad|Drag or swipe|
|Red, yellow, blue|1, 2, 3|X, Y, B|Tap a fountain or numbered circle|
|Bounce in place|Space or Enter|A|Tap the plaza|
|Pause or return|Escape or P|Start|Pause icon or menu button|
|Sound|M|Settings|Settings|

A fountain trip returns you to your square. Make two trips in a row to mix red and yellow for orange, yellow and blue for green, or blue and red for purple. Each load paints five tiles. The jelly starts white and fades back to white as you use paint. A colored dot marks the desired ink. Wrong stamps keep their dot. Correct stamps lock in, and blank background tiles stay clean. Only a color change uses paint. Crossing a finished or blank tile and repeating the same stamp are free. Hop count includes dips. There is no time limit.

## Inside the project

The [build design](docs/Jellyprint%20Park%20-%20Build%20GDD.md) translates the [approved idea](docs/context/idea-196-jellyprint-park.es.md) and concept art into five grids. The available models were measured first. The design specifies timed hops and score thresholds, ties the game rules to twelve tests, and limits the scope to five postcards. The [asset inventory](docs/ASSETS.md) describes substitutions. The [field notes](docs/records/BUILD_NOTES.md) explain the changes prompted by playtests and 1080p screenshots.

Main mounts the five parks up front. Each combines a Park scene, a scaled grid of Tile instances and picture accents. Garden contains hidden source props and visible MultiMesh batches. Rebuild the batches after editing the source layout. The easel and HUD share the same picture details. All required color mixes appear together at the lower right. The HUD draws in a 1920 × 1080 viewport. Runtime logic lives in [game.gd](scripts/game.gd) and [hud.gd](scripts/hud.gd).

See [test results](docs/records/BUILD_STATUS.md), [frame timing](docs/records/PERFORMANCE.md), [license](LICENSE) and [asset notices](THIRD_PARTY_NOTICES.md).
