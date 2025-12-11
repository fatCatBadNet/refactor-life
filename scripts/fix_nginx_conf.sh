#!/bin/bash

SERVER_IP="47.120.63.74"
SERVER_USER="root"
SSH_PORT="22"

echo "🔧 正在移除 nginx.conf 中的冲突 server 配置..."

# 1. 备份原配置
ssh -p $SSH_PORT $SERVER_USER@$SERVER_IP "cp /etc/nginx/nginx.conf /etc/nginx/nginx.conf.bak_$(date +%s)"

# 2. 上传一个干净的 nginx.conf (去掉了内部 server 块)
# 我们在本地生成一个干净的配置
cat > nginx/nginx.clean.conf <<EOF
user www-data;
worker_processes auto;
pid /run/nginx.pid;
include /etc/nginx/modules-enabled/*.conf;

events {
    worker_connections 768;
    # multi_accept on;
}

http {
    sendfile on;
    tcp_nopush on;
    types_hash_max_size 2048;

    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    ssl_protocols TLSv1 TLSv1.1 TLSv1.2 TLSv1.3;
    ssl_prefer_server_ciphers on;

    access_log /var/log/nginx/access.log;
    error_log /var/log/nginx/error.log;

    gzip on;

    # 只引入外部配置，不直接在 http 块里写 server
    include /etc/nginx/conf.d/*.conf;
    include /etc/nginx/sites-enabled/*;
}
EOF

# 3. 覆盖服务器上的 nginx.conf
echo "📤 上传修复后的 nginx.conf..."
scp -P $SSH_PORT nginx/nginx.clean.conf $SERVER_USER@$SERVER_IP:/etc/nginx/nginx.conf

# 4. 重载 Nginx
echo "🔄 重启 Nginx..."
ssh -p $SSH_PORT $SERVER_USER@$SERVER_IP "nginx -t && systemctl restart nginx"

if [ $? -eq 0 ]; then
    echo "✅ 修复完成！冲突的 server 配置已被移除。"
    echo "🌍 请再次访问: http://$SERVER_IP"
else
    echo "❌ 修复失败，请检查错误日志。"
    exit 1
fi
