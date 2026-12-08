# save.ps1 - 一键保存学习进度：暂存全部改动 -> 提交 -> 推送到 GitHub
# 用法：
#   .\save.ps1                          自动用「学习记录 日期 时间」作为提交信息
#   .\save.ps1 "Ep.1 - 日志系统"         自定义提交信息
#   .\save.ps1 "Ep.1 - 日志系统" -NoPush 只在本地提交，不推送（离线时用）
param(
    [Parameter(Position = 0)]
    [string]$Message,
    [switch]$NoPush
)

$ErrorActionPreference = 'Stop'

# 无论从哪里调用，都切到脚本所在目录（仓库根目录）
Set-Location -LiteralPath $PSScriptRoot

if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot '.git'))) {
    Write-Host "[x] 当前目录不是 Git 仓库：$PSScriptRoot" -ForegroundColor Red
    exit 1
}

if ([string]::IsNullOrWhiteSpace($Message)) {
    $Message = "学习记录 $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
}

Write-Host "[>] 仓库: $PSScriptRoot" -ForegroundColor Cyan

# 1) 有改动就提交，没有就跳过（不产生空提交）
$changed = @(git status --porcelain)
if ($changed.Count -gt 0) {
    Write-Host "[>] 提交信息: $Message" -ForegroundColor Cyan
    Write-Host "[>] 变更 $($changed.Count) 项：" -ForegroundColor Cyan
    $changed | ForEach-Object { Write-Host "    $_" }

    git add -A
    if ($LASTEXITCODE -ne 0) { Write-Host "[x] git add 失败" -ForegroundColor Red; exit 1 }

    git commit -m $Message
    if ($LASTEXITCODE -ne 0) { Write-Host "[x] git commit 失败" -ForegroundColor Red; exit 1 }
} else {
    Write-Host "[=] 工作区没有新改动。" -ForegroundColor Yellow
}

if ($NoPush) {
    Write-Host "[=] 已指定 -NoPush，只提交不推送。" -ForegroundColor Yellow
    exit 0
}

# 2) 推送（没有待推送内容时 git 只会提示 Everything up-to-date）
git push
if ($LASTEXITCODE -ne 0) {
    Write-Host "[x] 推送失败（本地提交已保留），按顺序检查：" -ForegroundColor Red
    Write-Host "    1. Clash 是否在运行（需要 127.0.0.1:7890 可连）"
    Write-Host "    2. 远端有新提交：git pull --rebase 后再跑一次本脚本"
    Write-Host "    3. 凭据失效：删除 C:\Users\Huang\.git-credentials 后重新 push"
    exit 1
}

$hash = git rev-parse --short HEAD
$branch = git rev-parse --abbrev-ref HEAD
Write-Host "[ok] 已同步到 GitHub：$hash ($branch)" -ForegroundColor Green