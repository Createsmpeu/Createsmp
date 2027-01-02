$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

$ModpackUrl = "https://github.com/Createsmpeu/Createsmp/releases/download/modpack-v1.0.1/createsmp.zip"
$ExpectedSha256 = "efb78e63a5c4042d39635b45882dbabb96f00dc5d0f72944a2841c0adc192aa6"
$NeoForgeVersion = "21.1.268"
$NeoForgeInstaller = "neoforge-$NeoForgeVersion-installer.jar"

$ClientOnlyMods = @(
  "AmbientSounds_NEOFORGE_v6.3.11_mc1.21.1.jar",
  "authme-neoforge-9.0.1+1.21.1.jar",
  "createbetterfps-1.21.1-1.1.5.jar",
  "entityculling-neoforge-1.12.2-mc1.21.1.jar",
  "ImmediatelyFast-NeoForge-1.6.15+1.21.1.jar",
  "iris-neoforge-1.8.14-beta.1+mc1.21.1.jar",
  "MouseTweaks-neoforge-mc1.21-2.26.1.jar",
  "ok_zoomer-neo-10.0.0-beta.13.jar",
  "simplemenu-1.21.1-2.4.jar",
  "SimpleRPC-4.1.4.jar",
  "skinlayers3d-neoforge-1.11.4-mc1.21.1.jar",
  "sodium-extra-neoforge-0.9.5+mc1.21.1.jar",
  "sodium-neoforge-0.8.13+mc1.21.1.jar",
  "watermedia_youtube_plugin-2.1.2.jar",
  "watermedia-2.1.37.jar",
  "mcqoy-0.4.1+neo-1.21.jar"
)

$ToolDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$DownloadDir = Join-Path $ToolDir "CreateSMP-Downloads"
$ZipPath = Join-Path $DownloadDir "createsmp.zip"
$ExtractDir = Join-Path $DownloadDir "extracted"
$ServerDir = Join-Path $ToolDir "CreateSMP-Server-Pack"

Write-Host ""
Write-Host "=== Create SMP Server Pack Builder ===" -ForegroundColor Cyan
Write-Host "Minecraft: 1.21.1 | NeoForge: $NeoForgeVersion | Java: 21"
Write-Host ""

try {
  $JavaVersionText = (& java -version 2>&1 | Out-String)
} catch {
  throw "Java 21 was not found. Install 64-bit Java 21, reopen this window, and run prepare-server.bat again."
}
if ($JavaVersionText -notmatch 'version "21(?:\.|")') {
  throw ("This pack requires Java 21. Detected Java output: " + $JavaVersionText + " Install 64-bit Java 21 and run the tool again.")
}
Write-Host "Java 21 detected." -ForegroundColor Green

New-Item -ItemType Directory -Path $DownloadDir -Force | Out-Null

if (-not (Test-Path -LiteralPath $ZipPath)) {
  Write-Host "Downloading the 437 MiB client modpack from the Create SMP GitHub Release..."
  Invoke-WebRequest -Uri $ModpackUrl -OutFile $ZipPath -UseBasicParsing -TimeoutSec 3600
}

Write-Host "Verifying the downloaded archive..."
$ActualSha256 = (Get-FileHash -LiteralPath $ZipPath -Algorithm SHA256).Hash.ToLowerInvariant()
if ($ActualSha256 -ne $ExpectedSha256) {
  throw "The modpack checksum does not match the published GitHub Release. Delete the downloaded ZIP and run again."
}
Write-Host "Checksum verified." -ForegroundColor Green

if (Test-Path -LiteralPath $ServerDir) {
  throw "The output folder already exists: $ServerDir. Move or rename it first so no existing world or server files are overwritten."
}
if (Test-Path -LiteralPath $ExtractDir) {
  Remove-Item -LiteralPath $ExtractDir -Recurse -Force
}
New-Item -ItemType Directory -Path $ExtractDir -Force | Out-Null

Write-Host "Extracting the client modpack..."
Expand-Archive -LiteralPath $ZipPath -DestinationPath $ExtractDir -Force

$SourceRoot = Join-Path $ExtractDir "createsmp"
$ModSource = Join-Path $SourceRoot "mods"
$ConfigSource = Join-Path $SourceRoot "config"
if (-not (Test-Path -LiteralPath $ModSource)) {
  throw "The expected createsmp/mods folder was not found inside the archive."
}

New-Item -ItemType Directory -Path (Join-Path $ServerDir "mods") -Force | Out-Null
$AllMods = @(Get-ChildItem -LiteralPath $ModSource -Filter "*.jar" -File)
if ($AllMods.Count -ne 116) {
  throw "Expected 116 source mod JARs, found $($AllMods.Count). The source archive may have changed."
}
$ServerMods = @($AllMods | Where-Object { $ClientOnlyMods -notcontains $_.Name })
foreach ($Mod in $ServerMods) {
  Copy-Item -LiteralPath $Mod.FullName -Destination (Join-Path $ServerDir "mods")
}
if ($ServerMods.Count -ne 100) {
  throw "Expected 100 server mod candidates after filtering, found $($ServerMods.Count)."
}

