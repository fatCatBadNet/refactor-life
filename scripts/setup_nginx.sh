#!/bin/bash

# 配置部分 (需与 deploy.sh 保持一致)
# ------------------------------
SERVER_IP="47.120.63.74"        # 阿里云 ECS 公网 IP
SERVER_USER="root"              # 登录用户名
SSH_PORT="22"                   # SSH 端口
# ------------------------------

NGINX_CONF_LOCAL="nginx/project-reset.conf"
NGINX_CONF_REMOTE="/etc/nginx/conf.d/project-reset.conf"

echo "🚀 开始配置 Nginx..."

# 1. 上传 Nginx 配置文件
echo "📤 正在上传 Nginx 配置文件..."
scp -P $SSH_PORT $NGINX_CONF_LOCAL $SERVER_USER@$SERVER_IP:$NGINX_CONF_REMOTE

if [ $? -ne 0 ]; then
    echo "❌ 上传失败，请检查网络或权限。"
    exit 1
fi

# 2. 测试并重载 Nginx
echo "🔄 正在重载 Nginx..."
ssh -p $SSH_PORT $SERVER_USER@$SERVER_IP "nginx -t && nginx -s reload"

if [ $? -eq 0 ]; then
    echo "✅ Nginx 配置成功！"
    echo "🌍 请访问: http://$SERVER_IP"
else
    echo "❌ Nginx 重载失败，请登录服务器检查配置。"
    exit 1
fi
