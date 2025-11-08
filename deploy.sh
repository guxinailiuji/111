#!/bin/bash

# 反观财经 - 一键部署脚本
# 使用方法: ./deploy.sh

set -e

echo "🚀 开始部署反观财经前端..."

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 检查 Node.js
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ 未找到 Node.js，请先安装 Node.js 18+${NC}"
    exit 1
fi

# 检查 npm
if ! command -v npm &> /dev/null; then
    echo -e "${RED}❌ 未找到 npm${NC}"
    exit 1
fi

echo -e "${GREEN}✅ 环境检查通过${NC}"

# 安装依赖
echo -e "${YELLOW}📦 安装依赖...${NC}"
npm install

# 构建项目
echo -e "${YELLOW}🔨 构建项目...${NC}"
if [ -f .env.production ]; then
    echo -e "${GREEN}使用 .env.production 配置${NC}"
    npm run build
else
    echo -e "${YELLOW}未找到 .env.production，使用默认配置${NC}"
    npm run build
fi

# 检查构建结果
if [ ! -d "dist" ]; then
    echo -e "${RED}❌ 构建失败，dist 目录不存在${NC}"
    exit 1
fi

echo -e "${GREEN}✅ 构建完成！${NC}"
echo -e "${GREEN}📁 构建产物在 dist/ 目录${NC}"
echo ""
echo -e "${YELLOW}下一步：${NC}"
echo "1. 将 dist/ 目录内容上传到服务器"
echo "2. 配置 Nginx（参考 DEPLOY.md）"
echo "3. 确保后端服务运行在 4399 端口"
echo ""
echo -e "${GREEN}部署完成！${NC}"

