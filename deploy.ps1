# 部署到 GitHub Pages 的 PowerShell 脚本

Write-Host "开始部署到 GitHub Pages..." -ForegroundColor Green

# 构建项目
Write-Host "正在构建项目..." -ForegroundColor Yellow
npm run build

# 检查构建是否成功
if ($LASTEXITCODE -ne 0) {
    Write-Host "构建失败，请检查错误信息" -ForegroundColor Red
    exit 1
}

# 创建 gh-pages 分支
Write-Host "创建 gh-pages 分支..." -ForegroundColor Yellow
git checkout -b gh-pages

# 将构建文件移动到根目录
Write-Host "移动构建文件..." -ForegroundColor Yellow
Copy-Item -Path "dist\*" -Destination "." -Recurse -Force
Remove-Item -Path "dist" -Recurse -Force

# 添加所有文件
git add .

# 提交更改
git commit -m "Deploy to GitHub Pages"

# 推送到 GitHub
Write-Host "推送到 GitHub..." -ForegroundColor Yellow
git push origin gh-pages

# 返回主分支
git checkout master

Write-Host "部署完成！" -ForegroundColor Green
Write-Host "您的应用将在几分钟内可访问：https://your-username.github.io/sales-analytics-dashboard/" -ForegroundColor Cyan
