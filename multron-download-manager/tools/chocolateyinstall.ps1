$ErrorActionPreference = 'Stop'

$packageName  = 'multron-download-manager'
$installerType = 'exe'
$url64        = 'https://github.com/Multron-Community/Multron-Download-Manager/releases/download/v1.1.5/Multron-Download-Manager-1.1.5-x64-Setup.exe'
$checksum64   = '5aeeb7b87b8a00dd73cec678fa99bb0c3656b2609facefba586a5d0294e35b31'
$checksumType64 = 'sha256'
$silentArgs   = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
$validExitCodes = @(0)

Install-ChocolateyPackage `
  -PackageName "$packageName" `
  -FileType "$installerType" `
  -SilentArgs "$silentArgs" `
  -Url64bit "$url64" `
  -Checksum64 "$checksum64" `
  -ChecksumType64 "$checksumType64" `
  -ValidExitCodes $validExitCodes
