# Jellyprint Park (GPT-6.3 Astra build, Xogot for Mac on Godot 4.8)

This folder is intentionally almost empty: you, GPT-6.3 Astra, design AND build the whole game. Your instructions are `KICKOFF.md` (the prompt Marco pastes is a copy of its main block). Read, in this order, before acting:

1. `skills/game-dev/SKILL.md` (private local authoring reference, never commit, push, copy or quote it in this public repo) and the `references/` it points to, above all `references/playtest-qa-gates/`, `references/game-optimization/` and `references/xogot-xo/`.
2. The Xogot skill file for terminal agents, `.agents/skills/xogot/SKILL.md`, if present (xo codemode).
3. `KICKOFF.md`
4. `docs/context/BRIEF.md` (the video, the client, the rules)
5. `docs/context/idea-196-jellyprint-park.es.md` (the approved idea, in Spanish: high concept, packs, camera, controls, loop, scope)
6. The image in `Concepts/` (direction only)

Hard rules:
* Build in this project only. Godot 4.8 through Xogot for Mac. Every scene, node and resource made through the Xogot editor tools or `xo` codemode, never hand written `.tscn` or `.tres`, every element its own saved scene.
* Only CC0 assets from the packs in `docs/context/BRIEF.md`. Nothing from Kenney, ever. No asset packs not listed there.
* Commit with plain messages (no AI attribution lines) and push after EVERY commit (`git push origin main`). Never a local only commit. Never commit `skills/`, `.agents/` or `.codex/`.
* No version tags or branches: Marco names versions.
* Build without stopping until the definition of done in `KICKOFF.md`.
