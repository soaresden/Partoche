# Publie une release GitHub de Partoche And Prof avec l'APK, via gh (GitHub CLI) : pas de jeton à gérer.
#   powershell -ExecutionPolicy Bypass -File tools\release.ps1            -> version lue dans android\app\build.gradle
#   powershell -ExecutionPolicy Bypass -File tools\release.ps1 -Clean     -> supprime d'abord toutes les anciennes releases
# Une seule fois par PC : winget install GitHub.cli, puis gh auth login (connexion dans le navigateur).
param([string]$Version = '', [switch]$Clean)
$ErrorActionPreference = 'Stop'
$repo = 'soaresden/Partoche'
$root = Split-Path -Parent $PSScriptRoot
if (-not $Version) {
  $m = Select-String -Path (Join-Path $root 'android\app\build.gradle') -Pattern "versionName\s+'([^']+)'"
  $Version = $m.Matches[0].Groups[1].Value
}
# APK : dossier release\ du dépôt (ignoré par git, comme tous les .apk)
$apk = Join-Path $root "release\Partoche And Prof $Version.apk"
if (-not (Test-Path $apk)) { throw "APK introuvable : $apk (compile-le avec tools\build-apk.ps1)" }

# gh : connexion gardée par gh lui-même ; un vieux jeton dans l'environnement passerait devant, on l'ignore
$gh = (Get-Command gh -ErrorAction SilentlyContinue).Source
if (-not $gh) { $gh = 'C:\Program Files\GitHub CLI\gh.exe' }
if (-not (Test-Path $gh)) { throw 'GitHub CLI absent : winget install GitHub.cli, puis gh auth login' }
$env:GITHUB_TOKEN = $null; $env:GH_TOKEN = $null
function Invoke-Gh { & $gh @args; if ($LASTEXITCODE -ne 0) { throw "gh $($args[0]) $($args[1]) a échoué ($LASTEXITCODE). Si c'est la connexion : gh auth login" } }
Invoke-Gh auth status --hostname github.com | Out-Null

# -Clean : toutes les anciennes releases ; sinon seulement la même version déjà publiée (on la remplace)
$tags = @(Invoke-Gh release list -R $repo --limit 100 --json tagName --jq '.[].tagName')
foreach ($t in $tags) {
  if (-not $t -or -not ($Clean -or $t -eq "v$Version")) { continue }
  Write-Host "Suppression de $t"
  Invoke-Gh release delete $t -R $repo --yes
  & $gh api -X DELETE "repos/$repo/git/refs/tags/$t" --silent   # un brouillon n'a pas de tag : échec sans gravité
}

$apkUrl = "https://github.com/$repo/releases/latest/download/Partoche.apk"
$notes = @"
## 📱 Télécharger l'appli (tablette Android de l'élève)
**➡️ [Partoche.apk]($apkUrl)**

## 🚀 Première fois ? Le mode d'emploi pas à pas
https://soaresden.github.io/Partoche/demarrer.html

## 🧑‍🏫 Page du prof (ordinateur ou iPad, rien à installer)
https://soaresden.github.io/Partoche/
"@
# nom fixe « Partoche.apk » : le lien …/releases/latest/download/Partoche.apk marche toujours
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('partoche-' + [guid]::NewGuid())
New-Item -ItemType Directory $tmp | Out-Null
try {
  $asset = Join-Path $tmp 'Partoche.apk'; $notesFile = Join-Path $tmp 'notes.md'
  Copy-Item $apk $asset
  [IO.File]::WriteAllText($notesFile, $notes, (New-Object System.Text.UTF8Encoding($false)))
  $url = Invoke-Gh release create "v$Version" $asset -R $repo --target main --title "Partoche And Prof $Version" --notes-file $notesFile --latest
} finally { Remove-Item -Recurse -Force $tmp }
Write-Host "Release créée : $url"
Write-Host "APK envoyé. Lien direct à donner aux élèves : $apkUrl (peut pointer 1 ou 2 minutes sur l'ancienne version)"