$ConfigCopied = 0
if (Test-Path -LiteralPath $ConfigSource) {
  $ConfigFiles = Get-ChildItem -LiteralPath $ConfigSource -Recurse -File
  foreach ($File in $ConfigFiles) {
    $Name = $File.Name.ToLowerInvariant()
    if ($Name -match "client" -or $Name.EndsWith(".bak")) { continue }
    if ($Name -match "^(authme|ambientsounds|entityculling|iris|sodium|mousetweaks|ok_zoomer|simplemenu|simplerpc|skinlayers3d|immediatelyfast|watermedia|mcqoy)") { continue }
    $Relative = $File.FullName.Substring($ConfigSource.Length).TrimStart([char[]]@('\','/'))
    $Destination = Join-Path (Join-Path $ServerDir "config") $Relative
    $Parent = Split-Path -Parent $Destination
    New-Item -ItemType Directory -Path $Parent -Force | Out-Null
    Copy-Item -LiteralPath $File.FullName -Destination $Destination
    $ConfigCopied++
  }
}

$InstallerPath = Join-Path $ServerDir $NeoForgeInstaller
$InstallerUrl = "https://maven.neoforged.net/releases/net/neoforged/neoforge/$NeoForgeVersion/$NeoForgeInstaller"
Write-Host "Downloading the official NeoForge $NeoForgeVersion installer..."
Invoke-WebRequest -Uri $InstallerUrl -OutFile $InstallerPath -UseBasicParsing -TimeoutSec 3600

Write-Host "Installing the NeoForge dedicated server. An internet connection is required..."
Push-Location $ServerDir
try {
  & java -jar $NeoForgeInstaller --installServer
  if ($LASTEXITCODE -ne 0) {
    throw "NeoForge installer failed with exit code $LASTEXITCODE. Check the installer log."
  }
} finally {
  Pop-Location
}

$JvmArgs = Join-Path $ServerDir "user_jvm_args.txt"
if (Test-Path -LiteralPath $JvmArgs) {
  @("# Create SMP default heap. Adjust to your machine's physical RAM.", "-Xms2G", "-Xmx6G") |
    Set-Content -LiteralPath $JvmArgs -Encoding ASCII
}

@"
@echo off
setlocal
if not exist "run.bat" (
  echo ERROR: NeoForge is not installed. Run the setup tool again.
  pause
  exit /b 1
)
if not exist "eula.txt" (
  echo First run: starting NeoForge once to create eula.txt...
  call run.bat nogui
  echo Read the Minecraft EULA. If you agree, change eula=false to eula=true in eula.txt.
  pause
  exit /b 0
)
findstr /i /c:"eula=true" eula.txt >nul
if errorlevel 1 (
  echo Read the Minecraft EULA and set eula=true only if you agree.
  pause
  exit /b 1
)
call run.bat nogui
"@ | Set-Content -LiteralPath (Join-Path $ServerDir "start-server.bat") -Encoding ASCII

@"
# Copy settings into server.properties after the first run and adjust to your needs.
motd=Create SMP
server-port=25565
server-ip=
online-mode=false
white-list=true
max-players=10
view-distance=8
simulation-distance=6
enable-command-block=false
pvp=true
"@ | Set-Content -LiteralPath (Join-Path $ServerDir "server.properties.example") -Encoding ASCII

$ClientOnlyMods | Set-Content -LiteralPath (Join-Path $ServerDir "CLIENT-ONLY-REMOVED.txt") -Encoding UTF8
$ServerMods.Name | Sort-Object | Set-Content -LiteralPath (Join-Path $ServerDir "SERVER-MODS.txt") -Encoding UTF8

@"
# Create SMP Server Pack

- Minecraft: 1.21.1
- NeoForge: $NeoForgeVersion
- Java: 21
- Source mod JARs: $($AllMods.Count)
- Server mod candidates: $($ServerMods.Count)
- Removed client-only mods: $($ClientOnlyMods.Count)
- Config files copied: $ConfigCopied

## Next steps

1. Open this folder: $ServerDir
2. Run run.bat once if eula.txt is not present.
3. Read the Minecraft EULA. If you agree, set eula=true in eula.txt.
4. Review server.properties.example and apply the settings to server.properties.
5. Start with start-server.bat.

The server pack has not yet been boot-tested in a live dedicated-server runtime. If startup fails, send logs/latest.log and any crash report for diagnosis.

GitHub stores files; it does not keep this Minecraft server running 24/7. Use a continuously powered PC or a dedicated server host. Do not upload worlds, passwords, tokens, SSH keys, or other secrets to the public repository.
"@ | Set-Content -LiteralPath (Join-Path $ServerDir "README.txt") -Encoding UTF8

Write-Host ""
Write-Host "SUCCESS: Server pack prepared in:" -ForegroundColor Green
Write-Host $ServerDir -ForegroundColor Green
Write-Host "Included $($ServerMods.Count) mod JARs; excluded $($ClientOnlyMods.Count) client-only mods."
Write-Host "The EULA was NOT accepted automatically. Review and accept it manually if you agree."
Write-Host "Run run.bat once, then set eula=true only after reading the EULA."
