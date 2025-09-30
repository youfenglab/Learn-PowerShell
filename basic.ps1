[string]$playerInput = ""

$playerInput = Read-Host -Prompt "Please type Left or Right"

if ($playerInput -eq "Left") {
    Write-Host "You choose Left"
}
elseif ($playerInput -eq "right") {
    Write-Host "You choose Right"
}
else {
    Write-Host "You typed others"
}

$filename = ".\file.txt"
attrib +R $filename

Get-Process | Where-Objec