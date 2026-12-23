# SPDX-License-Identifier: MIT

param([Parameter(Mandatory = $true)] [string]$Installer)

$ErrorActionPreference = "Stop"
. (Join-Path $PSScriptRoot "invoke_native.ps1")
$App = Join-Path ([IO.Path]::GetTempPath()) ("LoreDub-" + [Guid]::NewGuid().ToString("N"))
$Arguments = "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /DIR=`"$App`""
$Setup = Start-Process $Installer -ArgumentList $Arguments -Wait -PassThru
if ($Setup.ExitCode -ne 0) { throw "LoreDub setup failed ($($Setup.ExitCode))" }

foreach ($File in @(
  "lore_dub.exe",
  "runtime\whisper-vulkan\ggml-vulkan.dll",
  "runtime\gigaedge\loredub_edge.exe",
  "runtime\gigaedge\onnxruntime.dll",
  "runtime\python\python.exe",
  "data\flutter_assets\assets\runtime\gigaedge.py"
)) {
  Get-Item (Join-Path $App $File) -ErrorAction Stop
}
Invoke-Native { & "$App\runtime\whisper-vulkan\whisper-cli.exe" --help }
