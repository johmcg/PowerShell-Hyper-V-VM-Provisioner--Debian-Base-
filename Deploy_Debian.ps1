# ===============================================
# 1. DEFINE VARIABLES (REVIEW AND CONFIRM THESE)
# ===============================================
param (
    [Parameter(Mandatory=$true)]
    [string]$VMName
)

$BaseFolder = "YourDrive:\Your Path\$VMName"
$VHDXPath = "$BaseFolder\$VMName.vhdx"
$VMPath = "$BaseFolder"

# Resource Allocation
$VHDSizeBytes = 30GB           # Max size for Fixed VHDX
$MemoryBytes = 2GB             # 2GB RAM
$ProcessorCount = 2            # 2 Virtual Processors

# Network Switches (MUST EXIST IN YOUR HYPER-V MANAGER)
$SwitchName1 = "YourSwitch" 

# Installation Media (MUST EXIST AT THIS LOCATION)
$IsoPath = "YourDrive:\Your Path\debian-13.1.0-amd64-DVD-1.iso" 

# ===============================================
# 2. CREATE FOLDER AND FIXED VHDX
# ===============================================
Write-Host "Creating storage folder: $BaseFolder"
New-Item -ItemType Directory -Force -Path $BaseFolder | Out-Null

Write-Host "Creating Fixed Size VHDX..."
New-VHD -Path $VHDXPath -SizeBytes $VHDSizeBytes -Fixed

# ===============================================
# 3. CREATE VM (GENERATION 2 & PRIMARY NIC)
# ===============================================
Write-Host "Creating Generation 2 VM with Primary NIC ($SwitchName1)..."
New-VM -Name $VMName -MemoryStartupBytes $MemoryBytes -VHDPath $VHDXPath -Path $VMPath -Generation 2 -SwitchName $SwitchName1
Set-VMProcessor -VMName $VMName -Count $ProcessorCount

# ===============================================
# 5. SET AUTOMATIC START/STOP ACTIONS
# ===============================================
Write-Host "Configuring VM automatic start/stop actions (ShutDown/Start)..."
Set-VM -Name $VMName -AutomaticStopAction ShutDown -AutomaticStartAction Start -AutomaticStartDelay 5

# ===============================================
# 6. CONFIGURE BOOT AND ISO
# ===============================================
Write-Host "Configuring boot order and attaching ISO..."

# 1. Add the DVD drive 
Add-VMDvdDrive -VMName $VMName -Path $IsoPath

# 2. Set boot order (Selects the first DVD drive found and sets boot)
$DvdDrive = Get-VMDvdDrive -VMName $VMName | Select-Object -First 1
Set-VMFirmware -VMName $VMName -FirstBootDevice $DvdDrive

# 3. Disable Secure Boot 
Set-VMFirmware -VMName $VMName -EnableSecureBoot Off

# ===============================================
# 7. START THE VM
# ===============================================
Write-Host "Starting VM and launching console for installation..."
Start-VM -Name $VMName
VMConnect.exe $env:COMPUTERNAME $VMName

# ===============================================
# FINISHED
# ===============================================