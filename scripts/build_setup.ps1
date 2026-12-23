# Copyright (c) 2026 LoreDub contributors.
# SPDX-License-Identifier: MIT

param(
  [string]$ReleaseTag = "",
  [switch]$UseExistingBuild,
  [switch]$CheckInstaller
)

$ErrorActionPreference = "Stop"
. (Join-Path $PSScriptRoot "invoke_native.ps1")
$CommitSuffix = if ($env:CI_COMMIT_SHORT_SHA) { $env:CI_COMMIT_SHORT_SHA } else { "local" }
$EffectiveTag = if ($ReleaseTag) {
  $ReleaseTag
} elseif ($env:CI_COMMIT_TAG) {
  $env:CI_COMMIT_TAG
} elseif ($env:GITHUB_REF_TYPE -eq "tag") {
  $env:GITHUB_REF_NAME
} else {
  ""
}
$PubspecVersion = (Select-String -Path "pubspec.yaml" -Pattern '^version:\s*([^+\s]+)').Matches.Groups[1].Value
if (-not $PubspecVersion) {
  throw "Could not read the application version from pubspec.yaml."
}
$PackageVersion = if ($EffectiveTag) { $EffectiveTag.TrimStart("v") } else { "$PubspecVersion-$CommitSuffix" }
$BuildVersion = $PubspecVersion

# Each of these is a program, and a program's exit code stops nothing by
# itself: unchecked, a tag whose analysis or tests failed went on to be built
# and published. A line added here goes through Invoke-Native as well.
if (-not $UseExistingBuild) {
  Invoke-Native { flutter config --enable-windows-desktop }
  Invoke-Native { flutter pub get }
  Invoke-Native { dart run tool/ffigen.dart }
  Invoke-Native { flutter analyze --fatal-infos }
  Invoke-Native { flutter test }
  Invoke-Native { flutter build windows --release --build-name $BuildVersion }
}

$ReleaseDirectory = "build\windows\x64\runner\Release"
Get-Item "$ReleaseDirectory\lore_dub.exe" -ErrorAction Stop | Out-Null
$RuntimeFlags = @()
if ($EffectiveTag -or $CheckInstaller) { $RuntimeFlags += "-RequireVulkan" }
Invoke-Native {
  powershell -NoProfile -ExecutionPolicy Bypass -File scripts\prepare_windows_runtime.ps1 `
    -Destination (Join-Path $ReleaseDirectory "runtime") @RuntimeFlags
}

# The machine-wide install first, which is what the runners carry, and then
# the per-user one winget makes by default -- a developer building the
# installer on their own machine usually has it there.
$IsccCandidates = @(
  "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe",
  "$env:ProgramFiles\Inno Setup 6\ISCC.exe",
  "$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe"
)
$Iscc = $IsccCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $Iscc) {
  throw "Inno Setup 6 is not installed: looked in $($IsccCandidates -join ', ')."
}

New-Item -ItemType Directory -Force -Path dist | Out-Null

# ISCC reads no path longer than MAX_PATH, and the bundled Python holds files
# nested some 130 characters below the release directory: from a checkout as
# deep as a worktree under .claude\worktrees\ the compile stopped halfway with
# "The system cannot find the path specified". So the installer is compiled
# through a junction to this checkout at a short path, which the relative
# paths in lore_dub.iss then all begin from. Deleting a junction removes the
# link and nothing it points at.
$ShortRoot = Join-Path ([IO.Path]::GetTempPath()) ("ld-" + [Guid]::NewGuid().ToString("N").Substring(0, 8))
New-Item -ItemType Junction -Path $ShortRoot -Target (Get-Location).Path | Out-Null
try {
  Invoke-Native { & $Iscc "/DAppVersion=$PackageVersion" (Join-Path $ShortRoot "installer\lore_dub.iss") }
} finally {
  [IO.Directory]::Delete($ShortRoot)
}

if ($CheckInstaller) {
  $Setup = Get-Item "dist/LoreDub-$PackageVersion-windows-x64-setup.exe"
  Invoke-Native { & "$PSScriptRoot\test_windows.ps1" -Installer $Setup.FullName }
  $Hash = (Get-FileHash $Setup.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
  "$Hash  $($Setup.Name)" | Set-Content -Encoding Ascii "$($Setup.FullName).sha256"
}
