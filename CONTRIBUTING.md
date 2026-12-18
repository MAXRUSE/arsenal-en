# Contributing to Arsenal

Thank you! Arsenal stays useful because it stays **short**: only the best tools.

## Suggesting a plugin or a skill

Open a "Suggest a tool" issue with:

| Info | Example |
|---|---|
| Repository name and link | `owner/repo` |
| Official install command | copied from the author's README |
| What it does, in one simple sentence | "Tests your site in a real browser" |
| Target pack | essentials, site, pro or services |
| License | MIT, Apache-2.0… |

## Criteria to get into Arsenal

- [ ] Public repository, maintained (updated in the last 6 months).
- [ ] Clear license. If it has limits (noncommercial use, for example), they are written in the README.
- [ ] Official install command that works.
- [ ] Useful to many people, not to a rare case.
- [ ] Does not duplicate a tool already included.
- [ ] No hidden data collection, no dubious script.

## Editing the list

The list lives in **4 places**, to keep identical:

| File | What |
|---|---|
| `install.sh` | `PLUGINS` and `OTHER_AI_SKILLS` variables |
| `install.ps1` | `$Plugins` and `$OtherAiSkills` variables |
| `README.md` | pack tables |
| `skills/arsenal/SKILL.md` | path and install commands |

And the French version: the [arsenal-fr](https://github.com/max656128-star/arsenal-fr) repository. Every change must be made in both repositories.

## Rules

- Never copy someone else's code: always install from the author's repository.
- Never put a secret, a key or personal data in the repository.
- Short sentences, simple words.
