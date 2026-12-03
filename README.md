# ultimate-design

One agent skill for frontend work that covers both how an interface **looks** and how it **behaves**. It works with Claude Code and with OpenAI Codex.

- **Part 1: Visual direction.** Use a distinct palette, type and layout instead of template defaults. Plan before building, review the plan against the brief, and write plain, specific UI copy.
- **Part 2: Interaction and motion.** About 58 principles with concrete numbers: durations, easings, sizes, thresholds and library defaults (Radix, Vaul, Sonner, Primer, Material, Apple). They cover motion, gestures and scrolling, loading and overlays, forms and errors, layout and choices, and platform notes for Android, iOS, desktop and dashboards.

The agent loads `SKILL.md` first and opens a reference file only when the task needs it, so the skill stays light in context.

```
skills/ultimate-design/
├── SKILL.md                         # visual direction + core motion rules + router + ship checklist
└── references/
    ├── motion.md                    # timing, easing, character, origin, FLIP, stagger, odometer, reduced motion
    ├── gestures-and-scrolling.md    # drag, elevation, fling, inertia, rubber band, snap, Fitts, menu aim
    ├── feedback-and-overlays.md     # Doherty, spinners vs skeletons, labor illusion, scrim, tooltips, toasts
    ├── forms-and-errors.md          # Postel, Tesler, chunking, inline validation, undo vs confirm
    ├── layout-and-choices.md        # Jakob, proximity, common region, Hick, progressive disclosure, Von Restorff
    └── platforms.md                 # Android (Material 3, predictive back), iOS, desktop, dashboards and tables
```

`skills/ultimate-design/evals/` holds test cases (a landing page, a UI review, a checkout form) in the format `claude plugin eval` reads. The installer leaves them out.

## Install

```bash
git clone https://github.com/wolof-sudo/ultimate-design.git
cd ultimate-design
./install.sh            # Claude Code + Codex, for your user (all projects)
```

To update later, run `git pull` and then `./install.sh` again. If you installed with `--link`, `git pull` alone is enough.

| Option | What it does |
|---|---|
| `--claude` / `--codex` | Install for only one tool |
| `--project` | Install into the current repo (`.claude/skills/`, `.agents/skills/`) so your team gets it via git |
| `--link` | Symlink instead of copy, so `git pull` updates the skill |
| `--uninstall` | Remove it |
| `--force` | Replace or remove a folder the installer didn't create |

On Windows: `powershell -ExecutionPolicy Bypass -File .\install.ps1` (same options: `-Claude`, `-Codex`, `-Project`, `-Uninstall`, `-Force`).

### Where it goes

| Tool | User scope | Project scope |
|---|---|---|
| Claude Code | `~/.claude/skills/ultimate-design/` | `.claude/skills/ultimate-design/` |
| Codex | `~/.agents/skills/ultimate-design/` | `.agents/skills/ultimate-design/` |

Claude Code picks up new skills immediately. Restart it only if `~/.claude/skills/` didn't exist before. Restart Codex after installing.

### Manual install

Copy the `skills/ultimate-design` folder into one of the paths above. Nothing else is needed.

## Use

The skill triggers on its own for UI work ("build a pricing page", "review this bottom sheet", "make the list reorder nicely"). To call it explicitly:

- Claude Code: `/ultimate-design`
- Codex: `$ultimate-design` or pick it from `/skills`

If you have older versions of the merged skills installed (`ux-motion`, `ui-principles`, `ui-principles-3`, `frontend-design-studio`), remove them so they don't compete for the same requests. The installer warns you if it finds them.

## Credits

Part 1 is adapted from Anthropic's `frontend-design` skill ([anthropics/skills](https://github.com/anthropics/skills), Apache License 2.0). See `NOTICE`. The research cited in Part 2 (Buell & Norton 2011, Kivetz et al. 2006, Harrison et al. 2007, Palmer 1992, Kurosu & Kashimura 1995, Nielsen Norman Group) is credited inline.

## License

Apache License 2.0. See `LICENSE`.
