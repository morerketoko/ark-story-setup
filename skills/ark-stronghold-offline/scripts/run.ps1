$ErrorActionPreference="Stop"
$dir=Join-Path $env:LOCALAPPDATA "ArkStory\app-0.3.1"
if(!(Test-Path "$dir\Bot.ps1")){$dir=(Resolve-Path "$PSScriptRoot\..\..\..").Path}
& "$dir\Bot.ps1" @args


