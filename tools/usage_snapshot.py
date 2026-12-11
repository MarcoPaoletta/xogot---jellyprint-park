"""Template from Marco's Hub (Letta/Skills/Skill 30 - Recording Prep/templates/usage_snapshot/), installed as tools/usage_snapshot.py.

Append a usage snapshot of this build to docs/records/USAGE_LOG.md (Codex edition).

What it measures (exact, read from the Codex session rollouts on disk, never copying chat content):
  every rollout under %USERPROFILE%\\.codex\\sessions\\<year>\\<month>\\<day>\\rollout-*.jsonl whose session_meta cwd is
  this project folder and that started at or after --since: the last token_count event of each rollout gives its
  total_token_usage (input, cached input, cache write, output, reasoning output). Uncached input = input minus cached.
What it cannot measure: the plan windows (five hour and weekly) belong to the whole OpenAI account and include every
other session of the user. Pass Marco's readings so each snapshot records them next to the exact numbers; a difference
between two snapshots is an upper bound for this build, never an exact share. Each token_count event also carries the
account's own used_percent, written here as context only.

Each build has its own project folder, so this reads only this build's sessions. Pass --since (your build start) so
earlier sessions in this folder (setup, checks) are not counted.

Run: C:\\Python314\\python.exe -E -P tools/usage_snapshot.py "label" --since 2026-12-01T10:00
                                  [--five-hour PCT] [--weekly PCT] [--weekly-resets ISO] [--credits N --credits-tool NAME]
                                  [--api-prices in,cache_write,cache_read,out] [--note "text"]
"""
from __future__ import annotations

import argparse
import datetime as dt
import json
import os
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SESSIONS = Path.home() / ".codex" / "sessions"


def norm(p: str) -> str:
    return os.path.normcase(os.path.normpath(p)).rstrip("\\/")


def parse_since(text: str) -> dt.datetime | None:
    if not text:
        return None
    value = dt.datetime.fromisoformat(text)
    if value.tzinfo is None:
        value = value.astimezone()
    return value.astimezone(dt.timezone.utc)


def parse_ts(text: str | None) -> dt.datetime | None:
    if not text:
        return None
    try:
        return dt.datetime.fromisoformat(text.replace("Z", "+00:00"))
    except ValueError:
        return None


def scan(path: Path) -> dict | None:
    cwd = None
    first = last = None
    total = None
    used = None
    with path.open(encoding="utf-8", errors="replace") as f:
        for line in f:
            try:
                o = json.loads(line)
            except Exception:
                continue
            ts = o.get("timestamp")
            if ts:
                first = first or ts
                last = ts
            payload = o.get("payload") or {}
            if o.get("type") == "session_meta" and cwd is None:
                cwd = payload.get("cwd")
            if payload.get("type") == "token_count":
                info = payload.get("info") or {}
                if isinstance(info.get("total_token_usage"), dict):
                    total = info["total_token_usage"]
                prim = ((payload.get("rate_limits") or {}).get("primary") or {})
                if prim.get("used_percent") is not None:
                    used = prim.get("used_percent")
    if not cwd or norm(cwd) != norm(str(ROOT)):
        return None
    t = total or {}
    inp = int(t.get("input_tokens") or 0)
    cached = int(t.get("cached_input_tokens") or 0)
    return {"in": max(inp - cached, 0), "cw": int(t.get("cache_write_input_tokens") or 0), "cr": cached,
            "out": int(t.get("output_tokens") or 0), "think": int(t.get("reasoning_output_tokens") or 0),
            "first": first, "last": last, "used": used, "readable": total is not None}


def latest_limits():
    """Account wide plan limits as Codex itself last reported them (newest rollout of ANY project).
    Returns a list of text parts, or [] when no session log carries rate_limits."""
    if not SESSIONS.exists():
        return []
    files = sorted(SESSIONS.glob("*/*/*/rollout-*.jsonl"), key=lambda f: f.stat().st_mtime, reverse=True)[:5]
    for f in files:
        rl, ts = None, None
        with f.open(encoding="utf-8", errors="replace") as fh:
            for line in fh:
                if '"rate_limits"' not in line:
                    continue
                try:
                    o = json.loads(line)
                except Exception:
                    continue
                got = (o.get("payload") or {}).get("rate_limits")
                if isinstance(got, dict):
                    rl, ts = got, o.get("timestamp")
        if not rl:
            continue
        parts = []
        for key in ("primary", "secondary"):
            w = rl.get(key) or {}
            if w.get("used_percent") is None:
                continue
            mins = w.get("window_minutes")
            name = "five hour" if mins == 300 else ("weekly" if mins == 10080 else f"{mins} minute")
            reset = ""
            if w.get("resets_at"):
                reset = ", resets " + dt.datetime.fromtimestamp(int(w["resets_at"])).strftime("%Y-%m-%d %H:%M local")
            parts.append(f"{name} window: {w['used_percent']}% used{reset}")
        if parts:
            parts.append(f"as Codex reported at {ts}")
            return parts
    return []


