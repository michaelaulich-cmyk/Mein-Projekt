# CLAUDE.md

Guidance for AI assistants (Claude Code and others) working in this repository.

> **Status: scaffold.** As of 2026-07-25 this repository still contains no
> application code. The only tracked file is this `CLAUDE.md`, added by a single
> commit (`Add CLAUDE.md scaffold for AI assistants`). There is no source tree,
> build config, dependency manifest, CI workflow, or `.github/` directory yet.
> The sections below marked _TODO_ are placeholders — fill them in (or ask Claude
> to) as real code lands, so this file describes the actual project rather than a
> template. Don't invent a stack, structure, or conventions that don't exist yet.

## Project overview

- **Name:** Mein-Projekt
- **Purpose:** _TODO — one or two sentences on what this project does and who it is for._
- **Language / stack:** _TODO — e.g. Python, TypeScript/Node, Go. Not yet chosen._
- **Entry point(s):** _TODO — the main file(s) or command that runs the app._

## Repository structure

_Current layout (verified 2026-07-25):_

```
.
└── CLAUDE.md       # this file — the only tracked file
```

_TODO — replace with the real top-level layout once source files exist. A
typical shape:_

```
.
├── src/            # application source
├── tests/          # test suite
├── docs/           # documentation
└── ...
```

## Development workflow

### Setup

_TODO — how to install dependencies and prepare a dev environment (e.g.
`npm install`, `pip install -e .`, `make setup`)._

### Common commands

_TODO — fill these in as the tooling is chosen:_

- **Install:** _e.g. `npm install`_
- **Run / dev server:** _e.g. `npm run dev`_
- **Build:** _e.g. `npm run build`_
- **Test:** _e.g. `npm test`_
- **Lint / format:** _e.g. `npm run lint`, `npm run format`_

Once these exist, prefer running the project's own scripts over ad-hoc commands.

## Git & branch conventions

These conventions are already in effect for this repository:

- **Default branch:** not yet established on the remote (`origin/HEAD` is unset).
  It will be the branch created with the first push to `main`/`master`.
- **Feature branches:** do development on dedicated feature branches, not directly
  on the default branch. Observed branches so far use the `claude/<slug>` prefix
  (e.g. `claude/claude-md-documentation-eu0fda`).
- **Commits:** write clear, descriptive commit messages that explain the *why*,
  not just the *what*. Keep commits focused.
- **Pushing:** push feature branches with `git push -u origin <branch-name>`.
- **Pull requests:** open a PR only when explicitly requested. If a PR template
  exists under `.github/`, follow its structure.

## Coding conventions

_TODO — record project-specific conventions as they are established, e.g.:_

- Formatting / style rules and the tool that enforces them.
- Naming conventions for files, functions, and variables.
- How and when to write tests; the minimum coverage expectation.
- Error-handling and logging patterns.

New code should read like the surrounding code — match its style, naming, and
structure rather than introducing a new one.

## Notes for AI assistants

- This file is the source of truth for how to work here. Keep it up to date:
  when you add tooling, structure, or conventions, update the relevant section
  in the same change.
- When information is missing, inspect the codebase before guessing — and if it
  genuinely isn't there yet, say so rather than inventing it.
