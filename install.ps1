param([switch]$InstallOnly,[switch]$PrepareOnly,[switch]$Sandbox,[ValidatePattern('^[A-Za-z0-9_-]{3,24}$')][string]$RunId='sample')
$ErrorActionPreference='Stop'
if(![Environment]::Is64BitProcess){throw '需要 64 位 Windows PowerShell'}
$base=Join-Path $env:LOCALAPPDATA 'ArkStory'
if($Sandbox){$base=Join-Path $env:LOCALAPPDATA "ArkStory-Checks\$RunId"}
New-Item -ItemType Directory -Force -Path $base|Out-Null
$dir=Join-Path $base 'app-0.3.0'
$zip=Join-Path $base 'ArkStory-0.3.0.zip'
$hash='AC322B62F22F51EABC1C37AD03B49FF4F374322EF81767767FAA3D3F39E14285'
$url='https://github.com/morerketoko/ark-story-setup/releases/download/v0.3.0/ArkStory.zip'
if(!(Test-Path $zip) -or (Get-FileHash $zip).Hash -ne $hash){
  & curl.exe -fL --connect-timeout 20 --max-time 180 $url -o "$zip.part"
  if($LASTEXITCODE){throw "下载失败 $url"}
  if((Get-FileHash "$zip.part").Hash -ne $hash){Remove-Item "$zip.part";throw '校验失败'}
  Move-Item "$zip.part" $zip -Force
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
if(!(Test-Path $dir)){[IO.Compression.ZipFile]::ExtractToDirectory($zip,$dir,[Text.Encoding]::UTF8)}
$archive=[IO.Compression.ZipFile]::OpenRead($zip)
try{
 foreach($item in $archive.Entries){
  if(!$item.Name){continue}
  $stream=$item.Open()
  try{$wanted=(Get-FileHash -InputStream $stream -Algorithm SHA256).Hash}finally{$stream.Dispose()}
  if((Get-FileHash -LiteralPath (Join-Path $dir $item.FullName)).Hash -ne $wanted){throw "文件不一致，请更名后重装 $dir"}
 }
}finally{$archive.Dispose()}
Write-Host "已校验并安装 $dir"
if($Sandbox){& "$dir\Sandbox.ps1" -RunId $RunId;return}
if($InstallOnly){return}
& {
  . "$dir\Story.ps1" Library
  Prepare-Core
  try{[void](Devices)}catch{Write-Host $_.Exception.Message}
}
try{& "$dir\Bot.ps1" Prepare}catch{Write-Warning "离线模块准备失败，请稍后运行 Bot.ps1 Check。$($_.Exception.Message)"}
if(!$PrepareOnly){
  Start-Process -FilePath (Join-Path $dir '首次设置.cmd') -WorkingDirectory $dir
  Write-Host '已打开交互式首次设置。请本人完成向导，看到预检完成才算成功。'
}