def fmt(n: int) -> str:
    return f"{n:,}"


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("label")
    ap.add_argument("--since", default="", help="build start of this build, ISO local time; earlier sessions are skipped")
    ap.add_argument("--five-hour", default="")
    ap.add_argument("--weekly", default="")
    ap.add_argument("--weekly-resets", default="")
    ap.add_argument("--credits", default="", help="balance of the sponsor tool (art or asset credits) at this snapshot")
    ap.add_argument("--credits-tool", default="Sponsor tool", help="name of that tool, for example Pixel Engine or Meshy")
    ap.add_argument("--note", default="")
    ap.add_argument("--api-prices", default="",
                    help="USD per million tokens as in,cache_write,cache_read,out (official price list of the builder model, read at build time)")
    a = ap.parse_args()
    since = parse_since(a.since)
    now = dt.datetime.now(dt.timezone.utc)
    rows = []
    sums = {"in": 0, "cw": 0, "cr": 0, "out": 0, "think": 0}
    if SESSIONS.exists():
        for f in sorted(SESSIONS.glob("*/*/*/rollout-*.jsonl"), key=lambda p: p.stat().st_mtime):
            if since and dt.datetime.fromtimestamp(f.stat().st_mtime, dt.timezone.utc) < since:
                continue
            r = scan(f)
            if r is None:
                continue
            start = parse_ts(r["first"])
            if since and (start is None or start < since):
                continue
            rows.append((f"session {f.stem[-36:-28]}", r))
            for k in sums:
                sums[k] += r[k]
    lines = [f"\n## {a.label}", f"Snapshot at {now.strftime('%Y-%m-%d %H:%M')} UTC ({now.astimezone().strftime('%H:%M %z')} local)."
             + (f" Sessions counted from {a.since}." if a.since else " No --since given: every session of the project is counted."), ""]
    plan = []
    if a.five_hour:
        plan.append(f"five hour window: {a.five_hour}% used")
    if a.weekly:
        plan.append(f"weekly: {a.weekly}% used" + (f", resets {a.weekly_resets}" if a.weekly_resets else ""))
    if plan:
        lines += ["OpenAI plan in Codex, shared with every other session of the account: " + "; ".join(plan) + ".", ""]
    auto = latest_limits()
    if auto:
        lines += ["Plan limits read automatically from Codex's own session log (account wide, so an upper bound for this build): " + "; ".join(auto) + ".", ""]
    elif not plan:
        lines += ["PLAN LIMITS NOT READABLE: stop before building and ask Marco for a screenshot of /status (five hour and weekly).", ""]
    if a.credits:
        lines += [f"{a.credits_tool} balance at this snapshot: {a.credits} credits.", ""]
    if not rows:
        lines += ["No Codex session of this project found since the start: record Marco's plan readings instead.", ""]
    else:
        lines += ["| Session | Input (uncached) | Cache write | Cache read | Output (reasoning incl.) | Reasoning | Account used % (context) | First | Last |",
                  "| :-- | --: | --: | --: | --: | --: | --: | :-- | :-- |"]
        for label, r in rows:
            note = "" if r["readable"] else " (no token_count yet)"
            lines.append(f"| {label}{note} | {fmt(r['in'])} | {fmt(r['cw'])} | {fmt(r['cr'])} | {fmt(r['out'])} | {fmt(r['think'])} | "
                         f"{'' if r['used'] is None else r['used']} | {(r['first'] or '')[:16]} | {(r['last'] or '')[:16]} |")
        lines.append(f"| **All sessions** | {fmt(sums['in'])} | {fmt(sums['cw'])} | {fmt(sums['cr'])} | {fmt(sums['out'])} | {fmt(sums['think'])} | | | |")
    if a.api_prices and rows:
        pin, pcw, pcr, pout = (float(x) for x in a.api_prices.split(","))
        usd = (sums["in"] * pin + sums["cw"] * pcw + sums["cr"] * pcr + sums["out"] * pout) / 1_000_000
        lines += ["", f"API pricing equivalent of the tokens above at {a.api_prices} USD per million: {usd:,.2f} USD. "
                  "Not what was paid: the plan is a flat subscription shared by every project of the user."]
    if a.note:
        lines += ["", a.note]
    block = "\n".join(lines) + "\n"
    log = ROOT / "docs" / "records" / "USAGE_LOG.md"
    log.parent.mkdir(parents=True, exist_ok=True)
    if not log.exists():
        log.write_text(
            "# Usage log\n\nHow much of the plan this build uses, measured, in the order that matters.\n\n"
            "1. Sponsor tool credits: measured per call in `CREDITS_LEDGER.md` (the real, attributable cost of the art or assets).\n"
            "2. Plan quota: Marco's readings of the Codex plan windows, shared with every other session of this OpenAI account,\n"
            "   so a percentage difference between two snapshots is an upper bound for this build.\n"
            "3. Exact tokens per session, read from the Codex rollouts by `tools/usage_snapshot.py`: the part attributable to this build.\n\n"
            "The flat plan fee is not a project cost and no API list price is quoted here as one.\n",
            encoding="utf-8",
        )
    with log.open("a", encoding="utf-8") as f:
        f.write(block)
    print(block)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
