[CmdletBinding()]
param(
  [string]$ApkPath = '',
  [string]$AdbPath = '',
  [switch]$SelfTest
)
# DialLoom Studio - Lunar Halo Motion v2.0 buyer helper (Windows)
# FREE helper ONLY. Does not include APK, contact servers, read account secrets, or bypass purchase.
# Designed for an APK legitimately downloaded from https://payhip.com/b/VFvjN
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$expectedApk = 'LunarHalo_Motion_60Stars_v2.0_WearOS6.apk'
$expectedApkSha256 = 'c7061335996601ff29fcb8579d288a75b8cc7aa4eb3d802fc572d6be01724789'

function Test-WatchEndpoint {
  param([string]$Value)
  if([string]::IsNullOrWhiteSpace($Value)){ return $false }
  $m=[regex]::Match($Value.Trim(),'^(?<ip>[0-9]{1,3}(?:\.[0-9]{1,3}){3}):(?<port>[0-9]{1,5})$')
  if(!$m.Success){ return $false }
  $parsed=$null
  if(![System.Net.IPAddress]::TryParse($m.Groups['ip'].Value,[ref]$parsed)){return $false}
  if($parsed.AddressFamily -ne [System.Net.Sockets.AddressFamily]::InterNetwork){return $false}
  $n=[int]$m.Groups['port'].Value
  return ($n -ge 1 -and $n -le 65535)
}
function Stop-Installer {
  param([string]$Message)
  Write-Host "[STOP] $Message" -ForegroundColor Yellow
  exit 2
}
if($SelfTest){
  $tests=@(
    @{Input='192.168.1.4:43210';Valid=$true},
    @{Input='10.0.0.7:5555';Valid=$true},
    @{Input='256.1.1.1:5555';Valid=$false},
    @{Input='192.168.1.4:99999';Valid=$false},
    @{Input='192.168.1.4';Valid=$false},
    @{Input='not-an-address';Valid=$false}
  )
  foreach($t in $tests){
    if((Test-WatchEndpoint $t.Input) -ne $t.Valid){throw 'SELF_TEST_FAILED_ENDPOINT_VALIDATION'}
  }
  if($expectedApkSha256 -notmatch '^[a-f0-9]{64}$'){throw 'SELF_TEST_FAILED_HASH_PIN'}
  Write-Output 'SELF_TEST_PASS;CASES=7;NO_APK_READ;NO_NETWORK;NO_ADB_RUN'
  exit 0
}

Write-Host ''
Write-Host 'DIALLOOM STUDIO | LUNAR HALO MOTION v2.0 | WINDOWS BUYER HELPER'
Write-Host 'FREE helper; NOT a free copy of the paid watch face.'
Write-Host 'Target: Samsung Galaxy Watch 7, Wear OS 6 ONLY (other models unverified).'
Write-Host 'ADB installation is MANUAL. You must use your own watch and purchase.'
Write-Host 'No network traffic is made by this script except the explicit official ADB pairing/connect to YOUR watch.'
Write-Host ''

