# Field notes

All times are local to Buenos Aires. The bundle's xo doctor, list and editor state report Xogot 1.8.0 (2666), Godot 4.8.0 stable. The user-installed CLI guide also points to the 4.8 app executable. The project-local command guide and editor connector were absent. EditorScript batches via xo eval packed the named scenes, set environment, project and font resources and installed GDScript. No dependency on a 4.8-exclusive engine feature.

## Decisions and review
- No incoming archives. Replaced absent props and character with editor-authored forms. The hero uses gloss, rim and squash instead of a skeletal jump. No outside art. Gobkit's Hippo stands in for the bear.
- Made fountains accessible from every square by arcing out and back. A dip is one scored move. A center bounce allows correction underfoot. Sealed cells and waxed background still spend a charge. The last two three-star goals moved to 82 and 123 after legal routes took 79 and 119.
- First empty Park preview had no camera. Run Main explicitly. Stage showed an overbright floor and a downward gaze. Reduced lighting, tilted hero and animals, added flower banks, fence, softer shadows, original music, confetti, and individual picture details. Gameplay captures show a gapless tree line and full board. Unlike the illustration, the opening sun teaches one color. The crowd moves during the lift and remains in the revised overhead frame.
- A first test mirrored a bad mix formula. The Flower route found it at 22 of 32 cells. Fixed the mapping and asserted literal outcomes for all six orders. Corrected a controller expectation for consecutive fountain dips.
- Initial swings and slide are small previews until earned. Other prizes appear on completion. Every park can be practiced directly.

## Launch and performance
- Specifying Main by path in ProjectSettings saved the desired path on disk, yet the editor still launched Park when no scene argument was supplied. A probe for the missing menu failed on the bare node. Setting the main scene to the Main resource UID with xo project setting set corrected default Run. Subsequent unqualified runs resolved Main.
- Garden uses 20 MultiMesh groups. Small surface accents and floor indicators no longer cast shadows. The final light uses a single directional shadow map. See PERFORMANCE.md for captured frame distributions.
- The event log includes failed visible actions and repeats. Campaign and QA entries cover the individual screenshots taken inside those calls. Each screenshot name appears in evidence/checks.md.

