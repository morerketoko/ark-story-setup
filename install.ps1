param([ValidatePattern('^[a-zA-Z0-9_-]{1,24}$')]$Profile='default',[ValidatePattern('^([1-9][0-9]?-[1-9][0-9]?)?$')]$TargetStage='',[switch]$InstallOnly,[switch]$PrepareOnly,[switch]$Sandbox,[ValidatePattern('^[A-Za-z0-9_-]{3,24}$')][string]$RunId='sample',[switch]$LocalSetup)
$ErrorActionPreference='Stop'
if(![Environment]::Is64BitProcess){throw '需要 64 位 Windows PowerShell'}
$base=Join-Path $env:LOCALAPPDATA 'ArkStory'
if($Sandbox){$base=Join-Path $env:LOCALAPPDATA "ArkStory-Checks\$RunId"}
New-Item -ItemType Directory -Force -Path $base|Out-Null
$dir=Join-Path $base 'app-0.3.5'
$zip=Join-Path $base 'ArkStory-0.3.5.zip'
$hash='180A83DC62909E091CF3F75E4CB9A4B3D4238DE61DE38BD7AF9ADCA9CD970E55'
$url='https://github.com/morerketoko/ark-story-setup/releases/download/v0.3.5/ArkStory.zip'
if(!(Test-Path $zip) -or (Get-FileHash $zip).Hash -ne $hash){
  & curl.exe -fL --connect-timeout 20 --max-time 180 $url -o "$zip.part"
  if($LASTEXITCODE){throw "下载失败 $url"}
  if((Get-FileHash "$zip.part").Hash -ne $hash){Remove-Item "$zip.part";throw '校验失败'}
  Move-Item "$zip.part" $zip -Force
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$destination=$dir
if(!(Test-Path $dir)){$dir=Join-Path $base ([guid]::NewGuid().ToString('N'));[IO.Compression.ZipFile]::ExtractToDirectory($zip,$dir,[Text.Encoding]::UTF8)}
$archive=[IO.Compression.ZipFile]::OpenRead($zip)
try{
 foreach($item in $archive.Entries){
  if(!$item.Name){continue}
  $stream=$item.Open()
  try{$wanted=(Get-FileHash -InputStream $stream -Algorithm SHA256).Hash}finally{$stream.Dispose()}
  if((Get-FileHash -LiteralPath (Join-Path $dir $item.FullName)).Hash -ne $wanted){throw "文件不一致，请更名后重装 $dir"}
 }
}finally{$archive.Dispose()}
if($dir -ne $destination){Move-Item -LiteralPath $dir -Destination $destination;$dir=$destination}
Write-Host "已校验并安装 $dir"
if($Sandbox){& "$dir\Sandbox.ps1" -RunId $RunId;return}
if($InstallOnly){return}
& "$dir\Story.ps1" -Mode Prepare -Profile $Profile
try{& "$dir\Bot.ps1" Prepare}catch{Write-Warning "离线模块准备失败，请稍后运行 Bot.ps1 Check。$($_.Exception.Message)"}
if(!$PrepareOnly){
  & "$dir\Work.ps1" -Profile $Profile -TargetStage $TargetStage -LocalSetup:$LocalSetup
}
