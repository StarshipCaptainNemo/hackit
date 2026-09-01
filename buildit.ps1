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
    Copy-Item "$root\backup\changelog.md" "$root\build\changelog.md" -Force
}

exit $exitCode
