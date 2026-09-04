<#
HACKIT snapshot automation
Copyright (C) 2026 StarshipCaptainNemo

This file is part of HACKIT and is licensed under the GNU General Public License,
version 3 or (at your option) any later version. See LICENSE.TXT for details.

SPDX-License-Identifier: GPL-3.0-or-later
#>

$root = $PSScriptRoot
$backupRoot = Join-Path $root 'backup'
$sources = @(
    [PSCustomObject]@{ Name = 'hackit.bas'; Path = (Join-Path $root 'hackit.bas') }
    [PSCustomObject]@{ Name = 'hackit-help.txt'; Path = (Join-Path $root 'hackit-help.txt') }
    [PSCustomObject]@{ Name = 'hackit-identifier-cache.txt'; Path = (Join-Path $root 'hackit-identifier-cache.txt') }
    [PSCustomObject]@{ Name = 'README.md'; Path = (Join-Path $root 'README.md') }
    [PSCustomObject]@{ Name = 'LICENSE.TXT'; Path = (Join-Path $root 'LICENSE.TXT') }
    [PSCustomObject]@{ Name = 'buildit.ps1'; Path = (Join-Path $root 'buildit.ps1') }
    [PSCustomObject]@{ Name = 'changelog.md'; Path = (Join-Path $root 'changelog.md') }
)
$today = Get-Date -Format 'yyyyMMdd'
$highest = 0

Get-ChildItem $backupRoot -File -Filter "$today-* hackit.zip" |
    ForEach-Object {
        if ($_.Name -match "^$today-(\d+) hackit\.zip$") {
            $highest = [Math]::Max($highest, [int]$Matches[1])
        }
    }

$id = "$today-$($highest + 1)"
$snapshotName = "$id hackit"
$snapshotFolder = Join-Path $backupRoot $snapshotName
$snapshotZip = Join-Path $backupRoot "$snapshotName.zip"

foreach ($sourceEntry in $sources) {
    $source = $sourceEntry.Path
    if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
        throw "Source file not found: $source"
    }
}
if (Test-Path -LiteralPath $snapshotFolder) {
    throw "Snapshot folder already exists: $snapshotFolder"
}
if (Test-Path -LiteralPath $snapshotZip) {
    throw "Snapshot archive already exists: $snapshotZip"
}

New-Item -ItemType Directory -Path $snapshotFolder | Out-Null

foreach ($sourceEntry in $sources) {
    $source = $sourceEntry.Path
    $snapshotFile = Join-Path $snapshotFolder $sourceEntry.Name
    Copy-Item -LiteralPath $source -Destination $snapshotFile
    $sourceHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $source).Hash
    $snapshotHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $snapshotFile).Hash
    if ($sourceHash -ne $snapshotHash) {
        throw "Snapshot copy verification failed: $($sourceEntry.Name)"
    }
}

Compress-Archive -LiteralPath $snapshotFolder `
    -DestinationPath $snapshotZip -CompressionLevel Optimal

if (-not (Test-Path -LiteralPath $snapshotZip -PathType Leaf)) {
    throw 'Snapshot archive creation failed.'
}

Write-Host "Snapshot $id ready:"
Write-Host "  $snapshotFolder"
Write-Host "  $snapshotZip"
