$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$unzipPath  = Join-Path -Path $toolsDir -ChildPath "ReasonInstaller"
New-Item -Path $unzipPath -ItemType Directory -Force

$url64 = 'https://cdn.reasonstudios.com/update/Stable/Reason_1420_d257-Stable-938-Win.zip'
$url64NoSB = 'https://cdn.reasonstudios.com/update/Stable/Reason_1420_d257-Stable-938-without_soundbanks-Win.zip'
$checksum64 = 'eafce23524792bbdbb55ea4a4eb7c8c711b411c6e323b02f5fbeb0b370df08b2'
$checksum64NoSB = 'ec62df50ac96fa6650fa9b8ab6f84c2a447fba540631ba0bd486a4a8349413f2'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $unzipPath
  fileType       = 'exe'
  url64bit       = $url64
  file64         = "${unzipPath}\Install Reason 14.exe"
  softwareName   = 'Reason 14 14.*'
  checksumType64 = 'sha256'
  checksum64     = $checksum64
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
  validExitCodes = @(0)
}

# Package Parameters
$pp = Get-PackageParameters

if ($pp['InstallationPath']) { 
  $installPath = $pp['InstallationPath']
  $packageArgs.silentArgs += " /Dir=`"${installPath}`"" 
}
if ($pp['NoDesktopIcon']) { $packageArgs.silentArgs += " /TASKS=" }

$componentsList = "standalone,companion,vst,aax"
if ($pp['WithoutSoundbanks']) {
    $packageArgs.url64bit =  $url64NoSB
    $packageArgs.checksum64 =  $checksum64NoSB
    # The installer without soundbanks has no companion component
    $componentsList = "standalone,vst,aax"
}

if ($pp['NoVst']) { $componentsList = $componentsList -replace ",vst","" }
if ($pp['NoAax']) { $componentsList = $componentsList -replace ",aax","" }
$packageArgs.silentArgs += " /Components=${componentsList}"

# Run Install
Install-ChocolateyZipPackage @packageArgs
Install-ChocolateyInstallPackage @packageArgs

# Cleanup
Remove-Item $unzipPath -Recurse -Force -ErrorAction SilentlyContinue
