<div align="center">

# 🧰 Arsenal (English version)

**The best plugins and skills for Claude Code, installed with a single command.**

Just installed Claude Code? Missing some tools? One command, and you have everything.

**English** · [French version](https://github.com/max656128-star/arsenal-fr)

[![MIT License](https://img.shields.io/badge/license-MIT-2ea44f)](LICENSE)
[![Plugins](https://img.shields.io/badge/plugins-39-blue)](#-what-you-install)
[![Claude Code](https://img.shields.io/badge/made%20for-Claude%20Code-d97757)](https://code.claude.com/docs)
[![Other AIs](https://img.shields.io/badge/also-Cursor%20%C2%B7%20Codex%20%C2%B7%20Copilot%20%C2%B7%20Gemini-555)](#-other-ais-cursor-codex-copilot-gemini)

</div>

---

## ⚡ Install in one command

**Claude Code** must already be installed ([official guide](https://code.claude.com/docs)).

**Windows** (PowerShell):

```powershell
irm https://raw.githubusercontent.com/max656128-star/arsenal-en/main/install.ps1 | iex
```

**Mac / Linux** (Terminal):

```bash
curl -fsSL https://raw.githubusercontent.com/max656128-star/arsenal-en/main/install.sh | bash
```

Then **restart Claude Code**. That's it.

> By default, you get the **Essentials** and **Site** packs (29 tools).
> To get everything, see [Choosing your packs](#-choosing-your-packs).

### Or: ask Claude to do it

Paste this sentence into Claude Code:

```text
Install Arsenal: run the install script from https://github.com/max656128-star/arsenal-en that fits my system, then tell me what was installed.
```

---

## 🎯 Why Arsenal?

- **One command** instead of 30 searches and 60 copy-pastes.
- **Only solid tools**: the most-used plugins, chosen to be useful every day.
- **Always the originals**: every plugin is installed from its author's repository. Arsenal keeps no copy, so you always get the latest version.
- **A conductor**: the `arsenal` plugin tells Claude which tool to use at each step. You don't need to remember the names.
- **Built for making websites**: idea → design → code → animations → tests → security → going live.

---

## 📦 What you install

### Essentials pack: for everyone (17)

| Tool | What it does, simply | Author |
|---|---|---|
| [`superpowers`](https://github.com/obra/superpowers) | Gives Claude a method: think, plan, test, check before saying "done" | obra |
| [`frontend-design`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/frontend-design) | Beautiful, original interfaces, not the "made by an AI" look | Anthropic |
| [`feature-dev`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/feature-dev) | Builds a feature step by step: explore, design, code, review | Anthropic |
| [`code-review`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-review) | Reviews your code and finds bugs | Anthropic |
| [`commit-commands`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/commit-commands) | Saves your work to Git in one command (commit, push, pull request) | Anthropic |
| [`security-guidance`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/security-guidance) | Warns you when Claude writes dangerous code | Anthropic |
| [`code-simplifier`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-simplifier) | Makes code simpler and more readable, without breaking anything | Anthropic |
| [`claude-md-management`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-md-management) | Keeps your project's "memory" (CLAUDE.md) up to date | Anthropic |
| [`claude-code-setup`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-code-setup) | Analyzes your project and suggests the right Claude Code settings | Anthropic |
| [`skill-creator`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/skill-creator) | Creates your own skills | Anthropic |
| [`context7`](https://github.com/anthropics/claude-plugins-official/tree/main/external_plugins/context7) | Gives Claude up-to-date library docs (no more outdated code) | Upstash |
| [`blindage`](https://github.com/max656128-star/blindage-en) | Audits, secures and hardens your site, then writes a report | Blindage |
| [`i-have-adhd`](https://github.com/ayghri/i-have-adhd) | Claude gives the answer first, in numbered steps, no fluff | ayghri |
| [`ponytail`](https://github.com/DietrichGebert/ponytail) | Claude writes as little code as possible, without cutting security | Dietrich Gebert |
| [`floorplan`](https://github.com/haydenschmitty/floorplan) | Draws a map of your app, explained in plain words | Hayden Smith |
| [`token-optimizer`](https://github.com/alexgreensh/token-optimizer) | Saves tokens and shows a status band: quality, context, cache, limits | Alex Greenshpun |
| [`arsenal`](skills/arsenal/SKILL.md) | The conductor: picks the right tool at each step | Arsenal |

> `token-optimizer` needs **Python 3**. Its license allows **personal and noncommercial** use, and small businesses (fewer than 5 people and under $20,000 a month): [terms](https://github.com/alexgreensh/token-optimizer/blob/main/LICENSE-SMALL-BUSINESS.md). To remove it: `claude plugin uninstall token-optimizer@alexgreensh-token-optimizer`.

### Site pack: for making beautiful websites (12)

| Tool | What it does, simply | Author |
|---|---|---|
| [`ui-ux-pro-max`](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Picks the style, colors and fonts that fit your kind of site | nextlevelbuilder |
| [`taste-skill`](https://github.com/Leonxlnx/taste-skill) | Adds "taste": art direction, layout, typography | Leonxlnx |
| [`impeccable`](https://github.com/pbakaus/impeccable) | Critiques and polishes an existing interface, detail by detail | pbakaus |
| [`emil`](https://github.com/emilkowalski/skills) | Smooth, pleasant animations, in the right places | Emil Kowalski |
| [`astryx`](https://github.com/meta/astryx) | Builds React interfaces with Meta's design system | Meta |
| [`brag`](https://github.com/latent-spaces/brag) | Turns your project into a launch video, with music | latent-spaces |
| [`web-design-guidelines`](https://github.com/vercel-labs/agent-skills) | Checks accessibility, UX and performance before going live | Vercel |
| [`react-best-practices`](https://github.com/vercel-labs/agent-skills) | React / Next.js best practices for a fast site | Vercel |
| [`playwright`](https://github.com/anthropics/claude-plugins-official/tree/main/external_plugins/playwright) | Claude opens your site in a real browser and tests it | Microsoft |
| [`chrome-devtools-mcp`](https://github.com/ChromeDevTools/chrome-devtools-mcp) | Claude inspects your site in Chrome: errors, network, speed | Chrome DevTools |
| [`cloudflare`](https://github.com/cloudflare/skills) | Puts your site online on Cloudflare (free), with the right settings | Cloudflare |
| [`stripe`](https://github.com/stripe/ai) | Adds Stripe payments properly | Stripe |

> `web-design-guidelines` and `react-best-practices` need **Node.js** ([nodejs.org](https://nodejs.org)). Without Node.js, they are simply skipped.
>
> `astryx` needs **Node.js** and a **React** project. `brag` needs **Node.js 22** or newer.

### Pro pack: to go further (7)

| Tool | What it does, simply | Author |
|---|---|---|
| [`pr-review-toolkit`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/pr-review-toolkit) | A team of reviewers for your pull requests: tests, errors, types | Anthropic |
| [`hookify`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/hookify) | Stops Claude from repeating a mistake, with an automatic rule | Anthropic |
| [`mattpocock-skills`](https://github.com/mattpocock/skills) | Engineering methods: questions before coding, TDD, modeling | Matt Pocock |
| [`claude-security`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-security) | In-depth security audit by a team of agents | Anthropic |
| [`document-skills`](https://github.com/anthropics/skills) | Creates and edits Word, PDF, PowerPoint and Excel files | Anthropic |
| [`claude-mem`](https://github.com/thedotmack/claude-mem) | Claude remembers what you did together, from one session to the next | thedotmack |
| [`rea-video`](https://github.com/JuneYaooo/rea-video) | Breaks down a video shot by shot and explains how to remake it | JuneYaooo |

> **Good to know about `claude-mem`**: it runs in the background, keeps a summary of your sessions on your computer and uses a bit of your Claude plan. It also sends anonymous statistics to its author. To turn them off: `npx claude-mem telemetry disable`.
>
> `rea-video` needs **Python 3.10** or newer and **ffmpeg**.

### Services pack: if you use these services (5)

These tools connect to your account. They will ask you to sign in the first time.

| Tool | What it does, simply | Author |
|---|---|---|
| [`github`](https://github.com/anthropics/claude-plugins-official/tree/main/external_plugins/github) | Manages your GitHub repositories, issues and pull requests | GitHub |
| [`supabase`](https://github.com/supabase-community/supabase-plugin) | Manages your Supabase database | Supabase |
| [`vercel`](https://github.com/vercel/vercel-plugin) | Deploys and monitors your site on Vercel | Vercel |
| [`figma`](https://github.com/figma/mcp-server-guide) | Reads your Figma designs to turn them into code | Figma |
| [`sentry`](https://github.com/getsentry/plugin-claude) | Reads your site's errors in production | Sentry |

---

## 🎛️ Choosing your packs

Available packs: `essentials`, `site`, `pro`, `services`, `all`.

**Windows**:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/max656128-star/arsenal-en/main/install.ps1))) all
```

**Mac / Linux**:

```bash
curl -fsSL https://raw.githubusercontent.com/max656128-star/arsenal-en/main/install.sh | bash -s -- all
```

Replace `all` with the packs you want, separated by spaces: for example `essentials pro`.

> 💡 Every tool adds a bit of text to Claude's memory. If you don't build sites, take only `essentials`.

---

## 🧭 How to use it

After installing, **just talk to Claude normally**. Examples:

- "Build me a website for my restaurant." → the conductor chains: idea, design, code, animations, tests, security, going live.
- "My site looks too AI-made, make it prettier." → `impeccable`, `taste-skill`, `emil`.
- "Secure my site." → `blindage`.
- "Test my site." → `playwright`.
- "Explain how my app works." → `floorplan`.
- "Make a launch video for my site." → `brag`.

Or type `/arsenal` to see the full path.

---

## 🤖 Other AIs (Cursor, Codex, Copilot, Gemini)

Plugins are made for Claude Code. For other AIs, Arsenal installs the **skills** compatible with [`npx skills`](https://github.com/vercel-labs/skills): `frontend-design`, `web-design-guidelines`, `react-best-practices`, `design-taste-frontend`, Emil Kowalski's skills, `i-have-adhd`, `ponytail`, `astryx`, `brag`, `rea-video` and `blindage`.

You need **Node.js** ([nodejs.org](https://nodejs.org)).

**Windows**:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/max656128-star/arsenal-en/main/install.ps1))) other-ai cursor codex
```

**Mac / Linux**:

```bash
curl -fsSL https://raw.githubusercontent.com/max656128-star/arsenal-en/main/install.sh | bash -s -- other-ai cursor codex
```

Replace `cursor codex` with your AIs. Possible names: `cursor`, `codex`, `github-copilot`, `gemini-cli`, `cline`, `zed`… ([full list](https://github.com/vercel-labs/skills/blob/main/docs/agents.md)). With no name, Arsenal installs for Cursor, Codex, Copilot and Gemini.

---

## 🛠️ Managing your plugins

| I want to… | Command (in a terminal) |
|---|---|
| See what is installed | `claude plugin list` |
| Update a plugin | `claude plugin update <name>@<marketplace>` |
| Disable a plugin | `claude plugin disable <name>@<marketplace>` |
| Remove a plugin | `claude plugin uninstall <name>@<marketplace>` |

In Claude Code, you can also type `/plugin` to manage everything from a menu.

---

## 🔒 Security

- The script **only installs** the repositories listed on this page. Nothing else.
- It asks for **no** password and touches no file in your project.
- You can read it before running it: [`install.ps1`](install.ps1) · [`install.sh`](install.sh).
- Each plugin remains its author's responsibility. Arsenal picks them carefully but does not guarantee them.

---

## 🙏 Thanks to the authors

Arsenal only **picks and installs**. All the work comes from the plugin authors: Anthropic, obra, Matt Pocock, nextlevelbuilder, Leonxlnx, pbakaus, Emil Kowalski, Vercel, Upstash, Microsoft, Chrome DevTools, Cloudflare, Stripe, GitHub, Supabase, Figma, Sentry, ayghri, Dietrich Gebert, Hayden Smith, Meta, latent-spaces, thedotmack, JuneYaooo and Alex Greenshpun. Each plugin keeps its own license: see its repository.

---

## 🤝 Contributing

Know a plugin that deserves its place? Read [CONTRIBUTING.md](CONTRIBUTING.md) and suggest it.

## 📄 License

[MIT](LICENSE) for the files in this repository (scripts, guide, conductor).

---

<div align="center">

**Add the badge to your project:**

```markdown
[![Equipped with Arsenal](https://img.shields.io/badge/equipped%20with-Arsenal-d97757)](https://github.com/max656128-star/arsenal-en)
```

[![Equipped with Arsenal](https://img.shields.io/badge/equipped%20with-Arsenal-d97757)](https://github.com/max656128-star/arsenal-en)

</div>
