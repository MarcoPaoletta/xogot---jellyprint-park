# Usage log

How much of the plan this build uses, measured, in the order that matters.

1. Sponsor tool credits: measured per call in `CREDITS_LEDGER.md` (the real, attributable cost of the art or assets).
2. Plan quota: Marco's readings of the Codex plan windows, shared with every other session of this OpenAI account,
   so a percentage difference between two snapshots is an upper bound for this build.
3. Exact tokens per session, read from the Codex rollouts by `tools/usage_snapshot.py`: the part attributable to this build.

The flat plan fee is not a project cost and no API list price is quoted here as one.

## start
Snapshot at 2026-12-11 23:58 UTC (20:58 -0300 local). Sessions counted from 2026-12-11T20:58:29.

Plan limits read automatically from Codex's own session log (account wide, so an upper bound for this build): five hour window: 1.0% used, resets 2026-12-12 01:56 local; weekly window: 25.0% used, resets 2026-12-16 19:10 local; as Codex reported at 2026-12-11T23:58:18.995Z.

No Codex session of this project found since the start: record Marco's plan readings instead.


## baseline
Snapshot at 2026-12-11 23:58 UTC (20:58 -0300 local). Sessions counted from 2026-12-11T20:56.

Plan limits read automatically from Codex's own session log (account wide, so an upper bound for this build): five hour window: 2.0% used, resets 2026-12-12 01:56 local; weekly window: 25.0% used, resets 2026-12-16 19:10 local; as Codex reported at 2026-12-11T23:58:37.921Z.

| Session | Input (uncached) | Cache write | Cache read | Output (reasoning incl.) | Reasoning | Account used % (context) | First | Last |
| :-- | --: | --: | --: | --: | --: | --: | :-- | :-- |
| session 01a2678a | 25,423 | 0 | 176,768 | 645 | 0 | 2.0 | 2026-12-11T23:57 | 2026-12-11T23:58 |
| **All sessions** | 25,423 | 0 | 176,768 | 645 | 0 | | | |

## GDD
Snapshot at 2026-12-12 00:01 UTC (21:01 -0300 local). Sessions counted from 2026-12-11T20:56.

Plan limits read automatically from Codex's own session log (account wide, so an upper bound for this build): five hour window: 3.0% used, resets 2026-12-12 01:56 local; weekly window: 26.0% used, resets 2026-12-16 19:10 local; as Codex reported at 2026-12-12T00:01:08.874Z.

| Session | Input (uncached) | Cache write | Cache read | Output (reasoning incl.) | Reasoning | Account used % (context) | First | Last |
| :-- | --: | --: | --: | --: | --: | --: | :-- | :-- |
| session 01a2678a | 30,083 | 0 | 450,816 | 2,023 | 92 | 3.0 | 2026-12-11T23:57 | 2026-12-12T00:01 |
| **All sessions** | 30,083 | 0 | 450,816 | 2,023 | 92 | | | |

## playable
Snapshot at 2026-12-12 00:11 UTC (21:11 -0300 local). Sessions counted from 2026-12-11T20:56.

Plan limits read automatically from Codex's own session log (account wide, so an upper bound for this build): five hour window: 12.0% used, resets 2026-12-12 01:56 local; weekly window: 27.0% used, resets 2026-12-16 19:10 local; as Codex reported at 2026-12-12T00:11:29.957Z.

| Session | Input (uncached) | Cache write | Cache read | Output (reasoning incl.) | Reasoning | Account used % (context) | First | Last |
| :-- | --: | --: | --: | --: | --: | --: | :-- | :-- |
| session 01a2678a | 46,420 | 0 | 2,285,312 | 17,808 | 487 | 12.0 | 2026-12-11T23:57 | 2026-12-12T00:11 |
| **All sessions** | 46,420 | 0 | 2,285,312 | 17,808 | 487 | | | |

## Color fixes and visual pass
Snapshot at 2026-12-12 00:17 UTC (21:17 -0300 local). Sessions counted from 2026-12-11T20:56.

Plan limits read automatically from Codex's own session log (account wide, so an upper bound for this build): five hour window: 21.0% used, resets 2026-12-12 01:56 local; weekly window: 28.0% used, resets 2026-12-16 19:10 local; as Codex reported at 2026-12-12T00:17:30.330Z.

| Session | Input (uncached) | Cache write | Cache read | Output (reasoning incl.) | Reasoning | Account used % (context) | First | Last |
| :-- | --: | --: | --: | --: | --: | --: | :-- | :-- |
| session 01a2678a | 66,550 | 0 | 5,454,720 | 27,826 | 1,585 | 21.0 | 2026-12-11T23:57 | 2026-12-12T00:17 |
| **All sessions** | 66,550 | 0 | 5,454,720 | 27,826 | 1,585 | | | |

## Garden batching and recorded Fox
Snapshot at 2026-12-12 00:20 UTC (21:20 -0300 local). Sessions counted from 2026-12-11T20:56.

Plan limits read automatically from Codex's own session log (account wide, so an upper bound for this build): five hour window: 27.0% used, resets 2026-12-12 01:56 local; weekly window: 29.0% used, resets 2026-12-16 19:10 local; as Codex reported at 2026-12-12T00:20:12.958Z.

| Session | Input (uncached) | Cache write | Cache read | Output (reasoning incl.) | Reasoning | Account used % (context) | First | Last |
| :-- | --: | --: | --: | --: | --: | --: | :-- | :-- |
| session 01a2678a | 78,033 | 0 | 7,539,200 | 31,614 | 2,307 | 27.0 | 2026-12-11T23:57 | 2026-12-12T00:20 |
| **All sessions** | 78,033 | 0 | 7,539,200 | 31,614 | 2,307 | | | |
