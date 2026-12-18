# Instructions for AI agents

This repository is **Arsenal (English version)**: a one-command installer for the best Claude Code plugins, plus a "conductor" skill.

- French version: the `arsenal-fr` repository (https://github.com/max656128-star/arsenal-fr). Both repositories must stay identical, point by point: every change here must be carried over there, translated. Only exception: `traduction/` and `hooks/` (interfaces and replies in French) exist only in the French version.
- The tool list lives in 4 files to keep in sync: `install.sh`, `install.ps1`, `README.md`, `skills/arsenal/SKILL.md`.
- We never host someone else's code: the scripts install from the author's repository.
- Before adding a tool, check its exact marketplace and plugin names on its repository.
- `install.ps1` stays ASCII (no accents): Windows PowerShell 5.1 misreads UTF-8 without a BOM.
- Test: `bash -n install.sh` and PowerShell parsing of `install.ps1`.
- No secret or personal data in the repository.
