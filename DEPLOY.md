# 部署指南 - 反观财经

本指南将帮助您将前端和后端部署到自己的域名，并实现自动化更新。

## 📋 部署架构说明

### 自动化机制说明

**是的，部署后可以实现自动化！** 具体包括：

1. **后端数据自动更新**：后端每分钟自动从各平台抓取最新数据（GitHub 20-40分钟）
2. **前端自动刷新**：前端页面每分钟自动请求最新数据
3. **代码自动部署**：使用 GitHub Actions 实现代码推送后自动部署（可选）

## 🏗️ 部署方案

### 方案一：前后端分离部署（推荐）

```
域名: yourdomain.com (前端)
API: api.yourdomain.com (后端) 或 yourdomain.com/api (通过 Nginx 代理)
```

### 方案二：同域名部署

```
域名: yourdomain.com
前端: yourdomain.com
后端: yourdomain.com/api (通过 Nginx 代理)
```

## 🚀 部署步骤

### 第一步：准备服务器

1. **购买服务器**（推荐配置）：
   - CPU: 2核+
   - 内存: 2GB+
   - 系统: Ubuntu 20.04+ / CentOS 7+

2. **安装必要软件**：
```bash
# 更新系统
sudo apt update && sudo apt upgrade -y

# 安装 Nginx
sudo apt install nginx -y

# 安装 Docker（可选，用于后端）
sudo apt install docker.io docker-compose -y
sudo systemctl start docker
sudo systemctl enable docker
```

### 第二步：部署后端

#### 方式 A：使用 Docker（推荐）

```bash
# 拉取后端镜像
docker pull tgmeng/tgmeng-api:latest

# 运行后端容器
docker run -d \
  --name tgmeng-api \
  -p 4399:4399 \
  --restart unless-stopped \
  tgmeng/tgmeng-api:latest

# 查看日志
docker logs -f tgmeng-api
```

#### 方式 B：直接运行 JAR 包

```bash
# 下载后端 JAR 包（从 GitHub Releases）
wget https://github.com/tgmeng-com/tgmeng-api/releases/download/v1.0.0/tgmeng-api.jar

# 运行（需要 Java 环境）
java -jar tgmeng-api.jar --server.port=4399
```

### 第三步：部署前端

#### 方式 A：使用 Nginx（推荐）

1. **构建前端项目**（在本地或服务器上）：

```bash
# 在项目目录下
npm install
npm run build
```

2. **上传构建产物到服务器**：

```bash
# 使用 scp 上传
scp -r dist/* user@your-server:/var/www/finance/
```

3. **配置 Nginx**：

创建配置文件 `/etc/nginx/sites-available/finance`：

```nginx
server {
    listen 80;
    server_name yourdomain.com www.yourdomain.com;
    
    # 前端静态文件
    root /var/www/finance;
    index index.html;

    # Gzip 压缩
    gzip on;
    gzip_vary on;
    gzip_min_length 1024;
    gzip_types text/plain text/css text/xml text/javascript 
               application/x-javascript application/xml+rss 
               application/json application/javascript;

    # 前端路由支持（SPA）
    location / {
        try_files $uri $uri/ /index.html;
    }

    # API 代理到后端
    location /api {
        proxy_pass http://localhost:4399;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        
        # CORS 支持（如果后端未配置）
        add_header Access-Control-Allow-Origin *;
        add_header Access-Control-Allow-Methods 'GET, POST, OPTIONS';
        add_header Access-Control-Allow-Headers 'DNT,User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type,Range';
    }

    # 静态资源缓存
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }
}
```

4. **启用配置并重启 Nginx**：

```bash
# 创建软链接
sudo ln -s /etc/nginx/sites-available/finance /etc/nginx/sites-enabled/

# 测试配置
sudo nginx -t

# 重启 Nginx
sudo systemctl restart nginx
```

#### 方式 B：使用 Docker

1. **修改 docker-compose.yml**（见下方）

2. **构建并运行**：

```bash
docker-compose up -d
```

### 第四步：配置域名和 SSL

1. **配置 DNS**：
   - 将域名 A 记录指向服务器 IP

2. **安装 SSL 证书（使用 Let's Encrypt）**：

```bash
# 安装 Certbot
sudo apt install certbot python3-certbot-nginx -y

# 获取证书
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com

# 自动续期（已自动配置）
```

