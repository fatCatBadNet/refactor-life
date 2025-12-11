# 🚀 阿里云 ECS 部署指南

本指南将帮助你将 Project Reset 部署到阿里云 ECS 服务器。

我们采用 **"本地构建 -> 产物上传 -> Nginx 托管"** 的方案。这种方案最轻量、最稳定，服务器不需要安装 Node.js 环境。

---

## 🛠️ 准备工作

### 1. 购买/准备 ECS
确保你有一台阿里云 ECS，并知道以下信息：
*   **公网 IP**: 例如 `123.123.123.123`
*   **登录用户**: 通常是 `root`
*   **登录密码**: 你的 SSH 密码

### 2. 配置免密登录 (推荐)
为了让部署脚本自动运行，建议配置 SSH Key 免密登录：
```bash
# 在本地电脑运行 (如果还没有 id_rsa.pub)
ssh-keygen -t rsa -b 4096

# 将公钥复制到服务器
ssh-copy-id root@你的服务器IP
```

---

## 📦 服务器环境配置 (只需做一次)

登录你的 ECS 服务器：
```bash
ssh root@你的服务器IP
```

### 1. 安装 Nginx
(以 CentOS/Alibaba Cloud Linux 为例)
```bash
yum install -y nginx
systemctl enable nginx
systemctl start nginx
```
如果是 Ubuntu:
```bash
apt update
apt install -y nginx
```

### 2. 创建部署目录
```bash
mkdir -p /var/www/project-reset
```

### 3. 配置 Nginx
1.  **上传配置文件**:
    你可以手动在服务器创建 `/etc/nginx/conf.d/project-reset.conf`，内容参考本项目 `nginx/project-reset.conf`。
    或者在本地通过 scp 上传：
    ```bash
    scp nginx/project-reset.conf root@你的服务器IP:/etc/nginx/conf.d/
    ```

2.  **重载 Nginx**:
    在服务器上运行：
    ```bash
    nginx -t  # 检查配置是否有误
    nginx -s reload # 重载配置
    ```

---

## 🚀 一键部署

### 1. 修改脚本配置
打开本项目中的 `scripts/deploy.sh`，修改顶部的配置项：

```bash
SERVER_IP="123.123.123.123"  # <--- 填入你的服务器 IP
SERVER_USER="root"
REMOTE_DIR="/var/www/project-reset"
```

### 2. 运行脚本
在项目根目录下运行：
```bash
./scripts/deploy.sh
```

脚本会自动执行：
1.  `npm run build` 打包项目。
2.  将 `dist/` 目录下的所有文件同步到服务器的 `/var/www/project-reset`。

完成后，打开浏览器访问你的服务器 IP 即可看到项目！

---

## 🔄 常见问题

**Q: 访问页面 403 Forbidden?**
A: 检查目录权限。在服务器上运行：
```bash
chown -R nginx:nginx /var/www/project-reset
chmod -R 755 /var/www/project-reset
```
(如果是 root 用户运行 nginx，可能不需要 chown，但 chmod 755 是必须的)

**Q: 刷新页面报 404?**
A: 这是一个 SPA (单页应用)，必须在 Nginx 配置中添加 `try_files $uri $uri/ /index.html;`。请检查你的 Nginx 配置是否包含这一行。
