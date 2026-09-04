<#
HACKIT build automation
Copyright (C) 2026 StarshipCaptainNemo

This file is part of HACKIT and is licensed under the GNU General Public License,
version 3 or (at your option) any later version. See LICENSE.TXT for details.

SPDX-License-Identifier: GPL-3.0-or-later
#>

$root = $PSScriptRoot
$today = Get-Date -Format 'yyyyMMdd'
$highest = 0
Get-ChildItem "$root\backup" -File -Filter "$today-* hackit.zip" |
    ForEach-Object {
        if ($_.Name -match "^$today-(\d+) hackit\.zip$") {
            $highest = [Math]::Max($highest, [int]$Matches[1])
        }
    }
$id = "$today-$($highest + 1)"
Set-Content "$root\snapshotid.bi" "#DEFINE SNAPSHOTID `"$id`"" -Encoding ascii

& 'D:\Coding\Tools\FreeBASIC\fbc64.exe' "$root\hackit.bas" -x "$root\build\hackit.exe"

$exitCode = $LASTEXITCODE
if ($exitCode -eq 0) {
    Copy-Item "$root\hackit-help.txt" "$root\build\hackit-help.txt" -Force
    if (-not (Test-Path -LiteralPath "$root\build\hackit-identifier-cache.txt" -PathType Leaf)) {
        Copy-Item "$root\hackit-identifier-cache.txt" "$root\build\hackit-identifier-cache.txt"
    }
    Copy-Item "$root\changelog.md" "$root\build\changelog.md" -Force
    Copy-Item "$root\README.md" "$root\build\README.md" -Force
    Copy-Item "$root\LICENSE.TXT" "$root\build\LICENSE.TXT" -Force
}

exit $exitCode