3. **更新 Nginx 配置支持 HTTPS**：

Certbot 会自动更新配置，或手动添加：

```nginx
server {
    listen 443 ssl http2;
    server_name yourdomain.com www.yourdomain.com;
    
    ssl_certificate /etc/letsencrypt/live/yourdomain.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/yourdomain.com/privkey.pem;
    
    # ... 其他配置同上
}

# HTTP 重定向到 HTTPS
server {
    listen 80;
    server_name yourdomain.com www.yourdomain.com;
    return 301 https://$server_name$request_uri;
}
```

### 第五步：配置前端 API 地址

如果后端部署在不同域名或端口，需要修改前端配置：

**方式 1：使用环境变量（推荐）**

创建 `.env.production` 文件：

```env
VITE_API_BASE_URL=https://api.yourdomain.com
# 或
VITE_API_BASE_URL=https://yourdomain.com/api
```

然后重新构建：

```bash
npm run build
```

**方式 2：使用 Nginx 代理（推荐）**

使用上面的 Nginx 配置，前端通过 `/api` 路径访问后端，无需修改代码。

## 🔄 自动化部署（可选）

### 使用 GitHub Actions 自动部署

创建 `.github/workflows/deploy.yml`：

```yaml
name: Deploy to Production

on:
  push:
    branches: [ main ]
  workflow_dispatch:

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
          
      - name: Install dependencies
        run: npm ci
        
      - name: Build
        run: npm run build
        env:
          VITE_API_BASE_URL: ${{ secrets.API_BASE_URL }}
          
      - name: Deploy to server
        uses: easingthemes/ssh-deploy@main
        env:
          SSH_PRIVATE_KEY: ${{ secrets.SSH_PRIVATE_KEY }}
          ARGS: "-rlgoDzvc -i"
          SOURCE: "dist/"
          REMOTE_HOST: ${{ secrets.REMOTE_HOST }}
          REMOTE_USER: ${{ secrets.REMOTE_USER }}
          REMOTE_PORT: ${{ secrets.REMOTE_PORT }}
          TARGET: ${{ secrets.REMOTE_TARGET }}
```

在 GitHub 仓库设置中添加 Secrets：
- `SSH_PRIVATE_KEY`: 服务器 SSH 私钥
- `REMOTE_HOST`: 服务器 IP
- `REMOTE_USER`: 服务器用户名
- `REMOTE_PORT`: SSH 端口（默认 22）
- `REMOTE_TARGET`: 部署目录（如 `/var/www/finance`）
- `API_BASE_URL`: API 地址

## 📊 自动化更新说明

### 后端自动更新

后端已内置定时任务，自动更新数据：
- **普通榜单**：每分钟更新一次
- **GitHub 榜单**：每 20-40 分钟更新一次

无需额外配置，部署后自动运行。

### 前端自动刷新

前端页面会自动：
- 页面加载时获取最新数据
- 每分钟自动刷新数据（可配置，见 `src/utils/constants.ts`）

## 🔧 维护命令

```bash
# 查看后端日志
docker logs -f tgmeng-api

# 重启后端
docker restart tgmeng-api

# 查看 Nginx 日志
sudo tail -f /var/log/nginx/error.log
sudo tail -f /var/log/nginx/access.log

# 重新加载 Nginx 配置
sudo nginx -s reload
```

## ✅ 验证部署

1. 访问 `https://yourdomain.com` 查看前端
2. 检查浏览器控制台，确认 API 请求成功
3. 等待 1 分钟，确认数据自动刷新

## 🐛 常见问题

### 1. 跨域问题

如果遇到 CORS 错误：
- 确保后端已配置 CORS
- 或使用 Nginx 代理（推荐）

### 2. API 请求失败

- 检查后端是否运行：`docker ps` 或 `curl http://localhost:4399/health`
- 检查 Nginx 代理配置
- 查看浏览器控制台错误信息

### 3. 数据不更新

- 检查后端日志：`docker logs tgmeng-api`
- 确认后端定时任务正常运行

## 📝 总结

部署完成后，您的系统将实现：

✅ **前端自动刷新**：页面每分钟自动获取最新数据  
✅ **后端自动更新**：后端定时从各平台抓取最新数据  
✅ **自动化部署**：使用 GitHub Actions 实现代码自动部署（可选）  

所有自动化功能都已内置，部署后即可使用！

