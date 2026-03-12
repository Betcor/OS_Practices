$allServices = Get-Service

$runningCount = ($allServices | Where-Object { $_.Status -eq 'Running' }).Count
$stoppedCount = ($allServices | Where-Object { $_.Status -eq 'Stopped' }).Count
$totalCount   = $allServices.Count

Write-Host "--- Windows Services Statistics ---" -ForegroundColor Cyan
Write-Host "Running Services: $runningCount" -ForegroundColor Green
Write-Host "Stopped Services: $stoppedCount" -ForegroundColor Red
Write-Host "Total Services:   $totalCount"   -ForegroundColor Yellow