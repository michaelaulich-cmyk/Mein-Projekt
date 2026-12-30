# CLAUDE.md

Guidance for AI assistants (Claude Code and others) working in this repository.

## Project overview

- **Name:** Mein-Projekt (app title: "Filamentlager")
- **Purpose:** Manage 3D-printing filament spools: stock, consumption, cost.
- **Language / stack:** One self-contained HTML file with plain CSS and
  JavaScript. No dependencies, no build step, no server. The UI is in German.
- **Entry point:** `index.html`; open it directly in a browser.

## Repository structure

```
.
├── index.html      # the whole app (markup, styles, script)
└── CLAUDE.md
```

## Development workflow

No install, build, lint or committed test suite. Verify changes by driving
`index.html` in a browser (e.g. with Playwright).

## Git & branch conventions

These conventions are already in effect for this repository:

- **Default branch:** the repository's main branch (created with the first push).
- **Feature branches:** do development on dedicated feature branches, not directly
  on the default branch.
- **Commits:** write clear, descriptive commit messages that explain the *why*,
  not just the *what*. Keep commits focused.
- **Pushing:** push feature branches with `git push -u origin <branch-name>`.
- **Pull requests:** open a PR only when explicitly requested. If a PR template
  exists under `.github/`, follow its structure.

## Coding conventions

- Data lives in `localStorage` under `filamentlager.v1` as `{ spools, log }`.
  Stored and imported data goes through `cleanSpool` / `cleanLog`; a new field
  must be added there. Keep old backups importable.
- The same file is also published as a claude.ai artifact. There (`ONLINE`) data
  lives in the artifact's `db` capability, one document per item in `spools` and
  `log`, and files are saved through the `downloads` capability. Test both modes.
- iPad previews block form submission and `localStorage`: wire forms with
  `onSubmit()`, never rely on the `submit` event alone, and avoid CSS that needs
  a recent Safari (e.g. `light-dark()`).
- Mutate data through `change(message, fn)`, which saves, renders and offers undo.
- Escape all user text with `esc()` before putting it into HTML.
- Keep the app usable offline: no CDN scripts, fonts or other remote assets.

New code should read like the surrounding code — match its style, naming, and
structure rather than introducing a new one.

## Notes for AI assistants

- This file is the source of truth for how to work here. Keep it up to date:
  when you add tooling, structure, or conventions, update the relevant section
  in the same change.
- When information is missing, inspect the codebase before guessing — and if it
  genuinely isn't there yet, say so rather than inventing it.
