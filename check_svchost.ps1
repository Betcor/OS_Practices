$svchostProcesses = Get-Process -Name svchost -ErrorAction SilentlyContinue | Select-Object `
    Id, `
    @{Name="RAM_MB"; Expression={[math]::Round($_.WorkingSet64 / 1MB, 2)}}, `
    @{Name="VM_MB"; Expression={[math]::Round($_.VirtualMemorySize64 / 1MB, 2)}}, `
    TotalProcessorTime | `
    Sort-Object TotalProcessorTime -Descending

Write-Host "Detailed information for svchost processes (sorted by CPU Time):" -ForegroundColor Cyan
$svchostProcesses | Format-Table -AutoSize

$totalRAM = ($svchostProcesses | Measure-Object RAM_MB -Sum).Sum
$totalVM = ($svchostProcesses | Measure-Object VM_MB -Sum).Sum
$totalCPUSec = ($svchostProcesses | ForEach-Object { $_.TotalProcessorTime.TotalSeconds } | Measure-Object -Sum).Sum

Write-Host "SUMMARY TOTALS FOR SVCHOST:" -ForegroundColor Yellow
Write-Host "Total RAM Usage: $([math]::Round($totalRAM, 2)) MB"
Write-Host "Total Virtual Memory: $([math]::Round($totalVM, 2)) MB"
Write-Host "Total CPU Time: $([math]::Round($totalCPUSec, 2)) sec."
