param(
    [string]$PsToolsDir = "$env:USERPROFILE\Downloads\PSTools",
    [string]$OutDir = "C:\Users\Public"
)

$hostName = $env:COMPUTERNAME
$dateStamp = Get-Date -Format "yyyy-MM-dd"

& "$PsToolsDir\psinfo64.exe"      | Out-File -FilePath "$OutDir\${hostName}_${dateStamp}_PSInfo.txt" -Encoding utf8
& "$PsToolsDir\psloggedon64.exe"  | Out-File -FilePath "$OutDir\${hostName}_${dateStamp}_PSLoggedon.txt" -Encoding utf8
& "$PsToolsDir\pslist64.exe"      | Out-File -FilePath "$OutDir\${hostName}_${dateStamp}_PSList.txt" -Encoding utf8

Write-Host "Collected PsTools outputs to $OutDir"
