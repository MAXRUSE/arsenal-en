# Arsenal: installs the best Claude Code plugins in one command (Windows PowerShell).
# Every plugin is installed from its author's repository. Arsenal hosts no copy of any of them.
#
# Usage:
#   irm https://raw.githubusercontent.com/MAXRUSE/arsenal-en/main/install.ps1 | iex
#   & ([scriptblock]::Create((irm https://raw.githubusercontent.com/MAXRUSE/arsenal-en/main/install.ps1))) all
#   & ([scriptblock]::Create((irm https://raw.githubusercontent.com/MAXRUSE/arsenal-en/main/install.ps1))) other-ai cursor codex
#
# Packs: essentials, site, pro, services, all (default: essentials + site)

param([Parameter(ValueFromRemainingArguments = $true)][string[]]$Packs)

$ArsenalRepo  = 'MAXRUSE/arsenal-en'
$BlindageRepo = 'MAXRUSE/blindage-en'

# pack|plugin@marketplace|marketplace repository
$Plugins = @"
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
essentials|blindage@blindage-en|$BlindageRepo
essentials|i-have-adhd@i-have-adhd|ayghri/i-have-adhd
essentials|ponytail@ponytail|DietrichGebert/ponytail
essentials|floorplan@floorplan|haydenschmitty/floorplan
essentials|token-optimizer@alexgreensh-token-optimizer|alexgreensh/token-optimizer
essentials|arsenal@arsenal-en|$ArsenalRepo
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
"@

# Skills installed with "npx skills" for other AIs (Cursor, Codex, Copilot, Gemini...)
# repository|skills (space-separated, '*' = all)
$OtherAiSkills = @"
anthropics/skills|frontend-design
vercel-labs/agent-skills|web-design-guidelines vercel-react-best-practices
Leonxlnx/taste-skill|design-taste-frontend
emilkowalski/skills|*
ayghri/i-have-adhd|i-have-adhd
DietrichGebert/ponytail|ponytail
meta/astryx|astryx
latent-spaces/brag|brag
JuneYaooo/rea-video|rea-video
$BlindageRepo|blindage
"@

function Write-Ok($t)  { Write-Host "  [OK] $t" -ForegroundColor Green }
function Write-Bad($t) { Write-Host "  [X]  $t" -ForegroundColor Red }

# The Claude desktop app ships Claude Code but does not add the 'claude' command to PATH:
# find it and add it, for this window only.
function Find-Claude {
  if (Get-Command claude -ErrorAction SilentlyContinue) { return $true }
  $exes = @($env:CLAUDE_CODE_EXECPATH, (Join-Path $HOME '.local\bin\claude.exe'))
  $exes += Get-Item "$env:LOCALAPPDATA\Claude-Data\*\claude-code", "$env:APPDATA\Claude\claude-code" -ErrorAction SilentlyContinue |
    ForEach-Object { Get-ChildItem $_.FullName -Filter claude.exe -Recurse -File -ErrorAction SilentlyContinue } |
    Sort-Object LastWriteTime -Descending | ForEach-Object { $_.FullName }
  foreach ($exe in $exes) {
    if ($exe -and (Test-Path $exe)) {
      $env:PATH = (Split-Path $exe) + ';' + $env:PATH
      return [bool](Get-Command claude -ErrorAction SilentlyContinue)
    }
  }
  return $false
}

function Install-Arsenal {
  param([string[]]$Packs)

  if (-not $Packs -or $Packs.Count -eq 0) { $Packs = @('essentials', 'site') }

  if ($Packs[0] -eq 'other-ai') {
    $agents = @($Packs | Select-Object -Skip 1)
    if ($agents.Count -eq 0) { $agents = @('cursor', 'codex', 'github-copilot', 'gemini-cli') }
    if (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
      Write-Host 'Node.js is required for other AIs: install it from https://nodejs.org then run again.'
      return
    }
    Write-Host "Arsenal: installing skills for: $($agents -join ' ')"
    foreach ($line in ($OtherAiSkills -split "`r?`n")) {
      if (-not $line.Trim()) { continue }
      $repo, $skills = $line.Split('|')
      $cmd = @('-y', 'skills', 'add', $repo, '-g', '-a') + $agents + @('-s') + $skills.Split(' ') + @('-y')
      & npx @cmd
      if ($LASTEXITCODE -eq 0) { Write-Ok $repo } else { Write-Bad $repo }
    }
    Write-Host 'Done. Restart your AI to load the skills.'
    return
  }

  if ($Packs.Count -eq 1 -and $Packs[0] -eq 'all') { $Packs = @('essentials', 'site', 'pro', 'services') }

  foreach ($p in $Packs) {
    if (@('essentials', 'site', 'pro', 'services') -notcontains $p) {
      Write-Host "Unknown pack: $p (choices: essentials, site, pro, services, all, other-ai)"
      return
    }
  }

  if (-not (Find-Claude)) {
    Write-Host "Claude Code is not installed ('claude' command not found)."
    Write-Host "Install it first: https://code.claude.com/docs"
    return
  }

  Write-Host "Arsenal: installing packs: $($Packs -join ' ')"
  Write-Host ''

  $added = @{}
  $ok = 0
  $failed = @()

  foreach ($line in ($Plugins -split "`r?`n")) {
    if (-not $line.Trim()) { continue }
    $pack, $plugin, $market = $line.Split('|')
    if ($Packs -notcontains $pack) { continue }

    if (-not $added.ContainsKey($market)) {
      & claude plugin marketplace add $market *> $null
      $added[$market] = $true
    }

    & claude plugin install $plugin --scope user -y *> $null
    if ($LASTEXITCODE -ne 0) { & claude plugin install $plugin --scope user *> $null }
    if ($LASTEXITCODE -eq 0) { Write-Ok $plugin; $ok++ } else { Write-Bad $plugin; $failed += $plugin }
  }

  if ($Packs -contains 'site') {
    if (Get-Command npx -ErrorAction SilentlyContinue) {
      $skills = @('web-design-guidelines', 'vercel-react-best-practices')
      & npx -y skills add vercel-labs/agent-skills -g -a claude-code -s $skills -y *> $null
      # 'skills' reports success even when a name does not exist: check the files
      $claudeDir = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
      foreach ($s in $skills) {
        if (Test-Path (Join-Path $claudeDir "skills\$s\SKILL.md")) { Write-Ok "$s (Vercel)"; $ok++ }
        else { Write-Bad "$s (Vercel)"; $failed += $s }
      }
    } else {
      Write-Host '  (Vercel skills skipped: Node.js is not installed)'
    }
  }

  Write-Host ''
  Write-Host "Installed: $ok   Failed: $($failed.Count)"
  if ($failed.Count -gt 0) {
    Write-Host "Failed: $($failed -join ' ')"
    Write-Host 'Retry one by one in Claude Code: /plugin install <name>'
  }
  Write-Host 'Done. Restart Claude Code to load the plugins.'
}

if (-not $Packs -and $args) { $Packs = $args }
Install-Arsenal -Packs $Packs
