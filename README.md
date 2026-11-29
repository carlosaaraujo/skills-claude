# skills-claude

My Claude Code setup: design and motion skills plus global instructions, installable on any
machine in one step.

## Install on another computer

Tell Claude Code on the new machine:

> Clone https://github.com/carlosaaraujo/skills-claude into a temp folder and run its installer
> (`install.ps1` on Windows, `install.sh` on macOS/Linux). Then tell me what it installed.

Or by hand:

```powershell
# Windows
git clone https://github.com/carlosaaraujo/skills-claude "$env:TEMP\skills-claude"
powershell -ExecutionPolicy Bypass -File "$env:TEMP\skills-claude\install.ps1"
```

```bash
# macOS / Linux
git clone https://github.com/carlosaaraujo/skills-claude /tmp/skills-claude
bash /tmp/skills-claude/install.sh
```

Then start a new Claude Code session.

What the installer does:
- copies every folder in `skills/` to `~/.claude/skills/` (a skill with the same name already there
  is moved to `~/.claude/skills-backup-<date>/` first);
- merges `CLAUDE.global.md` into `~/.claude/CLAUDE.md` inside a marked block. Anything else in that
  file is kept; running the installer again only updates the block.

To update a machine: `git pull` in the clone and run the installer again.

## What's inside

| Skills | Source | What for |
|---|---|---|
| `craft`, `craft-setup`, `craft-critique`, `craft-explore`, `craft-states`, `craft-system`, `craft-sync`, `using-craft` | [diego3g/craft](https://github.com/diego3g/craft) | Design workflow: brief (`DESIGN.md`), states, options, design system, self-critique |
| `animate`, `choreograph`, `review-animations`, `improve-animations`, `find-animation-opportunities`, `remove-animations`, `animation-performance`, `animation-vocabulary`, `gestures`, `mobile-native`, `break-ui`, `prototype`, `learn-taste`, `pick-ui-library`, `emil-design-eng`, `apple-design`, `ask-emil`, `ask-sonner`, `animate-expo`, `write-swift` | [emilkowalski/skills](https://github.com/emilkowalski/skills) | Design engineering and motion |
| `hairline-create`, `hairline-adopt` | [lucasmarkes/hairline](https://github.com/lucasmarkes/hairline) | Interactive isometric line figures |

`CLAUDE.global.md` holds the routing between these skills (which one runs when, and how they
share `DESIGN.md`) and the default UI libraries for new React apps: Radix UI, Ariakit and
ui-sdk (beta).

### Local changes

- **craft works with Claude Design.** Every craft skill has an extra adapter,
  `references/adapters/claude-design.md`, mapping craft's verbs to the Design canvas in Claude
  (and the Design System artifact for tokens and components), and lists it next to the other
  adapters. The Design type's own rules win where they differ (notably: no rendering or
  screenshots unless you ask). craft's own `npm run check` passes with these changes.
- craft is installed as plain skills, without its plugin's session-start hook; the routing
  lives in `CLAUDE.global.md` instead.

### Notes

- `hairline-create` runs Node scripts from its folder. The visual check (`look.mjs`) installs
  `playwright-core` once into a cache folder (`%LOCALAPPDATA%\hairline-look` on Windows) and uses
  Chrome for screenshots.
- These are copies. To pick up upstream changes, re-copy the skill folders from their repos
  (keeping the `claude-design.md` adapters in craft), then commit.

## Licenses

All three sources are MIT; their license texts are in [`licenses/`](licenses/). The skills are
redistributed unchanged except for the craft changes listed above.
