#!/usr/bin/env bash
# Arsenal: installs the best Claude Code plugins in one command.
# Every plugin is installed from its author's repository. Arsenal hosts no copy of any of them.
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/MAXRUSE/arsenal-en/main/install.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/MAXRUSE/arsenal-en/main/install.sh | bash -s -- all
#   curl -fsSL https://raw.githubusercontent.com/MAXRUSE/arsenal-en/main/install.sh | bash -s -- other-ai cursor codex
#
# Packs: essentials, site, pro, services, all (default: essentials + site)

set -u

ARSENAL_REPO="MAXRUSE/arsenal-en"
BLINDAGE_REPO="MAXRUSE/blindage-en"

# pack|plugin@marketplace|marketplace repository
PLUGINS="
essentials|superpowers@claude-plugins-official|anthropics/claude-plugins-official
essentials|frontend-design@claude-plugins-official|anthropics/claude-plugins-official
essentials|feature-dev@claude-plugins-official|anthropics/claude-plugins-official
essentials|code-review@claude-plugins-official|anthropics/claude-plugins-official
essentials|commit-commands@claude-plugins-official|anthropics/claude-plugins-official
essentials|security-guidance@claude-plugins-official|anthropics/claude-plugins-official
essentials|code-simplifier@claude-plugins-official|anthropics/claude-plugins-official
essentials|claude-md-management@claude-plugins-official|anthropics/claude-plugins-official
essentials|claude-code-setup@claude-plugins-official|anthropics/claude-plugins-official
essentials|skill-creator@claude-plugins-official|anthropics/claude-plugins-official
essentials|context7@claude-plugins-official|anthropics/claude-plugins-official
essentials|blindage@blindage-en|${BLINDAGE_REPO}
essentials|i-have-adhd@i-have-adhd|ayghri/i-have-adhd
essentials|ponytail@ponytail|DietrichGebert/ponytail
essentials|floorplan@floorplan|haydenschmitty/floorplan
essentials|token-optimizer@alexgreensh-token-optimizer|alexgreensh/token-optimizer
essentials|arsenal@arsenal-en|${ARSENAL_REPO}
site|ui-ux-pro-max@ui-ux-pro-max-skill|nextlevelbuilder/ui-ux-pro-max-skill
site|taste-skill@taste-skill|Leonxlnx/taste-skill
site|impeccable@impeccable|pbakaus/impeccable
site|emil@emilkowalski|emilkowalski/skills
site|astryx@astryx|meta/astryx
site|brag@brag|latent-spaces/brag
site|playwright@claude-plugins-official|anthropics/claude-plugins-official
site|chrome-devtools-mcp@claude-plugins-official|anthropics/claude-plugins-official
site|cloudflare@claude-plugins-official|anthropics/claude-plugins-official
site|stripe@claude-plugins-official|anthropics/claude-plugins-official
pro|pr-review-toolkit@claude-plugins-official|anthropics/claude-plugins-official
pro|hookify@claude-plugins-official|anthropics/claude-plugins-official
pro|mattpocock-skills@claude-plugins-official|anthropics/claude-plugins-official
pro|claude-security@claude-plugins-official|anthropics/claude-plugins-official
pro|document-skills@anthropic-agent-skills|anthropics/skills
pro|claude-mem@thedotmack|thedotmack/claude-mem
pro|rea-video@rea-video|JuneYaooo/rea-video
services|github@claude-plugins-official|anthropics/claude-plugins-official
services|supabase@claude-plugins-official|anthropics/claude-plugins-official
services|vercel@claude-plugins-official|anthropics/claude-plugins-official
services|figma@claude-plugins-official|anthropics/claude-plugins-official
services|sentry@claude-plugins-official|anthropics/claude-plugins-official
"

# Skills installed with "npx skills" for other AIs (Cursor, Codex, Copilot, Gemini...)
# repository|skills (space-separated, '*' = all)
OTHER_AI_SKILLS="
anthropics/skills|frontend-design
vercel-labs/agent-skills|web-design-guidelines vercel-react-best-practices
Leonxlnx/taste-skill|design-taste-frontend
emilkowalski/skills|*
ayghri/i-have-adhd|i-have-adhd
DietrichGebert/ponytail|ponytail
meta/astryx|astryx
latent-spaces/brag|brag
JuneYaooo/rea-video|rea-video
${BLINDAGE_REPO}|blindage
"

