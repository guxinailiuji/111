# 快速部署指南

## ✅ 是的，部署后可以实现自动化！

部署到您的域名后，系统将自动实现：

1. **后端数据自动更新**：每分钟自动抓取最新数据
2. **前端自动刷新**：页面每分钟自动获取最新数据
3. **代码自动部署**：使用 GitHub Actions 实现推送后自动部署（可选）

## 🎯 最简单的部署方式

### 方案：使用 Nginx 代理（推荐）

**优势**：
- 前后端同域名，无跨域问题
- 配置简单
- 易于维护

### 部署步骤

#### 1. 准备服务器

```bash
# 安装 Nginx
sudo apt update
sudo apt install nginx -y
```

#### 2. 部署后端

```bash
# 使用 Docker 运行后端（最简单）
docker run -d \
  --name tgmeng-api \
  -p 4399:4399 \
  --restart unless-stopped \
  tgmeng/tgmeng-api:latest
```

#### 3. 构建前端

```bash
# 在项目目录下
npm install
npm run build
```

#### 4. 上传前端文件

```bash
# 将 dist 目录内容上传到服务器
scp -r dist/* user@your-server:/var/www/finance/
```

#### 5. 配置 Nginx

编辑 `/etc/nginx/sites-available/finance`：

```nginx
server {
    listen 80;
    server_name yourdomain.com;

    root /var/www/finance;
    index index.html;

    # 前端路由
    location / {
        try_files $uri $uri/ /index.html;
    }

    # API 代理到后端
    location /api {
        proxy_pass http://localhost:4399;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

启用配置：

```bash
sudo ln -s /etc/nginx/sites-available/finance /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

#### 6. 配置 SSL（可选但推荐）

```bash
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d yourdomain.com
```

## 🎉 完成！

访问 `https://yourdomain.com` 即可看到您的网站。

**自动化已启用**：
- ✅ 后端每分钟自动更新数据
- ✅ 前端每分钟自动刷新数据
- ✅ 无需手动操作

## 📝 后续更新

### 更新前端代码

```bash
# 本地构建
npm run build

# 上传到服务器
scp -r dist/* user@your-server:/var/www/finance/
```

### 使用 GitHub Actions 自动部署

配置 GitHub Actions 后，推送代码即可自动部署（详见 DEPLOY.md）

## ❓ 常见问题

**Q: 数据多久更新一次？**  
A: 后端每分钟自动更新，前端每分钟自动刷新。

**Q: 需要手动操作吗？**  
A: 不需要，所有更新都是自动的。

**Q: 如何更新代码？**  
A: 重新构建并上传，或配置 GitHub Actions 自动部署。

