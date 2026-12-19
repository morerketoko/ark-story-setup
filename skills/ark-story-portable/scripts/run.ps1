$ErrorActionPreference="Stop"
$dir=Join-Path $env:LOCALAPPDATA "ArkStory\app-0.3.5"
if(!(Test-Path "$dir\Story.ps1")){$dir=(Resolve-Path "$PSScriptRoot\..\..\..").Path}
& "$dir\Story.ps1" @args


