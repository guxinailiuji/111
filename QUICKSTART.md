# 快速启动指南

## 🚀 5 分钟快速开始

### 1. 安装依赖

```bash
npm install
```

### 2. 启动开发服务器

```bash
npm run dev
```

访问 http://localhost:3000

### 3. 配置后端 API（如果需要）

默认情况下，前端会通过 Vite 代理访问 `http://localhost:4399`。

如果后端运行在其他地址，有两种方式配置：

**方式一：修改 vite.config.ts**

```typescript
proxy: {
  '/api': {
    target: 'http://your-backend-url:4399',
    changeOrigin: true,
    rewrite: (path) => path.replace(/^\/api/, '')
  }
}
```

**方式二：使用环境变量**

创建 `.env` 文件：

```env
VITE_API_BASE_URL=http://your-backend-url:4399
```

## 📦 构建生产版本

```bash
npm run build
```

构建产物在 `dist` 目录。

## 🐳 Docker 部署

### 方式一：使用 Dockerfile

```bash
docker build -t tgmeng-frontend .
docker run -d -p 80:80 tgmeng-frontend
```

### 方式二：使用 docker-compose

```bash
docker-compose up -d
```

## ⚠️ 常见问题

### 1. 跨域问题

确保后端已配置 CORS，允许前端域名访问。

### 2. API 请求失败

- 检查后端服务是否运行
- 检查 API 地址配置是否正确
- 查看浏览器控制台的错误信息

### 3. 数据不更新

- 检查后端数据更新配置
- 查看网络请求是否成功
- 检查浏览器控制台是否有错误

## 📝 下一步

- 查看 [README.md](./README.md) 了解详细文档
- 自定义榜单类型和样式
- 添加更多功能特性

