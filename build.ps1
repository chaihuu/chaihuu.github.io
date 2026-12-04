# 本地构建文档站（不推送到线上）
# 用法: 在 myblog 目录运行 .\build.ps1

$ErrorActionPreference = "Stop"

# Dart Sass 目录（FixIt 主题编译 SCSS 需要）
$sassDir = "C:\Users\Ding\.workbuddy\binaries\dart-sass"
$machinePath = [System.Environment]::GetEnvironmentVariable("Path", "Machine")
$userPath = [System.Environment]::GetEnvironmentVariable("Path", "User")
$env:Path = "$sassDir;$machinePath;$userPath"

if (-not (Get-Command hugo -ErrorAction SilentlyContinue)) {
    throw "未找到 Hugo，请确认已安装 Hugo Extended 并加入 PATH"
}
if (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
    throw "未找到 npx，请确认已安装 Node.js"
}

Write-Host ">>> Cleaning old build output..."
Remove-Item "public" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "resources" -Recurse -Force -ErrorAction SilentlyContinue

Write-Host ">>> Hugo build..."
hugo --gc --minify
if ($LASTEXITCODE -ne 0) { throw "Hugo build failed" }

Write-Host ">>> Generating Pagefind search index..."
npx -y pagefind@latest --site public
if ($LASTEXITCODE -ne 0) { throw "Pagefind index generation failed" }

Write-Host ">>> Done! Output is in public/"
Write-Host ">>> Local preview: hugo server"
