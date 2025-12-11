#!/bin/bash

SERVER_IP="47.120.63.74"
SERVER_USER="root"
SSH_PORT="22"

NGINX_CONF_LOCAL="nginx/project-reset.conf"
NGINX_CONF_REMOTE="/etc/nginx/conf.d/project-reset.conf"

echo "🔧 开始强制修复 Nginx 配置..."

# 1. 上传更新后的配置 (添加了 default_server)
echo "📤 上传新配置..."
scp -P $SSH_PORT $NGINX_CONF_LOCAL $SERVER_USER@$SERVER_IP:$NGINX_CONF_REMOTE

# 2. 远程执行修复操作
echo "🧹 清理冲突配置并重启..."
ssh -p $SSH_PORT $SERVER_USER@$SERVER_IP "
    # 1. 禁用默认配置 (CentOS/RHEL)
    if [ -f /etc/nginx/nginx.conf ]; then
        # 注释掉 nginx.conf 中的默认 server 块 (如果有)
        # 这是一个简单的尝试，如果默认 server 写在 nginx.conf 里比较麻烦
        # 但通常 conf.d/default.conf 是主要问题
        echo 'Checking for default.conf...'
    fi
    
    if [ -f /etc/nginx/conf.d/default.conf ]; then
        mv /etc/nginx/conf.d/default.conf /etc/nginx/conf.d/default.conf.bak
        echo 'Disabled /etc/nginx/conf.d/default.conf'
    fi

    # 2. 禁用默认配置 (Ubuntu/Debian)
    if [ -L /etc/nginx/sites-enabled/default ]; then
        rm /etc/nginx/sites-enabled/default
        echo 'Removed /etc/nginx/sites-enabled/default'
    fi

    # 3. 确保目录权限正确
    chmod -R 755 /var/www/project-reset
    chown -R root:root /var/www/project-reset # 或者 nginx:nginx

    # 4. 测试并重载
    nginx -t
    if [ \$? -eq 0 ]; then
        nginx -s reload
        echo '✅ Nginx reloaded successfully!'
    else
        echo '❌ Nginx configuration test failed!'
        exit 1
    fi
"
