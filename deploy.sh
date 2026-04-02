#!/bin/bash
# 云服务器一键部署脚本
# 使用方法：bash deploy.sh

set -e

echo "======================================"
echo "   闲鱼智能助手 - 云服务器部署脚本"
echo "======================================"
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查是否为 root 用户
if [ "$EUID" -ne 0 ]; then
    echo -e "${RED}请使用 root 用户运行此脚本${NC}"
    echo "使用命令: sudo bash deploy.sh"
    exit 1
fi

# 步骤 1: 更新系统
echo -e "${YELLOW}[1/8] 更新系统...${NC}"
apt-get update && apt-get upgrade -y

# 步骤 2: 安装 Python 3.11
echo -e "${YELLOW}[2/8] 安装 Python 3.11...${NC}"
apt-get install -y python3.11 python3.11-venv python3-pip

# 创建软链接
ln -sf /usr/bin/python3.11 /usr/bin/python3
ln -sf /usr/bin/python3 /usr/bin/python

# 步骤 3: 安装系统依赖
echo -e "${YELLOW}[3/8] 安装系统依赖...${NC}"
apt-get install -y \
    build-essential \
    libssl-dev \
    libffi-dev \
    python3.11-dev \
    nginx \
    git \
    curl \
    wget

# 步骤 4: 创建项目目录
echo -e "${YELLOW}[4/8] 创建项目目录...${NC}"
PROJECT_DIR="/opt/xianyu-agent"
mkdir -p $PROJECT_DIR
cd $PROJECT_DIR

# 步骤 5: 创建虚拟环境
echo -e "${YELLOW}[5/8] 创建虚拟环境...${NC}"
python3 -m venv venv
source venv/bin/activate

# 步骤 6: 安装 uv 包管理器
echo -e "${YELLOW}[6/8] 安装依赖管理工具...${NC}"
pip install --upgrade pip
pip install uv

# 步骤 7: 创建 systemd 服务
echo -e "${YELLOW}[7/8] 创建系统服务...${NC}"
cat > /etc/systemd/system/xianyu-agent.service <<EOF
[Unit]
Description=Xianyu Agent Service
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=$PROJECT_DIR
Environment="PATH=$PROJECT_DIR/venv/bin"
Environment="COZE_WORKSPACE_PATH=$PROJECT_DIR"
Environment="COZE_WORKLOAD_IDENTITY_API_KEY=${API_KEY:-}"
Environment="COZE_INTEGRATION_MODEL_BASE_URL=${MODEL_URL:-https://ark.cn-beijing.volces.com/api/v3}"
ExecStart=$PROJECT_DIR/venv/bin/python src/main.py -m http -p 8000
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

# 步骤 8: 配置 Nginx
echo -e "${YELLOW}[8/8] 配置 Nginx...${NC}"
cat > /etc/nginx/sites-available/xianyu-agent <<'EOF'
server {
    listen 80;
    server_name _;

    client_max_body_size 10M;

    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_connect_timeout 300s;
        proxy_send_timeout 300s;
        proxy_read_timeout 300s;
    }
}
EOF

# 启用站点
ln -sf /etc/nginx/sites-available/xianyu-agent /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default

# 测试 Nginx 配置
nginx -t

# 重载 systemd
systemctl daemon-reload

# 启动服务
systemctl enable xianyu-agent
systemctl start xianyu-agent
systemctl reload nginx

echo ""
echo -e "${GREEN}======================================"
echo "   ✅ 部署完成！"
echo "======================================${NC}"
echo ""
echo "📋 下一步操作："
echo ""
echo "1. 上传项目代码到服务器："
echo "   scp -r /workspace/projects/* root@你的服务器IP:$PROJECT_DIR/"
echo ""
echo "2. SSH 登录服务器，安装依赖："
echo "   cd $PROJECT_DIR"
echo "   source venv/bin/activate"
echo "   uv pip install -r requirements.txt"
echo ""
echo "3. 重启服务："
echo "   systemctl restart xianyu-agent"
echo ""
echo "4. 访问地址："
echo "   http://你的服务器IP"
echo ""
echo "📖 常用命令："
echo "   查看日志: journalctl -u xianyu-agent -f"
echo "   重启服务: systemctl restart xianyu-agent"
echo "   停止服务: systemctl stop xianyu-agent"
echo "   查看状态: systemctl status xianyu-agent"
echo ""
