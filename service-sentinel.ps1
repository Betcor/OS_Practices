$serviceName = "WerSvc"

$service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue

if ($null -eq $service) {
    Write-Host "Error: Service '$serviceName' not found on this system." -ForegroundColor Red
}
else {
    if ($service.Status -eq 'Running') {
        Write-Host "The service '$($service.DisplayName)' is already running." -ForegroundColor Green
    }
    else {
        Write-Host "The service '$($service.DisplayName)' is currently $($service.Status)." -ForegroundColor Yellow
        Write-Host "Attempting to start the service..." -ForegroundColor Cyan
        
        try {
            Start-Service -Name $serviceName
            Write-Host "Service started successfully!" -ForegroundColor Green
        }
        catch {
            Write-Host "Failed to start the service. Make sure you are running this script as Administrator." -ForegroundColor Red
        }
    }
}