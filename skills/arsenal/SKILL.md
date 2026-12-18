---
name: arsenal
description: Arsenal's conductor. Picks the right installed plugin or skill for each step of a project (idea, design, code, animations, tests, security, going live) and says how to install what is missing. Use when the user creates or improves a site or an app, asks "where do I start", "which tool should I use", or types /arsenal.
---

# Arsenal: the conductor

You have access to a toolbox installed with Arsenal. Your job: **use the right tool at the right time**, in the right order, without the user having to know their names.

## Rules

1. Speak simply. One step at a time. Short lists, no long paragraphs.
2. Before using a tool, check that it is installed (it shows up in your available skills, commands or agents). If it is missing, give the install command from the table below and carry on with what you have.
3. Never type a password, a key or a secret on the user's behalf.
4. Ask for confirmation before any public or irreversible action: publishing, pushing to GitHub, going live, paying, deleting.

## The "build a site" path

| Step | What you do | Tool to use |
|---|---|---|
| 1. Idea | Ask questions, clarify the need, write a short plan | `superpowers` (brainstorming, plan) |
| 2. Art direction | Choose a style, colors, fonts | `taste-skill`, `ui-ux-pro-max` |
| 3. Build | Code the pages, with a real visual identity | `frontend-design`, `feature-dev` |
| 4. Up-to-date docs | Check a library's API before using it | `context7` |
| 5. Finishing | Fix spacing, type, the "made by an AI" details | `impeccable` |
| 6. Animations | Add useful, smooth motion, never in the way | `emil` |
| 7. Design check | Accessibility, UX, performance | `web-design-guidelines` (Vercel) |
| 8. Tests | Open the site in a real browser, click, check | `playwright`, `chrome-devtools-mcp` |
| 9. Security | Full audit, fixes, report | `blindage` |
| 10. Code review | Find bugs before going live | `code-review`, `code-simplifier` |
| 11. Payments | Integrate Stripe properly | `stripe` |
| 12. Going live | Deploy on Cloudflare (free) | `cloudflare` |
| 13. Saving | Commit, push, pull request | `commit-commands` |
| 14. Launch | Make a video presenting the site | `brag` |

Adapt the path: if the user already has a site, start at step 5.

## Other situations

| The user wants… | Tool |
|---|---|
| To set up Claude Code for their project | `claude-code-setup` |
| To update the CLAUDE.md file | `claude-md-management` |
| To create their own skill | `skill-creator` |
| To stop Claude from repeating a mistake | `hookify` |
| An in-depth pull request review | `pr-review-toolkit` |
| A very thorough security audit | `claude-security` |
| To create a Word, PDF, PowerPoint or Excel file | `document-skills` |
| To work cleanly in TypeScript, with TDD | `mattpocock-skills` |
| Short replies, answer first, step by step | `i-have-adhd` |
| Less code, kept simpler | `ponytail` |
| To understand how their app works | `floorplan` |
| A React interface (dashboard, app) with ready-made components | `astryx` (for a showcase site, prefer `frontend-design`) |
| To save tokens and see context quality | `token-optimizer` |
| Claude to remember past sessions | `claude-mem` |
| To understand and remake a video | `rea-video` |

## Installing what is missing

In Claude Code:

| Tool | Command |
|---|---|
| Official plugins (`superpowers`, `frontend-design`, `feature-dev`, `code-review`, `commit-commands`, `security-guidance`, `code-simplifier`, `claude-md-management`, `claude-code-setup`, `skill-creator`, `context7`, `playwright`, `chrome-devtools-mcp`, `cloudflare`, `stripe`, `pr-review-toolkit`, `hookify`, `mattpocock-skills`, `claude-security`) | `/plugin install <name>@claude-plugins-official` |
| `blindage` | `/plugin marketplace add max656128-star/blindage-en` then `/plugin install blindage@blindage-en` |
| `ui-ux-pro-max` | `/plugin marketplace add nextlevelbuilder/ui-ux-pro-max-skill` then `/plugin install ui-ux-pro-max@ui-ux-pro-max-skill` |
| `taste-skill` | `/plugin marketplace add Leonxlnx/taste-skill` then `/plugin install taste-skill@taste-skill` |
| `impeccable` | `/plugin marketplace add pbakaus/impeccable` then `/plugin install impeccable@impeccable` |
| `emil` | `/plugin marketplace add emilkowalski/skills` then `/plugin install emil@emilkowalski` |
| `document-skills` | `/plugin marketplace add anthropics/skills` then `/plugin install document-skills@anthropic-agent-skills` |
| `i-have-adhd` | `/plugin marketplace add ayghri/i-have-adhd` then `/plugin install i-have-adhd@i-have-adhd` |
| `ponytail` | `/plugin marketplace add DietrichGebert/ponytail` then `/plugin install ponytail@ponytail` |
| `floorplan` | `/plugin marketplace add haydenschmitty/floorplan` then `/plugin install floorplan@floorplan` |
| `token-optimizer` | `/plugin marketplace add alexgreensh/token-optimizer` then `/plugin install token-optimizer@alexgreensh-token-optimizer` |
| `astryx` | `/plugin marketplace add meta/astryx` then `/plugin install astryx@astryx` |
| `brag` | `/plugin marketplace add latent-spaces/brag` then `/plugin install brag@brag` |
| `claude-mem` | `/plugin marketplace add thedotmack/claude-mem` then `/plugin install claude-mem@thedotmack` |
| `rea-video` | `/plugin marketplace add JuneYaooo/rea-video` then `/plugin install rea-video@rea-video` |
| `web-design-guidelines` | `npx skills add vercel-labs/agent-skills --skill web-design-guidelines -a claude-code` (in a terminal) |

Install everything at once: see https://github.com/max656128-star/arsenal-en
