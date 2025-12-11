#!/bin/bash

# 配置部分 (请修改这里)
# ------------------------------
SERVER_IP="47.120.63.74"      # 阿里云 ECS 公网 IP
SERVER_USER="root"              # 登录用户名
REMOTE_DIR="/var/www/project-reset" # 服务器上的部署目录
SSH_PORT="22"                   # SSH 端口
# ------------------------------

echo "🚀 开始部署 Project Reset..."

# 1. 本地构建
echo "📦 正在执行本地构建..."
npm run build

if [ $? -ne 0 ]; then
    echo "❌ 构建失败，终止部署。"
    exit 1
fi

# 2. 检查连接
echo "📡 检查服务器连接..."
# 简单的连接测试，这里假设已配置 SSH Key 免密登录
# 如果没有配置，rsync 会提示输入密码

# 3. 同步文件
echo "📤 正在上传文件到阿里云 ECS ($SERVER_IP)..."
rsync -avz --delete \
    -e "ssh -p $SSH_PORT" \
    dist/ \
    $SERVER_USER@$SERVER_IP:$REMOTE_DIR

if [ $? -eq 0 ]; then
    echo "✅ 部署成功！"
    echo "🌍 访问地址: http://$SERVER_IP (取决于你的 Nginx 配置)"
else
    echo "❌ 部署失败，请检查网络或 SSH 配置。"
    exit 1
fi