ok=0; failed=0; failed_list=""

say()  { printf '%s\n' "$*"; }
good() { printf '  \033[32m✔\033[0m %s\n' "$*"; }
bad()  { printf '  \033[31m✘\033[0m %s\n' "$*"; }

install_other_ai() {
  set -f  # keep "*" literal
  shift
  agents="$*"
  [ -z "$agents" ] && agents="cursor codex github-copilot gemini-cli"
  if ! command -v npx >/dev/null 2>&1; then
    say "Node.js is required for other AIs: install it from https://nodejs.org then run again."
    exit 1
  fi
  say "Arsenal: installing skills for: $agents"
  echo "$OTHER_AI_SKILLS" | while IFS='|' read -r repo skills; do
    [ -z "$repo" ] && continue
    # shellcheck disable=SC2086
    if npx -y skills add "$repo" -g -a $agents -s $skills -y </dev/null; then
      good "$repo"
    else
      bad "$repo"
    fi
  done
  say "Done. Restart your AI to load the skills."
  exit 0
}

[ "${1:-}" = "other-ai" ] && install_other_ai "$@"

packs="${*:-essentials site}"
[ "$packs" = "all" ] && packs="essentials site pro services"

for p in $packs; do
  case "$p" in
    essentials|site|pro|services) ;;
    *) say "Unknown pack: $p (choices: essentials, site, pro, services, all, other-ai)"; exit 1 ;;
  esac
done

# The Claude desktop app ships Claude Code but does not add the "claude" command to PATH:
# find it and add it, for this script only.
find_claude() {
  command -v claude >/dev/null 2>&1 && return 0
  for exe in "${CLAUDE_CODE_EXECPATH:-}" "$HOME/.local/bin/claude" \
             "$HOME/Library/Application Support/Claude/claude-code"/*/claude.app/Contents/MacOS/claude \
             "$HOME/Library/Application Support/Claude/claude-code"/*/claude; do
    if [ -f "$exe" ] && [ -x "$exe" ]; then
      PATH="$(dirname "$exe"):$PATH"; export PATH
      command -v claude >/dev/null 2>&1 && return 0
    fi
  done
  return 1
}

if ! find_claude; then
  say "Claude Code is not installed ('claude' command not found)."
  say "Install it first: https://code.claude.com/docs"
  exit 1
fi

say "Arsenal: installing packs: $packs"
say ""

added=" "
echo "$PLUGINS" | {
  while IFS='|' read -r pack plugin market; do
    [ -z "$pack" ] && continue
    case " $packs " in *" $pack "*) ;; *) continue ;; esac

    case "$added" in
      *" $market "*) ;;
      *)
        claude plugin marketplace add "$market" </dev/null >/dev/null 2>&1
        added="$added$market "
        ;;
    esac

    if claude plugin install "$plugin" --scope user -y </dev/null >/dev/null 2>&1 \
       || claude plugin install "$plugin" --scope user </dev/null >/dev/null 2>&1; then
      good "$plugin"; ok=$((ok + 1))
    else
      bad "$plugin"; failed=$((failed + 1)); failed_list="$failed_list $plugin"
    fi
  done

  case " $packs " in
    *" site "*)
      if command -v npx >/dev/null 2>&1; then
        npx -y skills add vercel-labs/agent-skills -g -a claude-code -s web-design-guidelines vercel-react-best-practices -y </dev/null >/dev/null 2>&1
        # "skills" reports success even when a name does not exist: check the files
        for s in web-design-guidelines vercel-react-best-practices; do
          if [ -f "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills/$s/SKILL.md" ]; then
            good "$s (Vercel)"; ok=$((ok + 1))
          else
            bad "$s (Vercel)"; failed=$((failed + 1)); failed_list="$failed_list $s"
          fi
        done
      else
        say "  (Vercel skills skipped: Node.js is not installed)"
      fi
      ;;
  esac

  say ""
  say "Installed: $ok   Failed: $failed"
  if [ "$failed" -gt 0 ]; then
    say "Failed:$failed_list"
    say "Retry one by one in Claude Code: /plugin install <name>"
  fi
  say "Done. Restart Claude Code to load the plugins."
}
