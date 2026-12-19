param([switch]$InstallOnly)
$ErrorActionPreference='Stop'
if(![Environment]::Is64BitProcess){throw '需要 64 位 Windows PowerShell'}
$base=Join-Path $env:LOCALAPPDATA 'ArkStory'
New-Item -ItemType Directory -Force -Path $base|Out-Null
$dir=Join-Path $base 'app-0.1.0'
$zip=Join-Path $base 'ArkStory-0.1.0.zip'
$hash='5440C002E02A567769853AFC7395A09176EADA3AEC735D3B46EF569537AB2BD4'
$url='https://github.com/morerketoko/ark-story-setup/releases/download/v0.1.0/ArkStory.zip'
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
if(!$InstallOnly){Start-Process -FilePath (Join-Path $dir '首次设置.cmd') -WorkingDirectory $dir}
