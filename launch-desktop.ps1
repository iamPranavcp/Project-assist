$ErrorActionPreference = 'SilentlyContinue'
$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$healthUrl = 'http://localhost:3001/api/health'
$appUrl = 'http://localhost:3001'

function Test-ServerUp {
  try {
    $resp = Invoke-WebRequest -Uri $healthUrl -UseBasicParsing -TimeoutSec 1
    return ($resp.StatusCode -eq 200)
  } catch {
    return $false
  }
}

if (-not (Test-ServerUp)) {
  $serverEntry = Join-Path $projectRoot 'dist\server\index.js'
  if (-not (Test-Path $serverEntry)) {
    Set-Location $projectRoot
    & npm.cmd run build | Out-Null
  }
  Start-Process -FilePath 'node' -ArgumentList "`"$serverEntry`"" -WorkingDirectory $projectRoot -WindowStyle Hidden
  for ($i = 0; $i -lt 30; $i++) {
    Start-Sleep -Milliseconds 300
    if (Test-ServerUp) { break }
  }
}

$chrome = "$env:ProgramFiles\Google\Chrome\Application\chrome.exe"
$chrome86 = "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe"
$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$edge64 = "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"

if (Test-Path $chrome) {
  Start-Process -FilePath $chrome -ArgumentList "--app=$appUrl"
} elseif (Test-Path $chrome86) {
  Start-Process -FilePath $chrome86 -ArgumentList "--app=$appUrl"
} elseif (Test-Path $edge) {
  Start-Process -FilePath $edge -ArgumentList "--app=$appUrl"
} elseif (Test-Path $edge64) {
  Start-Process -FilePath $edge64 -ArgumentList "--app=$appUrl"
} else {
  Start-Process $appUrl
}
