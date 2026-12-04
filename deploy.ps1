# 本地构建并部署到 GitHub Pages (gh-pages 分支)
# 用法: 在 myblog 目录运行 .\deploy.ps1

$ErrorActionPreference = "Stop"

# 将 dart-sass 加入 PATH（Reimu 主题编译 SCSS 需要）
$sassDir = "C:\Users\Ding\.workbuddy\binaries\dart-sass"
$env:Path = "$sassDir;" + $env:Path

Write-Host ">>> 清理并构建站点..."
hugo --gc --minify --cleanDestinationDir

Write-Host ">>> 切换到 gh-pages 分支..."
git checkout gh-pages

# 清理旧文件（保留 public 和 .git）
Get-ChildItem -Force | Where-Object { $_.Name -notin @('.git', 'public', 'deploy.ps1') } | Remove-Item -Recurse -Force

# 复制新构建产物
Copy-Item "public\*" . -Recurse -Force

Write-Host ">>> 提交并推送..."
git add -A
git commit -m "Deploy: $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
git push origin gh-pages

Write-Host ">>> 切回 main 分支..."
git checkout main

Write-Host ">>> 完成！几分钟后访问 https://chaihuu.github.io/"
