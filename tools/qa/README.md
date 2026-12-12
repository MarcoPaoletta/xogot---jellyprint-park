# Runtime checks

Run in a test profile. The campaign suite plays the actual game, writes best stars and refreshes captures. Open this project in Xogot 4.8 and start Main with the title visible, muted and the first button selected. Identify the editor instance with xo list.

```sh
xo="/Applications/Xogot 4.8.app/Contents/MacOS/xo"
"$xo" list
"$xo" --app "$editor" game eval --file tools/qa/audit.gd
"$xo" --app "$editor" game eval --file tools/qa/campaigns.gd --timeout 480
```

Set the shell variable editor to the instance name for this project's editor. The suite combines the input checks and three full campaigns. The build ran each section separately to isolate failure logs and record the controller run. The extra and pace functions can be called separately from the title screen with the full set of rewards. Record the Xogot window separately for a capture-load test. The public repository contains stills and statistics only.

Route letters U, D, L, R move a square. S bounces or accepts a menu selection. The digits 1–3 visit the red, yellow and blue fountains. P pauses or returns and M toggles sound. Touch events use down/up pairs with displacement, in viewport coordinates. Controller tests inject joypad events without a physical controller.

For Version 2, launch the title and run `"$xo" --app "$editor" game eval --file tools/qa/ink.gd --timeout 90` to check the five dry starts, easel art, free traversal, fading, touch, fox detail and idle range without completing a board or changing player scores.
