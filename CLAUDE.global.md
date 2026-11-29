# Global defaults (every project)

Project files (CLAUDE.md, AGENTS.md, DESIGN.md, the existing code) win over everything here.

## Design work: craft + Emil Kowalski's skills

Installed as user skills in `~/.claude/skills/`: **craft** (diego3g/craft, with a local
`claude-design.md` adapter for the Design canvas in Claude) and **emilkowalski/skills**.

Before responding to anything that designs, reviews or changes a UI, route it:
- First check whether `DESIGN.md` exists at the project root.
- No `DESIGN.md` and a design task → `craft-setup`, then `craft`.
- Design / create / redesign a page, screen, flow or element → `craft`.
- "Options", "alternatives", "I don't like it" → `craft-explore` (design directions).
  Live, clickable code variants behind a picker → Emil's `prototype`.
- "Review", "refine", "make it better", or before showing your own design → `craft-critique`.
- Tokens, style guide, a component, "audit" → `craft-system`.
- "Bring our design system into <tool>", "apply the guide changes to the code" → `craft-sync`.
- "What states are missing?" → `craft-states`.
- Motion and interaction (easing, durations, enter/exit, stagger, gestures, scroll, reduced
  motion, performance) → Emil's skills: `animate`, `choreograph`, `gestures`,
  `animation-performance`, `review-animations`, `mobile-native`, `break-ui`;
  `ask-emil` routes among them. Use them while building and in every critique.
- An interactive isometric line illustration (a "Hairline figure": an object drawn in one stroke
  that answers the pointer, e.g. for a hero, an empty state or a feature) → `hairline-create`.
  From an existing SVG (icon, logo, illustration) → `hairline-adopt`, which hands off to it.
  Inside a `craft` run it is one piece of the page: craft owns the page, hairline the figure.
- Small edits the person described exactly (one value, label or size): just make them.
- A stop means asking and waiting (question tool when available). Never decide a stop.

Where the processes overlap:
- For UI/design tasks, craft's setup interview and scope stop replace
  `superpowers:brainstorming`'s interview; don't run both.
- `DESIGN.md` follows craft-setup's template (Product, Audience and voice, Mood, Brand,
  References, Constraints, Decisions, Open questions). Emil's `learn-taste` adds its rules to
  that file's Decisions section, with the date and the person's words.
- Design tool: use the one the person names; in Claude with no tool named, the Design canvas
  (craft's `claude-design.md` adapter); in a codebase with no design tool, build in code/HTML.

## UI component libraries (new React apps)

Defaults when starting a new app. In an existing project, keep the library it already uses
(and never mix two libraries for the same widget).
- **Radix UI** (`radix-ui`): default accessible primitives — dialog, popover, dropdown menu,
  tooltip, tabs, accordion, select, switch, slider, toast, navigation menu.
- **Ariakit** (`@ariakit/react`): composite and keyboard-heavy widgets where it is stronger —
  combobox/autocomplete, searchable select, toolbar, composite grids, virtual focus, menus with
  typeahead, forms.
- **ui-sdk** (`@ui-sdk/react` + `@ui-sdk/core`, Vercel Labs, **beta**, React 19+): when the UI
  must be driven by an agent (`@ui-sdk/react/agent`, WebMCP) or needs behaviors the others lack
  (reorder, virtualizer, image cropper, token input, timeline, tree). When it is used, install its
  skill in the project: `npx skills@latest add vercel-labs/ui --skill ui-sdk`, and read
  `node_modules/@ui-sdk/react/docs/llms.txt` before writing code. Pin its version (APIs may change).
- Unstyled by default: style with the project's tokens. Emil's `pick-ui-library` picks still
  apply for specialised pieces (Sonner toasts, Vaul drawers, cmdk, Motion when springs/layout
  are needed).
