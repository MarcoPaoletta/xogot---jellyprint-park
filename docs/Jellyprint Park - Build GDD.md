# Jellyprint Park
Turn a blank plaza into a giant postcard. The player is a jelly stamp. Each short puzzle adds a ride to a little neighborhood playground.

## A turn
Start at the middle of the nearest row. Read the easel and the miniature. Pick a fountain with a shortcut to spring out and back to the launch square. This takes one hop and gives five impressions. Pick a different primary immediately to mix a fresh five. R red + Y yellow makes O orange, Y + B blue makes G green, B + R makes P purple. Order is immaterial. A repeated primary refills it. After mixing or a floor hop the next dip starts a fresh recipe.

One direction moves one unit without diagonals or wrap. A jump in place prints the current square. Reject out-of-bounds attempts for free. Wind up for 40 ms, follow a roughly 0.6 m arc, stretch at takeoff and spread on impact. A wet pluck and droplets mark a new stamp. Spend one impression only when the tile changes color. Empty travel is safe. Dots are waxed background. Matched squares also seal so crossing them cannot undo progress. Wrong paint remains until overprinted. Small inset guides show desired ink. Count exactly matched picture cells. No lives or timer. Aim for 30–90 seconds per park.

## Postcards
Rows from far to near, left to right. Three and two stars at or below the listed hops, one for finishing. Save best stars locally and reveal the corresponding piece permanently.

### Sun · 6 · 38 / 58 · swings
~~~
..YY..
.YYYY.
YYYYYY
YYYYYY
.YYYY.
..YY..
~~~
### Fish · 7 · 50 / 76 · slide
~~~
...BB..
..BBBB.
BYYBYYB
BBYYYYY
BYYBYYB
..BBBB.
...BB..
~~~
### Flower · 8 · 60 / 90 · seesaw
~~~
...RR...
..RRRR..
.RROORR.
.RROORR.
..RRRR..
.G.GG.G.
..GGGG..
...GG...
~~~
### Heart · 9 · 82 / 110 · climbing frame
~~~
.PP...PP.
PRRP.PRRP
PRRRPRRRP
PRRRRRRRP
.PRRRRRP.
..PRRRP..
...PRP...
....P....
.........
~~~
### Fox · 10 · 123 / 165 · carousel
~~~
O........O
OO......OO
OPO....OPO
OOOOOOOOOO
OYYOOOOYYO
OYPYYYYPYO
.OYYYYYYO.
..OOPPOO..
...OYYO...
....OO....
~~~

## Stage and interaction
Perspective chase from above and behind, about 50 degrees down. Damp the tracking and keep a solid grove behind the hedge. Lift to near vertical on the final print, hide the HUD, bounce the crowd, sound a cadence, show stars and offer next or replay. Bright diffuse fill, soft directional shadows, candy highlights and warm paving. Use original soft struck tones. Boot muted. M toggles audio.

Title opens play, park chooser or settings. Pause offers resume, retry, settings and home. Results lead back to selection after the fox. WASD or arrows, Space, 1/2/3 and Escape. Controller D-pad, A, X/Y/B and Start. Click or tap color pads. Swipe a direction or drag with mouse, tap for a stationary bounce. Provide a touch pause target. Keep play accessible without relying on audio.

## Assembly and verification
Save separate scenes for Jelly, Tile, grids, Fountain, Poster, Crowd, each ride, landscaping and furniture, HUD, CameraRig, five parks and Main. Each park instances the common stage and its grid. Mount everything at boot. Target 60 fps at 1920 × 1080 with capture, 16.67 ms frame budget, inspect p99 and spikes above 50 ms.

1. Stage and a playable Sun. T1 boot muted and title. T2 single hop, limits and stationary bounce. T3 all primaries, five prints and dry travel. T4 all recipes and reset. T5 overprint and sealing.
2. Five parks, menus and show. T6 all five exact boards. T7 reveal, cheering and rewards. T8 stars, replay and persistence. T9 pause, settings, mute and home. T10 mouse, pad and swipe parity.
3. Capture and polish. T11 three full campaigns including keyboard and emulated touch, inspect images against concept and review errors. T12 captured frame distribution and load audit.

Done requires all tests and visual gates, documented evidence, timing and licensing, clean committed source pushed to main. Marco handles publication.

## Playtest revisions

The smallest verified reference routes used 29, 46, 50, 79 and 119 hops. The Heart and Fox budgets above incorporate this test. The early 75 and 110 goals were too tight for these routes. The sun has a single yellow fill with decorative rays. Decorative accents emerge after 55% completion, subject to their underlying tile being complete. Blank cells always stay cream. Two miniature rides preview the first prizes. The crane moves over 2.1 seconds, then holds until 3.95 seconds. The mounted scenes avoid loading new parks during that transition.

Out of scope are procedural levels, a level editor, monetization, online scores and publication. Three missing packs are covered by [native scene substitutes](ASSETS.md).

## Version 2

Dry jelly and the empty ink indicator are white. Each stamp fades the body toward white over 150 ms while the actual paint remains fully saturated. Walking on sealed or background tiles and stamping the same ink twice cost hops only. A correction uses one impression. Show every mix used by the picture, stacked at lower right. Use the same picture accents for the board and both previews. Omit the fox whiskers. Ping-pong the opening 1.35 seconds of each spectator clip to keep the crowd behind the hedge.
