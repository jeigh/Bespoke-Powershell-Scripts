
# what logfiles do you want to tail?
$logFile3 = "" 
$logFile4 = "" 

# how many lines do you want to tail?
$tailLines = 50

# what URL do you want to watch?
$watchUrl = ""

while ($true) 
{
  $time = Get-Date -Format o
  try {
    $r = Invoke-WebRequest -Uri $watchUrl -UseBasicParsing -TimeoutSec 5
    "{0} SUCCESS - StatusCode={1} ContentLength={2}" -f $time, $r.StatusCode, $r.Content.Length
  }
  catch {
    "{0} FAILED - {1}" -f $time, $_.Exception.Message
    if (Test-Path $logFile3) {
      Write-Host "`n--- Last $tailLines lines of $logFile3 ---" -ForegroundColor Yellow
      Get-Content -Path $logFile3 -Tail $tailLines | ForEach-Object { "  $_" }
      Write-Host "--- End of log excerpt ---`n" -ForegroundColor Yellow
    }
    if (Test-Path $logFile4) {
      Write-Host "`n--- Last $tailLines lines of $logFile4 ---" -ForegroundColor Yellow
      Get-Content -Path $logFile4 -Tail $tailLines | ForEach-Object { "  $_" }
      Write-Host "--- End of log excerpt ---`n" -ForegroundColor Yellow
    }

    break
  }
  Start-Sleep 3
}