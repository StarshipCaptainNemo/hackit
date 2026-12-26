<#
HACKIT build automation
Copyright (C) 2026 StarshipCaptainNemo

This file is part of HACKIT and is licensed under the GNU General Public License,
version 3 or (at your option) any later version. See LICENSE.TXT for details.

SPDX-License-Identifier: GPL-3.0-or-later
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$root = $PSScriptRoot
$buildRoot = Join-Path $root 'build'
$buildArchiveRoot = Join-Path $buildRoot 'archive'
$legacyArchiveRoot = Join-Path $root 'source\archive'
$releaseRoot = Join-Path $root 'releases'
$today = Get-Date -Format 'yyyyMMdd'
$existingAuthorName = ''
$oldBuildId = ''
$rebuildExistingBuild = $false

if (-not (Test-Path -LiteralPath $buildRoot -PathType Container)) {
    New-Item -ItemType Directory -Path $buildRoot | Out-Null
}

$escapedToday = [regex]::Escape($today)
$legacyHighest = 0
$sourceArchiveExists = $false
if (Test-Path -LiteralPath $legacyArchiveRoot -PathType Container) {
    $sourceArchives = @(Get-ChildItem -LiteralPath $legacyArchiveRoot `
        -File -Filter '* hackit.zip')
    $sourceArchiveExists = ($sourceArchives.Count -gt 0)
    $sourceArchives |
        ForEach-Object {
            if ($_.Name -match "^$escapedToday-(\d+) hackit\.zip$") {
                $legacyHighest = [Math]::Max($legacyHighest, [int]$Matches[1])
            }
        }
}

$oldBuildItems = @(Get-ChildItem -LiteralPath $buildRoot -Force |
    Where-Object { -not ($_.PSIsContainer -and $_.Name -eq 'archive') })
if ($oldBuildItems.Count -gt 0) {
    $oldExecutable = Join-Path $buildRoot 'hackit.exe'
    if (-not (Test-Path -LiteralPath $oldExecutable -PathType Leaf)) {
        throw "Existing build has no executable: $oldExecutable"
    }
    $oldVersionOutput = @(& $oldExecutable --version)
    if ($LASTEXITCODE -ne 0 -or $oldVersionOutput.Count -eq 0 -or
        $oldVersionOutput[0] -notmatch '\(BUILD:([0-9]{8}-[0-9]+(?:-[A-Za-z0-9][A-Za-z0-9._-]*)?)\)') {
        throw 'Could not read the snapshot ID from the existing build.'
    }
    $oldBuildId = $Matches[1]
    if ($oldBuildId -notmatch '^(([0-9]{8})-[0-9]+)(?:-([A-Za-z0-9][A-Za-z0-9._-]*))?$') {
        throw "Existing build has an invalid snapshot ID: $oldBuildId"
    }
    $oldBuildCoreId = $Matches[1]
    $oldBuildDate = $Matches[2]
    if ($Matches[3]) {
        $existingAuthorName = $Matches[3]
    }
    $matchingSourceArchive = Join-Path $legacyArchiveRoot "$oldBuildCoreId hackit.zip"
    if (-not (Test-Path -LiteralPath $matchingSourceArchive -PathType Leaf)) {
        if ($oldBuildDate -eq $today) {
            $rebuildExistingBuild = $true
            Write-Host "Rebuilding current build ${oldBuildId}; its source is not archived yet."
        }
        else {
            foreach ($oldBuildItem in $oldBuildItems) {
                Remove-Item -LiteralPath $oldBuildItem.FullName -Recurse -Force
            }
            Write-Host "Replacing previous-day build ${oldBuildId} without archiving it."
        }
    }
    else {
        if (-not (Test-Path -LiteralPath $buildArchiveRoot -PathType Container)) {
            New-Item -ItemType Directory -Path $buildArchiveRoot | Out-Null
        }
        $oldBuildArchive = Join-Path $buildArchiveRoot "hackit-$oldBuildId-windows-x64.zip"
        if (Test-Path -LiteralPath $oldBuildArchive) {
            throw "Build archive already exists: $oldBuildArchive"
        }
        $stagedBuildArchive = Join-Path $buildArchiveRoot `
            "hackit-$oldBuildId-windows-x64.partial.zip"
        if (Test-Path -LiteralPath $stagedBuildArchive) {
            throw "Incomplete build archive already exists: $stagedBuildArchive"
        }
        Compress-Archive -LiteralPath $oldBuildItems.FullName `
            -DestinationPath $stagedBuildArchive -CompressionLevel Optimal -ErrorAction Stop
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        $archive = [IO.Compression.ZipFile]::OpenRead($stagedBuildArchive)
        try {
            foreach ($oldBuildItem in $oldBuildItems) {
                $entryName = $oldBuildItem.Name
                $entryFound = $false
                foreach ($entry in $archive.Entries) {
                    if ($entry.FullName -eq $entryName -or
                        $entry.FullName.StartsWith("$entryName/")) {
                        $entryFound = $true
                        break
                    }
                }
                if (-not $entryFound) {
                    throw "Archived build item could not be verified: $entryName"
                }
            }
        }
        finally {
            $archive.Dispose()
        }
        Move-Item -LiteralPath $stagedBuildArchive -Destination $oldBuildArchive
        foreach ($oldBuildItem in $oldBuildItems) {
            Remove-Item -LiteralPath $oldBuildItem.FullName -Recurse -Force
        }
        Write-Host "Archived existing build ${oldBuildId}:"
        Write-Host "  $oldBuildArchive"
    }
}

$publicHighest = 0
$latestAuthorDate = 0L
$latestAuthorIndex = -1
$latestArchivedAuthorName = ''
foreach ($archiveDirectory in @($buildArchiveRoot, $releaseRoot)) {
    if (Test-Path -LiteralPath $archiveDirectory -PathType Container) {
        Get-ChildItem -LiteralPath $archiveDirectory -File `
            -Filter 'hackit-*-windows-x64.zip' |
            ForEach-Object {
                if ($_.Name -match "^hackit-$escapedToday-(\d+)(?:-[A-Za-z0-9][A-Za-z0-9._-]*)?-windows-x64\.zip$") {
                    $publicHighest = [Math]::Max($publicHighest, [int]$Matches[1])
                }
                if ($_.Name -match '^hackit-([0-9]{8})-([0-9]+)-([A-Za-z0-9][A-Za-z0-9._-]*)-windows-x64\.zip$') {
                    $authorDate = [long]$Matches[1]
                    $authorIndex = [int]$Matches[2]
                    if ($authorDate -gt $latestAuthorDate -or
                        ($authorDate -eq $latestAuthorDate -and
                         $authorIndex -gt $latestAuthorIndex)) {
                        $latestAuthorDate = $authorDate
                        $latestAuthorIndex = $authorIndex
                        $latestArchivedAuthorName = $Matches[3]
                    }
                }
            }
    }
}

