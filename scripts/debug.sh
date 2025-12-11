#!/bin/bash

SERVER_IP="47.120.63.74"
SERVER_USER="root"
SSH_PORT="22"

echo "🔍 开始诊断服务器 $SERVER_IP ..."

ssh -p $SSH_PORT $SERVER_USER@$SERVER_IP "
    echo '========================================'
    echo '[1] OS Info:'
    cat /etc/os-release | grep PRETTY_NAME
    
    echo '========================================'
    echo '[2] Nginx Status:'
    systemctl status nginx --no-pager | grep Active
    
    echo '========================================'
    echo '[3] Nginx Config Test:'
    nginx -t
    
    echo '========================================'
    echo '[4] Listening Ports:'
    netstat -tuln | grep :80 || ss -tuln | grep :80
    
    echo '========================================'
    echo '[5] Directory Permissions:'
    ls -ld /var/www/project-reset
    ls -l /var/www/project-reset/index.html
    
    echo '========================================'
    echo '[6] SELinux Status (if applicable):'
    if command -v getenforce >/dev/null; then
        getenforce
    else
        echo 'SELinux not installed'
    fi

    echo '========================================'
    echo '[7] Check /etc/nginx/nginx.conf includes:'
    grep 'conf.d' /etc/nginx/nginx.conf
    
    echo '========================================'
    echo '[8] Local Request Test:'
    curl -I http://localhost 2>&1 | head -n 5
"
