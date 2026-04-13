# Auto-request Administrator privileges
if (-Not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    if ([System.Environment]::OSVersion.Version.Major -ge 6) {
        $HostInvocation = $MyInvocation.MyCommand.Path
        Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$HostInvocation`"" -Verb RunAs
        exit
    }
}

$ErrorActionPreference = "SilentlyContinue"
Clear-Host
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "       Dedicated GPU Toggle Tool -- By EvanW" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host " [Safe Mode] iGPU is filtered out." -ForegroundColor DarkGreen
Write-Host ""

# Fetch Display Adapters using the Whitelist for Dedicated GPUs
$gpus = Get-PnpDevice -Class Display | Where-Object {
    $name = $_.FriendlyName
    $name -match 'NVIDIA' -or 
    $name -match 'Radeon RX' -or 
    $name -match 'Radeon PRO' -or 
    $name -match 'Intel Arc'
}

$gpuArray = @($gpus)

if ($gpuArray.Count -eq 0) {
    Write-Host "No supported Dedicated GPU found!" -ForegroundColor Red
    Write-Host "Please check:" -ForegroundColor Yellow
    Write-Host "1. Are the graphics drivers installed?" -ForegroundColor Yellow
    Write-Host "2. Does your system only have integrated graphics?" -ForegroundColor Yellow
    Write-Host ""
    Pause
    exit
}

# Dynamic Menu Generation
$i = 1
foreach ($gpu in $gpuArray) {
    $statusStr = if ($gpu.Status -eq 'OK') { "[ENABLED]" } else { "[DISABLED]" }
    Write-Host " [$i] $($gpu.FriendlyName)  -- $statusStr"
    $i++
}
Write-Host ""
$choice = Read-Host "Enter GPU number to toggle (Press Enter or Q to exit)"

if ([string]::IsNullOrWhiteSpace($choice) -or $choice -match '^[qQ]$') {
    exit
}

$index = [int]$choice - 1
if ($index -ge 0 -and $index -lt $gpuArray.Count) {
    $selected = $gpuArray[$index]
    
    if ($selected.Status -eq 'OK') {
        Write-Host "`nDisabling: $($selected.FriendlyName) ..." -ForegroundColor Yellow
        Disable-PnpDevice -InstanceId $selected.InstanceId -Confirm:$false
        if ($?) {
            Write-Host "Successfully Disabled!" -ForegroundColor Green
        } else {
            Write-Host "Failed to disable. Ensure no heavy tasks are using the GPU." -ForegroundColor Red
        }
    } else {
        Write-Host "`nEnabling: $($selected.FriendlyName) ..." -ForegroundColor Yellow
        Enable-PnpDevice -InstanceId $selected.InstanceId -Confirm:$false
        if ($?) {
            Write-Host "Successfully Enabled!" -ForegroundColor Green
        } else {
            Write-Host "Failed to enable." -ForegroundColor Red
        }
    }
} else {
    Write-Host "Invalid input. Please enter a valid number!" -ForegroundColor Red
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")