## Video moments
- 20:58:33 · xo doctor, list and editor state confirmed Godot 4.8.0. --version unsupported.
- 20:58:45 · xo editor screenshot · First capture attempt rejected the output flag
- 20:58:45 · xo eval · Confirm engine version through Engine.get_version_info()
- 20:58:55 · xo editor screenshot · Empty editor had no scene yet
- 20:58:56 · xo eval · Measure four Gobkit GLBs and animation lists
- 20:59:07 · xo eval · Inspect Corgi skeleton hierarchy
- 20:59:53 · xo scene create · Open the Park foundation
- 20:59:55 · xo editor screenshot · Save editor connection proof
- 20:59:56 · xo eval · Inspect Corgi transforms
- 21:00:55 · xo editor state · Verify project after resuming
- 21:03:04 · xo scene close · Close empty Park before composing instances
- 21:03:27 · xo eval · First prop batch rejected a type alias
- 21:03:50 · xo eval --file · Save native cast and props
- 21:05:07 · xo eval --file · Install gameplay and interface scripts
- 21:05:10 · xo eval --file · Compose five plazas, camera, lighting and score
- 21:05:21 · xo project run · Preview park layout
- 21:05:35 · xo editor screenshot · Empty preview confirmed wrong scene target
- 21:06:57 · xo project stop · Stop empty preview
- 21:07:05 · xo project run · Run composed Main explicitly
- 21:07:53 · xo editor screenshot · Capture stage
- 21:09:01 · xo project stop · Stop staging preview
- 21:10:56 · xo eval --file · Install gameplay and interface scripts
- 21:10:59 · xo eval --file · Compose five plazas, camera, lighting and score
- 21:11:02 · xo project run · Launch interactive game
- 21:11:13 · xo editor screenshot · Capture title
- 21:11:29 · xo game eval · Play with Enter, yellow dip, bounce and four arrows
- 21:11:35 · xo editor screenshot · Capture playable
- 21:12:40 · xo game eval · Exercise qa using viewport input
- 21:13:17 · xo game eval · Exercise trial using viewport input
- 21:14:36 · xo project stop · Stop route after Flower exposed swapped mixes
- 21:15:11 · xo eval --file · Install gameplay and interface scripts
- 21:15:12 · xo eval --file · Compose five plazas, camera, lighting and score
- 21:15:15 · xo project run · Test lighting, recipes, details and reveal
- 21:15:23 · xo editor screenshot · Capture welcome
- 21:15:24 · xo game eval · Exercise qa using viewport input
- 21:15:48 · xo game eval · Exercise key using viewport input
- 21:16:44 · xo activate  · Bring Jellyprint Park forward for capture
- 21:18:06 · xo game eval · Exercise pace using viewport input
- 21:18:45 · xo project stop · Stop for foliage batching and reveal adjustment
- 21:19:08 · xo eval --file · Install gameplay and interface scripts
- 21:19:10 · xo eval --file · Compose five plazas, camera, lighting and score
- 21:19:12 · xo project run · Test lighting, recipes, details and reveal
- 21:19:20 · xo editor screenshot · Capture main-menu
- 21:19:22 · xo game eval · Exercise qa using viewport input
- 21:19:47 · xo game eval · Exercise pace using viewport input
- 21:20:15 · xo game eval · Exercise touch using viewport input
- 21:22:34 · xo game eval · Exercise controller using viewport input
- 21:24:51 · xo game eval · Exercise extra using viewport input
- 21:25:33 · xo game eval · Exercise hero using viewport input
- 21:25:46 · xo activate  · Keep the editor visible for repeat recording
- 21:25:50 · xo game eval · Exercise repeat using viewport input
- 21:28:08 · xo game eval · Exercise postcard using viewport input
- 21:28:17 · xo game eval · Back up the isolated test scores for a clean first play
- 21:28:18 · xo project stop · Stop tested build
- 21:28:20 · xo scene open · Open the playable Main scene
- 21:28:22 · xo project run · Confirm default launch from project
- 21:28:37 · xo editor screenshot · Capture ready
- 21:28:50 · xo project stop · Close stale Park preview
- 21:28:51 · xo project setting · Set project entry by Main UID
- 21:28:52 · xo project run · Check Run with the saved UID
- 21:29:12 · xo project stop · Stop UID boot verification
- 21:29:13 · xo scene close · Close Main for scene resource edits
- 21:29:15 · xo eval --file · Use one shadow map and omit small shadow casters
- 21:29:16 · xo project run · Run project with reduced shadow load
- 21:29:24 · xo editor screenshot · Capture optimized
- 21:29:31 · xo game eval · Exercise finalroute using viewport input
- 21:31:47 · xo game eval · Exercise postcard using viewport input
- 21:31:57 · xo game eval · Back up the isolated test scores for a clean first play
- 21:31:58 · xo project stop · Stop tested build
- 21:32:00 · xo scene open · Open the playable Main scene
- 21:32:02 · xo project run · Confirm default launch from project
- 21:32:12 · xo editor screenshot · Capture ready
- 21:32:27 · xo game eval · Exercise compare using viewport input
- 22:37:40 · xo scene close · Close saved Fox for Version 2
- 22:37:42 · xo scene close · Close saved Main for Version 2
- 22:37:44 · xo eval --file · Remove fox bars, set white jelly and mount mural details on easel
- 22:38:15 · xo eval --file · Apply ink conservation, fading, full previews, recipes and idle loops
- 22:38:16 · xo project run · Launch Version 2
- 22:38:46 · xo game eval · Exercise v2check using viewport input
- 22:39:37 · xo game eval · Retest free traversal, all mixes and controls
- 22:39:59 · xo game eval · Validate Version 2 input regression suite
- 22:40:27 · xo scene open · Restore saved Main editor tab
- 22:40:30 · xo scene open · Restore Fox tab after Version 2 checks
- 12:24:14 · xo eval --file · Tune Compatibility light and ambient fill
- 12:24:16 · xo export execute · Check local WebGL lighting light1
- 12:24:40 · xo eval --file · Tune Compatibility light and ambient fill
- 12:24:43 · xo export execute · Check local WebGL lighting light2

## Web lighting · 15 December 2026

Reproduced the overexposed board in the shared build and in Chrome with Xogot’s Godot 4.8 WebGL 2 runtime on localhost. The Compatibility renderer now starts with directional energy 0.28, ambient energy 0.24 and no environment color adjustment. Mobile retains its saved scene values. The park-specific light tints and HUD stay intact.

In the Sun board crop x=300–669, y=210–409 at 960 × 540, pixels with all RGB channels above 250 fell from 67,019 to 894 of 74,000. The local browser harness reported an audio PositionWorklet issue. Checks covered rendering and stamping, not audio.

[Before](evidence/web/before.png) · [Sun](evidence/web/webpark0.png) · [Painted](evidence/web/stamped.png) · [Fish](evidence/web/webpark1.png) · [Flower](evidence/web/webpark2.png) · [Heart](evidence/web/webpark3.png) · [Fox](evidence/web/webpark4.png)
