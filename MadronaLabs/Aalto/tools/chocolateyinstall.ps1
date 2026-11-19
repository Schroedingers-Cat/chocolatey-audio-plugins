$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64      = 'https://nyc3.digitaloceanspaces.com/madronalabs/installers/aalto/Aalto2.0.2.exe'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  fileType       = 'exe'
  url64bit       = $url64

  softwareName   = 'Aalto version*'

  checksumType64 = 'sha256'
  checksum64     = '829064aeedece963a97bcb3d5def018f3f159af5a2ba6381389cec8886d8c96d'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
