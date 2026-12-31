$ErrorActionPreference = "Stop"

$source = "D:\ShalShop\Shalshop"
$destination = "D:\Shalshop-backups"
$timestamp = Get-Date -Format "yyyy-MM-dd_HHmmss"
$archiveName = "Shalshop-backup-$timestamp.zip"
$archivePath = Join-Path $destination $archiveName
$tempPath = Join-Path $destination ".shalshop-backup-temp"

New-Item -ItemType Directory -Force -Path $destination | Out-Null

if (Test-Path $tempPath) {
    Remove-Item -LiteralPath $tempPath -Recurse -Force
}

New-Item -ItemType Directory -Force -Path $tempPath | Out-Null

Get-ChildItem -LiteralPath $source -Force |
    Where-Object { $_.Name -ne ".git" -and $_.Name -ne "scripts" } |
    Copy-Item -Destination $tempPath -Recurse -Force

Copy-Item -LiteralPath (Join-Path $source "scripts") -Destination $tempPath -Recurse -Force

Compress-Archive -Path (Join-Path $tempPath "*") -DestinationPath $archivePath -Force
Remove-Item -LiteralPath $tempPath -Recurse -Force

Get-Item -LiteralPath $archivePath | Select-Object FullName, Length, LastWriteTime