if([string]::IsNullOrWhiteSpace($ApkPath)){
  if($PSScriptRoot){
    $candidate=Join-Path $PSScriptRoot $expectedApk
    if(Test-Path -LiteralPath $candidate -PathType Leaf){$ApkPath=$candidate}
  }
  if([string]::IsNullOrWhiteSpace($ApkPath)){
    $ApkPath=Read-Host 'Full path to the APK from your legitimately purchased ZIP'
  }
}
if(!(Test-Path -LiteralPath $ApkPath -PathType Leaf)){Stop-Installer 'APK not found. Extract the paid ZIP first.'}
$apk=Get-Item -LiteralPath $ApkPath -ErrorAction Stop
if($apk.Name -cne $expectedApk){Stop-Installer ('Wrong APK filename. Expected exactly: '+$expectedApk)}
if($apk.Length -ne 536388){Stop-Installer 'This is not the approved Lunar Halo Motion v2.0 APK size.'}
$actualHash=(Get-FileHash -LiteralPath $apk.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
if($actualHash -cne $expectedApkSha256){
  Stop-Installer 'APK SHA256 does not match the approved buyer ZIP. Do not install this file.'
}
Write-Host '[OK] Original Lunar Halo v2.0 APK SHA256 verified locally.'

if([string]::IsNullOrWhiteSpace($AdbPath)){
  $cmd=Get-Command 'adb.exe' -ErrorAction SilentlyContinue
  if($cmd){$AdbPath=$cmd.Source}
  elseif(Test-Path -LiteralPath (Join-Path $env:LOCALAPPDATA 'Android\Sdk\platform-tools\adb.exe') -PathType Leaf){
    $AdbPath=(Join-Path $env:LOCALAPPDATA 'Android\Sdk\platform-tools\adb.exe')
  }else{
    Write-Host 'Get official Android SDK Platform Tools from:'
    Write-Host 'https://developer.android.com/tools/releases/platform-tools'
    $AdbPath=Read-Host 'Full path to official adb.exe after extracting Platform Tools'
  }
}
if(!(Test-Path -LiteralPath $AdbPath -PathType Leaf)){Stop-Installer 'ADB executable not found; download it from Google only.'}
if([IO.Path]::GetFileName($AdbPath) -ine 'adb.exe'){Stop-Installer 'Select adb.exe from official Google Platform Tools.'}

Write-Host 'Step 1 / الخطوة الأولى: Turn on Developer options and Wireless debugging on YOUR watch.'
Write-Host 'On the watch tap Pair new device, then enter the pairing IP:PORT shown there.'
$pair=Read-Host 'Pairing IP:PORT (for example 192.168.1.4:12345)'
if(!(Test-WatchEndpoint $pair)){Stop-Installer 'Invalid IP:PORT. Check the value on your watch.'}
Write-Host 'ADB will request a one-time pairing code. Enter it only in your own ADB prompt.'
& $AdbPath pair $pair.Trim()
if($LASTEXITCODE -ne 0){Stop-Installer 'Watch pairing failed. Confirm the pairing port and code.'}

Write-Host ''
Write-Host 'Step 2 / الخطوة الثانية: Go back to the watch Wireless debugging screen.'
Write-Host 'Enter the WATCH DEBUGGING address and port (may differ from the pairing port).'
$watch=Read-Host 'Watch wireless debugging IP:PORT (for example 192.168.1.4:54321)'
if(!(Test-WatchEndpoint $watch)){Stop-Installer 'Invalid watch debugging IP:PORT.'}
$watch=$watch.Trim()
& $AdbPath connect $watch
if($LASTEXITCODE -ne 0){Stop-Installer 'ADB could not connect to the watch.'}
$devices=@(& $AdbPath devices)
if($LASTEXITCODE -ne 0){Stop-Installer 'adb devices failed.'}
$found=$false
foreach($line in $devices){
  if($line -match ('^'+[regex]::Escape($watch)+'\s+device(?:\s|$)')){$found=$true}
}
if(!$found){Stop-Installer 'Your selected watch is not listed as an authorized connected device.'}

Write-Host ''
Write-Host ('Ready to install ONLY on your confirmed watch: '+$watch)
Write-Host ('APK: '+$apk.FullName)
Write-Host 'No other connected Android device will be targeted.'
$confirmation=Read-Host 'Type INSTALL to confirm deployment to your own watch'
if($confirmation -cne 'INSTALL'){Write-Host 'Cancelled; no APK installed.';exit 0}
& $AdbPath -s $watch install -r $apk.FullName
if($LASTEXITCODE -ne 0){Stop-Installer 'APK installation failed; keep your existing watch face and troubleshoot the error.'}

Write-Host ''
Write-Host '[SUCCESS] ADB reported successful installation.'
Write-Host 'On your watch choose Lunar Halo Motion from the watch-face selector.'
Write-Host 'Then turn Wireless debugging OFF for security and battery life.'
Write-Host 'Help / المساعدة: https://t.me/DialLoomStudioBot?start=faces'