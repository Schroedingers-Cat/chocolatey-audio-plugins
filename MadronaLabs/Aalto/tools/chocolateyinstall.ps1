$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64      = 'https://nyc3.digitaloceanspaces.com/madronalabs/installers/aalto/Aalto2.0.3.exe'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  fileType       = 'exe'
  url64bit       = $url64

  softwareName   = 'Aalto version*'

  checksumType64 = 'sha256'
  checksum64     = '0c56e1dbf6952f52b150a14e46743132d0973935f28f333e9279d29f632852be'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
