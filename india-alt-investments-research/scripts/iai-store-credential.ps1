<#
.SYNOPSIS
  Securely store a paid-platform password for the india-alt-investments-research agent.

.DESCRIPTION
  Run THIS YOURSELF, in your own terminal. It prompts for the password interactively
  (never on the command line, never pasted into a chat), encrypts it with Windows DPAPI
  (decryptable only by your Windows user on this machine), and writes:
    %USERPROFILE%\.claude\agent-memory\india-alt-investments-research\secrets\iai-<platform>.cred
  Non-secret metadata (username, login URL) is written alongside in iai-<platform>.meta.json.

  The password is never displayed, logged, or stored in plaintext. Paid platforms are OPTIONAL —
  the agent works fully on free sources (RBI/CCIL/AMFI/IBJA/MCX/NSE) without any of these.

.EXAMPLE
  powershell -File .\iai-store-credential.ps1 -Platform valueresearch -Username you@example.com -LoginUrl https://www.valueresearchonline.com/login/
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory = $true)][ValidateNotNullOrEmpty()][string]$Platform,
  [Parameter(Mandatory = $true)][ValidateNotNullOrEmpty()][string]$Username,
  [string]$LoginUrl = ""
)

$ErrorActionPreference = "Stop"
$Platform = $Platform.ToLower()

$base = Join-Path $env:USERPROFILE ".claude\agent-memory\india-alt-investments-research\secrets"
New-Item -ItemType Directory -Force -Path $base | Out-Null

# Interactive, masked prompt — password never touches argv, the chat, or the screen.
$secure = Read-Host -AsSecureString "Enter password for $Platform (input hidden)"
if ($secure.Length -eq 0) { Write-Error "Empty password — nothing stored."; exit 1 }

# DPAPI-encrypt (user+machine scoped) and persist.
$credPath = Join-Path $base "iai-$Platform.cred"
$secure | ConvertFrom-SecureString | Out-File -Encoding ASCII -FilePath $credPath

# Non-secret metadata (safe to keep in cleartext).
$metaPath = Join-Path $base "iai-$Platform.meta.json"
[pscustomobject]@{ platform = $Platform; username = $Username; login_url = $LoginUrl } |
  ConvertTo-Json | Out-File -Encoding ASCII -FilePath $metaPath

Write-Host "OK: stored encrypted credential for '$Platform' (DPAPI, user-scoped)."
Write-Host "    cred: $credPath"
Write-Host "    meta: $metaPath"
Write-Host "    The password was not displayed or written in plaintext."
