<#
.SYNOPSIS
    Windows PowerShell 编译脚本：编译电子科技大学学术学位研究生三表（开题/中期/预答辩）。
.EXAMPLE
    .\build.ps1                 # 编译全部三份 PDF
    .\build.ps1 proposal        # 仅编译开题报告表
    .\build.ps1 midterm         # 仅编译中期考评表
    .\build.ps1 predefense      # 仅编译预答辩报告表
    .\build.ps1 clean           # 清理编译中间文件
    .\build.ps1 distclean       # 清理中间文件及 PDF
#>
param(
    [ValidateSet("all", "proposal", "midterm", "predefense", "clean", "distclean")]
    [string]$Target = "all"
)

$ErrorActionPreference = "Stop"
$forms = @("proposal", "midterm", "predefense")

function Build-Form([string]$name) {
    $texFile = "$name.tex"
    if (Get-Command latexmk -ErrorAction SilentlyContinue) {
        Write-Host "==> [latexmk] 编译 $texFile ..." -ForegroundColor Cyan
        & latexmk $texFile
        if ($LASTEXITCODE -ne 0) { throw "latexmk 编译 $texFile 失败" }
    } elseif (Get-Command xelatex -ErrorAction SilentlyContinue) {
        Write-Host "==> [xelatex] 编译 $texFile ..." -ForegroundColor Cyan
        & xelatex -interaction=nonstopmode $texFile
        if ($LASTEXITCODE -ne 0) { throw "xelatex 第 1 遍编译 $texFile 失败" }
        if ((Test-Path "$name.aux") -and (Select-String -Path "$name.aux" -Pattern "\\bibdata" -Quiet)) {
            Write-Host "==> [bibtex] 处理 $name.aux ..." -ForegroundColor Cyan
            & bibtex $name
        }
        & xelatex -interaction=nonstopmode $texFile
        & xelatex -interaction=nonstopmode $texFile
    } else {
        throw "未检测到 latexmk 或 xelatex，请先安装 TeX Live / MiKTeX，或将本工程上传至 Overleaf（设置编译器为 XeLaTeX）。"
    }
    Write-Host "==> 完成：$name.pdf" -ForegroundColor Green
}

function Clean-Files([bool]$removePdf) {
    $exts = @("aux", "bbl", "blg", "fdb_latexmk", "fls", "log", "out", "synctex.gz", "toc", "xdv")
    if ($removePdf) { $exts += "pdf" }
    foreach ($f in $forms) {
        foreach ($ext in $exts) {
            $p = "$f.$ext"
            if (Test-Path $p) { Remove-Item $p -Force }
        }
    }
    Write-Host "==> 清理完成。" -ForegroundColor Green
}

switch ($Target) {
    "all"       { foreach ($f in $forms) { Build-Form $f } }
    "clean"     { Clean-Files $false }
    "distclean" { Clean-Files $true }
    default     { Build-Form $Target }
}
