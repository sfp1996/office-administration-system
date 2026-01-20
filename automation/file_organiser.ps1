# file_organiser.ps1
# Organises files into folders by year and month
# Useful for document and records management

$SourceFolder = "$env:USERPROFILE\Documents\OfficeFiles"
$TargetFolder = "$env:USERPROFILE\Documents\OfficeFiles_Archive"

New-Item -ItemType Directory -Path $TargetFolder -Force | Out-Null

Get-ChildItem -Path $SourceFolder -File | ForEach-Object {
    $year = $_.LastWriteTime.Year
    $month = $_.LastWriteTime.ToString("MM")

    $destination = Join-Path $TargetFolder "$year\$month"
    New-Item -ItemType Directory -Path $destination -Force | Out-Null

    Move-Item $_.FullName $destination
}

Write-Host "Files organised successfully."
