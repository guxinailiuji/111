# 反观财经 - 全球热点把握

这是反观财经的前端项目，使用 React + TypeScript + Vite 构建，提供专业的财经风格用户界面来展示全球热点资讯和热门榜单数据。

## ✨ 特性

- 💼 **专业财经风格** - 深蓝色与金色主题，专业的财经资讯界面
- 📈 **全球热点把握** - 实时追踪全球财经、科技、社会热点
- ⚡ **快速响应** - 基于 Vite 的极速开发体验
- 🔄 **自动刷新** - 数据每分钟自动更新（GitHub 数据 20-40 分钟更新）
- 📱 **响应式设计** - 完美适配桌面端和移动端
- 🎯 **多榜单支持** - 支持微博、知乎、抖音、百度、GitHub 等多个平台
- 🚀 **TypeScript** - 完整的类型支持，更好的开发体验
- 🎭 **实时数据** - 直接从后端 API 获取最新数据

## 🚀 快速开始

### 环境要求

- Node.js >= 16.0.0
- npm >= 7.0.0 或 yarn >= 1.22.0 或 pnpm >= 7.0.0

### 安装依赖

```bash
npm install
# 或
yarn install
# 或
pnpm install
```

### 配置 API 地址

创建 `.env` 文件（可选，默认使用代理配置）：

```env
VITE_API_BASE_URL=http://localhost:4399
```

如果后端运行在其他地址，请修改 `vite.config.ts` 中的代理配置。

### 开发模式

```bash
npm run dev
# 或
yarn dev
# 或
pnpm dev
```

访问 http://localhost:3000

### 构建生产版本

```bash
npm run build
# 或
yarn build
# 或
pnpm build
```

构建产物在 `dist` 目录。

### 预览生产构建

```bash
npm run preview
# 或
yarn preview
# 或
pnpm preview
```

## 📁 项目结构

```
tgmeng-frontend/
├── public/              # 静态资源
├── src/
│   ├── components/      # React 组件
│   │   ├── TrendCard.tsx      # 榜单项卡片
│   │   ├── TrendList.tsx      # 榜单列表
│   │   └── CategoryTabs.tsx   # 分类标签
│   ├── services/        # API 服务
│   │   └── api.ts       # API 调用封装
│   ├── types/           # TypeScript 类型定义
│   │   └── api.ts       # API 类型
│   ├── utils/           # 工具函数
│   │   ├── constants.ts # 常量配置
│   │   └── format.ts    # 格式化函数
│   ├── App.tsx          # 主应用组件
│   ├── main.tsx         # 入口文件
│   └── index.css        # 全局样式
├── index.html           # HTML 模板
├── package.json         # 项目配置
├── tsconfig.json        # TypeScript 配置
├── vite.config.ts       # Vite 配置
├── tailwind.config.js   # Tailwind CSS 配置
└── README.md           # 项目说明
```

## 🎨 支持的榜单

- 📈 微博热搜
- 💼 知乎热榜
- 📊 抖音热榜
- 🔍 百度热搜
- 📰 今日头条
- 💻 GitHub Trending
- 📺 B站热门
- 💰 掘金
- 📝 CSDN
- 📊 36氪
- 🐯 虎嗅
- 🎯 少数派

## 🔧 配置说明

### API 代理配置

在 `vite.config.ts` 中配置了开发代理，将 `/api` 请求代理到后端服务器：

```typescript
proxy: {
  '/api': {
    target: 'http://localhost:4399',
    changeOrigin: true,
    rewrite: (path) => path.replace(/^\/api/, '')
  }
}
```

### 自定义榜单类型

在 `src/utils/constants.ts` 中可以添加或修改支持的榜单类型。

## 📦 部署

### 🚀 快速部署指南

**详细部署指南请查看 [DEPLOY.md](./DEPLOY.md)**

#### 一键部署（Linux/Mac）

```bash
# 给脚本执行权限（首次运行）
chmod +x deploy.sh

# 运行部署脚本
./deploy.sh
```

#### 手动部署步骤

1. **构建项目**：
```bash
npm install
npm run build
```

2. **配置生产环境 API 地址**（可选）：
```bash
# 复制示例文件
cp .env.production.example .env.production

# 编辑 .env.production，设置 API 地址
# VITE_API_BASE_URL=/api  # 使用 Nginx 代理（推荐）
# 或
# VITE_API_BASE_URL=https://api.yourdomain.com  # 独立域名
```

3. **上传到服务器并配置 Nginx**（详见 DEPLOY.md）

### 使用 Docker

```bash
# 构建镜像
docker build -t finance-frontend .

# 运行容器
docker run -d -p 80:80 finance-frontend
```

### 使用 Docker Compose（包含前后端）

```bash
# 使用生产配置
docker-compose -f docker-compose.prod.yml up -d
```

### 自动化部署

使用 GitHub Actions 实现代码推送后自动部署（详见 DEPLOY.md）

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可证

本项目采用 GPL-3.0 许可证，与后端项目保持一致。

## 🔗 相关链接

- [后端项目](https://github.com/tgmeng-com/tgmeng-api)
- [项目主页](https://trend.tgmeng.com)

## 💡 注意事项

1. 确保后端 API 服务已启动并运行在配置的地址
2. 如果遇到跨域问题，请检查后端的 CORS 配置
3. 数据更新频率取决于后端配置（默认每分钟更新一次）
4. GitHub 相关数据更新间隔为 20-40 分钟