$nextIndex = [Math]::Max($legacyHighest, $publicHighest) + 1
if ($existingAuthorName -eq '' -and $latestArchivedAuthorName -ne '') {
    $existingAuthorName = $latestArchivedAuthorName
}
if ($rebuildExistingBuild) {
    $id = $oldBuildId
}
elseif ($existingAuthorName -ne '') {
    $id = "$today-$nextIndex-$existingAuthorName"
}
elseif ($sourceArchiveExists) {
    $id = "$today-$nextIndex"
}
else {
    do {
        $authorName = (Read-Host 'Enter an identifiable author name for this build').Trim()
        if ($authorName -notmatch '^[A-Za-z0-9][A-Za-z0-9._-]*$') {
            Write-Warning 'Use letters, digits, periods, underscores, or hyphens without spaces.'
        }
    } while ($authorName -notmatch '^[A-Za-z0-9][A-Za-z0-9._-]*$')
    $id = "$today-$nextIndex-$authorName"
}

Set-Content "$root\snapshotid.bi" "#DEFINE SNAPSHOTID `"$id`"" -Encoding ascii

& 'D:\Coding\Tools\FreeBASIC\fbc64.exe' "$root\hackit.bas" `
    -x "$buildRoot\hackit.exe"

$exitCode = $LASTEXITCODE
if ($exitCode -eq 0) {
    Copy-Item "$root\hackit-help.txt" "$buildRoot\hackit-help.txt" -Force
    Copy-Item "$root\changelog.md" "$buildRoot\changelog.md" -Force
    Copy-Item "$root\README.md" "$buildRoot\README.md" -Force
    Copy-Item "$root\LICENSE.TXT" "$buildRoot\LICENSE.TXT" -Force
    $requiredBuildFiles = @(
        'hackit.exe'
        'hackit-help.txt'
        'changelog.md'
        'README.md'
        'LICENSE.TXT'
    )
    foreach ($requiredBuildFile in $requiredBuildFiles) {
        $requiredBuildPath = Join-Path $buildRoot $requiredBuildFile
        if (-not (Test-Path -LiteralPath $requiredBuildPath -PathType Leaf)) {
            throw "Required build file was not created: $requiredBuildPath"
        }
    }
    $newVersionOutput = @(& "$buildRoot\hackit.exe" --version)
    if ($LASTEXITCODE -ne 0 -or $newVersionOutput.Count -eq 0 -or
        $newVersionOutput[0] -notmatch '\(BUILD:([0-9]{8}-[0-9]+(?:-[A-Za-z0-9][A-Za-z0-9._-]*)?)\)' -or
        $Matches[1] -ne $id) {
        throw "Built executable does not contain the expected build ID: $id"
    }
    Write-Host "Build $id ready:"
    Write-Host "  $buildRoot\hackit.exe"
}

exit $exitCode
