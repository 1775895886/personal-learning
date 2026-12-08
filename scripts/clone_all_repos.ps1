<#
.SYNOPSIS
    一键拉取学习清单中的 GitHub 开源项目到本地 external_repos/ 目录。
.EXAMPLE
    .\scripts\clone_all_repos.ps1
    .\scripts\clone_all_repos.ps1 -Modules math,dsp
    .\scripts\clone_all_repos.ps1 -UseSubmodule -Modules math
#>

param(
    [string[]]$Modules = @("basics", "math", "c", "dsp", "hardware", "web", "sec"),
    [switch]$UseSubmodule
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$TargetRoot = Join-Path $RepoRoot "external_repos"

$Catalog = @{
    basics = @(
        @{ Name = "learn-python3";                 Url = "https://github.com/jerry-git/learn-python3.git" }
        @{ Name = "Book1_Python-For-Beginners";    Url = "https://github.com/Visualize-ML/Book1_Python-For-Beginners.git" }
        @{ Name = "Python-100-Days";               Url = "https://github.com/jackfrued/Python-100-Days.git" }
        @{ Name = "numpy-100";                     Url = "https://github.com/rougier/numpy-100.git" }
        @{ Name = "missing-semester-cn";           Url = "https://github.com/missing-semester-cn/missing-semester-cn.github.io.git" }
    )
    math = @(
        @{ Name = "Book3_Elements-of-Mathematics"; Url = "https://github.com/Visualize-ML/Book3_Elements-of-Mathematics.git" }
        @{ Name = "Book4_Power-of-Matrix";         Url = "https://github.com/Visualize-ML/Book4_Power-of-Matrix.git" }
    )
    c = @(
        @{ Name = "clang-tutorial";                Url = "https://github.com/wangdoc/clang-tutorial.git" }
        @{ Name = "kilo-tutorial";                 Url = "https://github.com/snaptoken/kilo-tutorial.git" }
        @{ Name = "hello-algo";                    Url = "https://github.com/krahets/hello-algo.git" }
    )
    dsp = @(
        @{ Name = "ThinkDSP";                      Url = "https://github.com/AllenDowney/ThinkDSP.git" }
    )
    hardware = @(
        @{ Name = "IoT-For-Beginners";             Url = "https://github.com/microsoft/IoT-For-Beginners.git" }
    )
    web = @(
        @{ Name = "Web-Dev-For-Beginners";         Url = "https://github.com/microsoft/Web-Dev-For-Beginners.git" }
    )
    sec = @(
        @{ Name = "Hello-CTF";                     Url = "https://github.com/ProbiusOfficial/Hello-CTF.git" }
        @{ Name = "DVWA";                          Url = "https://github.com/digininja/DVWA.git" }
    )
}

if (-not (Test-Path $TargetRoot)) {
    New-Item -ItemType Directory -Path $TargetRoot | Out-Null
}

Push-Location $RepoRoot
try {
    foreach ($mod in $Modules) {
        if (-not $Catalog.ContainsKey($mod)) {
            Write-Warning "未知模块: $mod（可选: basics, math, c, dsp, hardware, web, sec）"
            continue
        }
        $modDir = Join-Path $TargetRoot $mod
        if (-not (Test-Path $modDir)) {
            New-Item -ItemType Directory -Path $modDir | Out-Null
        }

        foreach ($item in $Catalog[$mod]) {
            $dest = Join-Path $modDir $item.Name
            $relDest = "external_repos/$mod/$($item.Name)"
            if (Test-Path $dest) {
                Write-Host "[跳过] 已存在: $relDest" -ForegroundColor Yellow
                continue
            }

            if ($UseSubmodule) {
                Write-Host "[Submodule] 添加 $($item.Name) ..." -ForegroundColor Cyan
                git submodule add --depth 1 $item.Url $relDest
            } else {
                Write-Host "[Clone] 拉取 $($item.Name) ..." -ForegroundColor Green
                git clone --depth 1 $item.Url $dest
            }
        }
    }
    Write-Host "`n全部完成！打开对应目录即可开始实操。" -ForegroundColor Green
} finally {
    Pop-Location
}
