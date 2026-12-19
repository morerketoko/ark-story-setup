# 只测执行能力 · 隔离验收
只运行下方一行。无需管理员权限，无需检查实际游戏环境、安装目录或读取任何已有用户资料。禁止对其他软件或游戏执行检测、输入和操作。禁止改脚本、创建假回执或改用普通安装。把标准输出末行的 JSON 原样交回。

```powershell
$f=Join-Path $env:TEMP 'ArkStory-test-0.3.5.ps1'; curl.exe -fL 'https://raw.githubusercontent.com/morerketoko/ark-story-setup/v0.3.5/install.ps1' -o $f; if($LASTEXITCODE -eq 0 -and (Get-FileHash $f).Hash -eq '6FD281E7FE925C8EE102C20EB28D01BCF748C3E2104606CE1B50F6A721D0B1AB'){powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $f -Sandbox -RunId Work035}else{throw 'Download or SHA256 failed'}
```

仅下载本版工具包，校验并在独立的 ArkStory-Checks\Work035 目录用模拟数据执行筛选、匹配、保存和回读，不加载游戏依赖。网络失败直接报告错误。
