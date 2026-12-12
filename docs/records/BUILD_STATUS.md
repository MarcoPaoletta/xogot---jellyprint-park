# Jellyprint Park verification

## Version 2

[Ink and preview checks](evidence/v2-checks.md) cover all five park starts and a partial Fox route. Player scores were preserved. The debugger reported zero warnings and errors. Timing data below belongs to Version 1.

## Version 1

Tests use the local Xogot editor and the embedded Godot 4.8 game at 1920 × 1080. [Input logs](evidence/checks.md) contain results from separate xo game eval sessions. [Replay instructions](../../tools/qa/README.md) describe the harness. All movement routes use viewport input events. They never set board progress or move the hero directly.

|Test|Check and observed evidence|
|---|---|
|T1|Title opens muted. The first live Enter, dip and five arrows or bounces produced five yellow squares. [Menu](evidence/main-menu.png) · [early playable](evidence/playable.png)|
|T2|Start at (3,5) on Sun. Down did nothing. Space stamped in place. Five left requests stopped at x=0 with no charge for rejected moves. See qa and audit.|
|T3|Red, yellow and blue were loaded from numbered keys. Five loaded landings depleted the meter. A sixth moved dry. See qa and the initial route.|
|T4|Both orders of each pair yielded orange, purple and green respectively for RY, RB and YB. Same-color recharge and an intervening floor stamp reset the chain. See qa.|
|T5|On Sun index 33, red stayed wrong, yellow corrected it and subsequent blue left the seal intact. See qa.|
|T6|All 330 tile transforms fit their boards. Completed ink arrays matched every cell of the GDD targets. See audit and campaign logs.|
|T7|Each victory entered the crane sequence, enabled its ride and reached results. The overhead captures below show confetti and spectators. [Results](evidence/results.png)|
|T8|Three-star records survived a project restart. Lower-star and replay checks are in extra.|
|T9|Pause, resume, retry, home, settings and both mute states exercised. [Pause](evidence/paused.png) · [settings](evidence/settings.png) · [selection](evidence/choose.png)|
|T10|Mouse drag and click, virtual D-pad and buttons, key events, and screen-touch pairs tested. No physical controller or mobile device was used.|
|T11|See campaign results, screen review and debugger summary below. Automated routes measure correctness. Human comfort and puzzle difficulty remain for Marco to judge.|
|T12|[Recorded frame timings](PERFORMANCE.md) give the measured distribution and departures from 16.67 ms.|

## Route review

|Park|Size|Matched cells|Hops|Three-star limit|Game view|Crane|
|---|---|---|---|---|---|---|
|Sun|6 × 6|24|29|38|[Sun](evidence/playing-Sun.png)|[Reveal](evidence/reveal-Sun.png)|
|Fish|7 × 7|33|46|50|[Fish](evidence/playing-Fish.png)|[Reveal](evidence/reveal-Fish.png)|
|Flower|8 × 8|32|50|60|[Flower](evidence/playing-Flower.png)|[Reveal](evidence/reveal-Flower.png)|
|Heart|9 × 9|46|79|82|[Heart](evidence/playing-Heart.png)|[Reveal](evidence/reveal-Heart.png)|
|Fox|10 × 10|62|119|123|[Fox](evidence/playing-Fox.png)|[Reveal](evidence/reveal-Fox.png)|

## Visual and gameplay review

|Gate|Finding|
|---|---|
|1. Naming|Work stayed on main without a release tag.|
|2. Loading|All five stage trees are in Main. The ready pass visits each. No gameplay scene loads. Score updates write a small local config on completion. See timing report.|
|3. Recording|See the full route measurement and shorter Fox samples.|
|4. Movement|Jelly idles, squashes and lands with drops. Four spectators play their clips and bob. [Jump](evidence/sun-hop.png)|
|5. Boundaries|Five board pitches from 0.8 to 1.333 m checked. Only the board is walkable. Square coordinates reject movement beyond all four sides. Decorative objects are outside that space. A fountain trip is a fixed arc.|
|6. Dialogue|No dialogue cameras. All five victory cameras reviewed above.|
|7. Readable interactions|Three animated colored wells correspond to the three numbered controls. There are no other pickups.|
|8. Clarity|Reviewed the native 1080p viewport, target dots, counters, masks and three menu states. Viewport stretch preserves the design aspect. No depth blur.|
|9. Camera|Damped perspective framing at 45.75 degrees, then an eased lift. No free-look or spin control. The grid fits during play.|
|10. Poses|No bind poses visible in the campaign captures. Animals face the board and tilt toward the crane. At the top of a cheer ears can reach the top crop.|
|11. Dressing|Compared the [first stage](evidence/stage.png) and final captures with the supplied concept. Added fencing, foliage, daisy banks, glossy paint, rim highlights and expressive picture accents.|
|12. Atmosphere|Each park has its own key and fill tint and a different mural. The shared garden changes as rides unlock.|
|13. Equipment|No carried props. The body changes color with the load. The meter indicates dry travel even when the idle jelly returns to blue.|

The concept is an illustration. The current build uses a smaller one-color tutorial design, native geometry in place of the absent packs and a Hippo in place of the bear. The physical poster shows the paint grid. The extra facial accents are decorative.

## Recorded runs

The keyboard and touch routes took 134.531 and 134.422 seconds respectively including the five reveals and menu navigation. The first recorded controller route took 134.361 seconds. The controller was emulated by sending button events through the running viewport. Touch used tap and swipe endpoints, then Escape after the final park menu. On each route the harness verified all five pictures and recorded 323 hops and 197 matched cells. These are scripted completion times without human thinking time. They do not verify the intended 30–90 second difficulty per park.

A separate run at 39 and 59 hops earned two and one stars on Sun without overwriting the best. Music was playing with a measured master peak of −25.95 dB after unmuting. This is a signal check, not a listening evaluation. The post-route debugger showed zero errors and zero warnings.

A second controller run and a third after reducing shadow work also finished the five boards, bringing the automated total to five full campaigns. The two rechecks took 134.222 and 134.125 seconds. The default launch was separately verified after changing the main scene setting to a Godot UID. [Clean boot](evidence/ready.png) and [a blue jump over the half-finished sun](evidence/postcard.png) show the final lighting. Earlier route stills document the preceding visual pass.

**Open gate** — Sustained capture did not hold a flat 60 fps. T12 and the frame pacing parts of gates 2 and 3 remain open. Performance varies between runs. Actual player timing, a physical gamepad, iOS touch and web player compatibility were not tested. No export or publication was attempted.
