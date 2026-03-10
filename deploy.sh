#!/bin/bash

# 部署到 GitHub Pages 的脚本

echo "开始部署到 GitHub Pages..."

# 构建项目
echo "正在构建项目..."
npm run build

# 创建 gh-pages 分支
echo "创建 gh-pages 分支..."
git checkout -b gh-pages

# 将构建文件移动到根目录
echo "移动构建文件..."
cp -r dist/* .
rm -rf dist

# 添加所有文件
git add .

# 提交更改
git commit -m "Deploy to GitHub Pages"

# 推送到 GitHub
echo "推送到 GitHub..."
git push origin gh-pages

# 返回主分支
git checkout master

echo "部署完成！"
echo "您的应用将在几分钟内可访问：https://your-username.github.io/sales-analytics-dashboard/"
