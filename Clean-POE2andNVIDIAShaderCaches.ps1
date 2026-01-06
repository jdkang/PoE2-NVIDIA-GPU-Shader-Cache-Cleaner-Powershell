# Requires elevation
# NEEDS TOOL: EMCO UnLock It
#   https://emcosoftware.com/unlock-it/download
#
# WHEN TO USE
#   - After driver updates
#   - After new (esp big) patches/leagues
#
# WHY
#   - Stale cache can cause some performance issues in PoE2

param(
    [string]
    [ValidateScript({
        if (-not (Test-Path -PathType Leaf -Path $_)) {
            throw "The specified path does not exist."
        }
        (get-item -Path $unlockItPath).Extension -eq '.exe'
    })]
    $unlockItPath = "C:\Program Files\EMCO\UnLock IT\v7\UnLockIT.exe"
)

####################################################
# Based on NVIDIA-GPU-Shader-Cache-Cleaner
####################################################
if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "Restarting script as Administrator..."
    Start-Process powershell -ArgumentList "-ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

$dxCachePath              = "$env:LOCALAPPDATA\NVIDIA\DXCache"
$dxCachePath2             = "$env:USERPROFILE\AppData\LocalLow\NVIDIA\DXCache"
$glCachePath              = "$env:LOCALAPPDATA\NVIDIA\GLCache"
$compCachePath            = "$env:APPDATA\NVIDIA\ComputeCache"
$steamShaderCachePath     = "C:\Program Files (x86)\Steam\steamapps\shadercache"
$poe2shaderCachePathDX12  = "$env:APPDATA\Path of Exile 2\ShaderCacheD3D12"
$poe2shaderCachePathVulkan  = "$env:APPDATA\Path of Exile 2\ShaderCacheVulkan"

if (-not (Test-Path -Path $unlockItPath)) {
    Write-Host "EMCO UnLock IT not found. Please install EMCO UnLock IT and try again."
    exit
}

if (Test-Path $dxCachePath) {
    Write-Host "Removing DirectX NVIDIA Shader Cache..."
    Remove-Item -Path $dxCachePath -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "DirectX NVIDIA Shader Cache removed."
} else {
    Write-Host "The DirectX NVIDIA Shader Cache folder does not exist."
}

if (Test-Path $dxCachePath2) {
    Write-Host "Removing DirectX NVIDIA Shader Cache 2..."
    Remove-Item -Path $dxCachePath2 -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "DirectX NVIDIA Shader Cache 2 removed."
} else {
    Write-Host "The DirectX NVIDIA Shader Cache 2 folder does not exist."
}

if (Test-Path $glCachePath) {
    Write-Host "Removing OpenGL NVIDIA Shader Cache..."
    Remove-Item -Path $glCachePath -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "OpenGL NVIDIA Shader Cache removed."
} else {
    Write-Host "The OpenGL NVIDIA Shader Cache folder does not exist."
}

if (Test-Path $compCachePath) {
    Write-Host "Removing NVIDIA ComputeCache..."
    Remove-Item -Path $compCachePath -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "NVIDIA ComputeCache removed."
} else {
    Write-Host "The NVIDIA ComputeCache folder does not exist."
}

if (Test-Path $steamShaderCachePath) {
    Write-Host "Removing Steam Shader Cache..."
    Remove-Item -Path $steamShaderCachePath -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "Steam Shader Cache removed."
} else {
    Write-Host "The Steam Shader Cache folder does not exist."
}

if (Test-Path $poe2shaderCachePathDX12) {
    Write-Host "Removing Path of Exile 2 DirectX 12 Shader Cache..."
    Remove-Item -Path $poe2shaderCachePathDX12 -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "Path of Exile 2 DirectX 12 Shader Cache removed."
} else {
    Write-Host "The Path of Exile 2 DirectX 12 Shader Cache folder does not exist."
}

if (Test-Path $poe2shaderCachePathVulkan) {
    Write-Host "Removing Path of Exile 2 Vulkan Shader Cache..."
    Remove-Item -Path $poe2shaderCachePathVulkan -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "Path of Exile 2 Vulkan Shader Cache removed."
} else {
    Write-Host "The Path of Exile 2 Vulkan Shader Cache folder does not exist."
}

Write-Host "Trying to unlock remaining files..."
& "$unlockItPath" /delete "$dxCachePath" /quiet
& "$unlockItPath" /delete "$dxCachePath2" /quiet
& "$unlockItPath" /delete "$glCachePath" /quiet
& "$unlockItPath" /delete "$compCachePath" /quiet
& "$unlockItPath" /delete "$steamShaderCachePath" /quiet
& "$unlockItPath" /delete "$poe2shaderCachePathDX12" /quiet
& "$unlockItPath" /delete "$poe2shaderCachePathVulkan" /quiet
