# 🖥️ 云服务器部署完整指南

## 📋 目录
- [云服务器推荐](#云服务器推荐)
- [购买流程](#购买流程)
- [部署步骤](#部署步骤)
- [域名配置](#域名配置)
- [HTTPS 配置](#https-配置)
- [维护指南](#维护指南)

---

## 🎯 云服务器推荐

### 国内云服务器（推荐）

| 云服务商 | 推荐配置 | 月费用 | 优势 | 推荐度 |
|---------|---------|--------|------|--------|
| **阿里云** | 2核4G | ¥50-100 | 国内最大，稳定可靠 | ⭐⭐⭐⭐⭐ |
| **腾讯云** | 2核4G | ¥50-100 | 新用户优惠多 | ⭐⭐⭐⭐⭐ |
| **华为云** | 2核4G | ¥50-100 | 企业级服务 | ⭐⭐⭐⭐ |
| **UCloud** | 2核4G | ¥40-80 | 性价比高 | ⭐⭐⭐⭐ |

### 推荐配置
- **CPU**: 2核
- **内存**: 4GB
- **硬盘**: 40GB SSD
- **带宽**: 3-5Mbps
- **系统**: Ubuntu 22.04 LTS

### 费用估算
- **基础配置**: ¥50-100/月
- **活动优惠**: 新用户首年 ¥100-300
- **完全满足**: 个人使用需求

---

## 💳 购买流程

### 阿里云（推荐）

#### 步骤 1: 注册账号
1. 访问 https://www.aliyun.com
2. 点击右上角 **免费注册**
3. 完成实名认证

#### 步骤 2: 购买 ECS
1. 点击 **产品** → **云服务器 ECS**
2. 点击 **立即购买**
3. 选择配置：
   - **地域**: 华东/华北（离你近的）
   - **实例规格**: 2核4G
   - **镜像**: Ubuntu 22.04 64位
   - **存储**: 40GB SSD
   - **带宽**: 3Mbps
   - **购买时长**: 1个月（可续费）

4. 设置登录凭证：
   - **登录名**: root
   - **密码**: 设置强密码（记住这个密码！）

5. 确认订单并支付

#### 步骤 3: 获取服务器 IP
1. 进入 **控制台** → **云服务器 ECS**
2. 找到你的服务器
3. 复制 **公网 IP**（类似 47.xxx.xxx.xxx）

---

### 腾讯云（备选）

#### 步骤 1: 注册账号
1. 访问 https://cloud.tencent.com
2. 注册并完成实名认证

#### 步骤 2: 购买 CVM
1. 点击 **产品** → **云服务器**
2. 选择配置（同阿里云）
3. 完成购买

#### 步骤 3: 获取服务器 IP
控制台 → 云服务器 → 复制公网 IP

---

## 🚀 部署步骤

### 方式一：一键部署脚本（推荐）⭐

#### 1. 连接服务器

**Windows 用户：**
```bash
# 下载 PuTTY 或使用 Windows Terminal
ssh root@你的服务器IP
```

**Mac/Linux 用户：**
```bash
ssh root@你的服务器IP
# 输入密码（购买时设置的）
```

#### 2. 上传部署脚本

**方式A：直接下载（推荐）**
```bash
# 在服务器上执行
curl -o deploy.sh https://raw.githubusercontent.com/你的仓库地址/deploy.sh
chmod +x deploy.sh
sudo bash deploy.sh
```

**方式B：从本地上传**
```bash
# 在本地电脑执行
scp /workspace/projects/deploy.sh root@你的服务器IP:/root/
```

然后在服务器上执行：
```bash
chmod +x deploy.sh
sudo bash deploy.sh
```

#### 3. 上传项目代码

```bash
# 在本地电脑执行（上传整个项目）
scp -r /workspace/projects/* root@你的服务器IP:/opt/xianyu-agent/
```

或使用 Git：
```bash
# 在服务器上执行
cd /opt/xianyu-agent
git clone https://github.com/YOUR_USERNAME/xianyu-agent.git .
```

#### 4. 安装依赖

```bash
# SSH 登录服务器
ssh root@你的服务器IP

# 进入项目目录
cd /opt/xianyu-agent

# 激活虚拟环境
source venv/bin/activate

# 安装依赖
uv pip install -r requirements.txt

# 重启服务
systemctl restart xianyu-agent
```

#### 5. 验证部署

```bash
# 查看服务状态
systemctl status xianyu-agent

# 查看日志
journalctl -u xianyu-agent -f
```

#### 6. 访问测试

在浏览器中访问：
```
http://你的服务器IP
```

看到闲鱼智能助手界面，部署成功！✅

---

### 方式二：手动部署（适合学习）

#### 1. 连接服务器
```bash
ssh root@你的服务器IP
```

#### 2. 更新系统
```bash
apt-get update && apt-get upgrade -y
```

#### 3. 安装 Python 3.11
```bash
apt-get install -y python3.11 python3.11-venv python3-pip
ln -sf /usr/bin/python3.11 /usr/bin/python3
```

#### 4. 创建项目目录
```bash
mkdir -p /opt/xianyu-agent
cd /opt/xianyu-agent
```

#### 5. 创建虚拟环境
```bash
python3 -m venv venv
source venv/bin/activate
```

#### 6. 上传代码
```bash
# 方式A: 使用 scp（在本地执行）
scp -r /workspace/projects/* root@你的服务器IP:/opt/xianyu-agent/

# 方式B: 使用 git（在服务器执行）
git clone https://github.com/YOUR_USERNAME/xianyu-agent.git .
```

#### 7. 安装依赖
```bash
pip install --upgrade pip
pip install uv
uv pip install -r requirements.txt
```

#### 8. 启动服务
```bash
# 测试启动
python src/main.py -m http -p 8000

# 后台运行
nohup python src/main.py -m http -p 8000 > app.log 2>&1 &
```

#### 9. 配置 Nginx（推荐）
```bash
# 安装 Nginx
apt-get install -y nginx

# 配置反向代理
cat > /etc/nginx/sites-available/xianyu-agent <<'EOF'
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
EOF

# 启用配置
ln -s /etc/nginx/sites-available/xianyu-agent /etc/nginx/sites-enabled/
rm /etc/nginx/sites-enabled/default

# 重载 Nginx
nginx -t
systemctl reload nginx
```

---

## 🌐 域名配置（可选）

### 购买域名

1. **阿里云**：https://wanwang.aliyun.com
2. **腾讯云**：https://dnspod.cloud.tencent.com
3. **GoDaddy**：https://www.godaddy.com

**推荐域名：**
- `.com`: ¥55/年
- `.cn`: ¥29/年

### 域名解析

#### 阿里云域名解析
1. 登录阿里云控制台
2. 进入 **域名** → **解析设置**
3. 添加记录：
   ```
   记录类型: A
   主机记录: @ (或 www)
   记录值: 你的服务器IP
   ```

#### DNSPod 解析（推荐）
1. 访问 https://dnspod.cn
2. 添加域名
3. 添加 A 记录指向服务器 IP

### 等待生效
- 解析生效时间：10分钟 - 2小时
- 检查解析：`ping 你的域名.com`

---

## 🔒 HTTPS 配置（推荐）

### 使用 Let's Encrypt 免费证书

#### 1. 安装 Certbot
```bash
apt-get install -y certbot python3-certbot-nginx
```

#### 2. 申请证书
```bash
# 确保域名已解析到服务器
certbot --nginx -d 你的域名.com

# 如果有 www
certbot --nginx -d 你的域名.com -d www.你的域名.com
```

#### 3. 自动续期
```bash
# 测试续期
certbot renew --dry-run

# Certbot 会自动添加定时任务
```

#### 4. 验证 HTTPS
访问：`https://你的域名.com`

看到小锁图标，HTTPS 配置成功！✅

---

## 📊 监控与维护

### 常用命令

#### 服务管理
```bash
# 启动服务
systemctl start xianyu-agent

# 停止服务
systemctl stop xianyu-agent

# 重启服务
systemctl restart xianyu-agent

# 查看状态
systemctl status xianyu-agent

# 查看日志
journalctl -u xianyu-agent -f
```

#### Nginx 管理
```bash
# 重载配置
systemctl reload nginx

# 查看状态
systemctl status nginx

# 查看日志
tail -f /var/log/nginx/access.log
tail -f /var/log/nginx/error.log
```

#### 系统监控
```bash
# 查看 CPU 和内存
htop

# 查看磁盘
df -h

# 查看网络
iftop

# 查看进程
ps aux | grep python
```

### 性能优化

#### 1. 开启 Gzip 压缩
编辑 Nginx 配置：
```nginx
gzip on;
gzip_types text/plain text/css application/json application/javascript text/xml;
gzip_min_length 1000;
```

#### 2. 设置缓存
```nginx
location ~* \.(jpg|jpeg|png|gif|ico|css|js)$ {
    expires 30d;
    add_header Cache-Control "public, immutable";
}
```

#### 3. 调整 Python 进程数
使用 Gunicorn（生产环境推荐）：
```bash
pip install gunicorn
gunicorn -w 4 -k uvicorn.workers.UvicornWorker src.main:app -b 0.0.0.0:8000
```

---

## 🔧 故障排查

### 问题 1: 服务无法启动

**检查步骤：**
```bash
# 查看详细日志
journalctl -u xianyu-agent -n 100

# 检查端口占用
netstat -tunlp | grep 8000

# 手动启动测试
cd /opt/xianyu-agent
source venv/bin/activate
python src/main.py -m http -p 8000
```

### 问题 2: 无法访问

**检查步骤：**
```bash
# 检查防火墙
ufw status
ufw allow 80
ufw allow 443

# 检查安全组（阿里云/腾讯云）
# 在控制台 -> 安全组 -> 添加规则
# 开放 80 和 443 端口
```

### 问题 3: 内存不足

**解决方案：**
```bash
# 创建 Swap
fallocate -l 2G /swapfile
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile

# 永久生效
echo '/swapfile none swap sw 0 0' >> /etc/fstab
```

---

## 💰 费用总结

### 月度费用估算

| 项目 | 费用 |
|------|------|
| 云服务器（2核4G） | ¥50-100 |
| 域名（.com） | ¥4.5/月（年付¥55） |
| HTTPS 证书 | 免费 |
| **总计** | **¥54.5-104.5/月** |

### 省钱技巧

1. **新用户优惠**：首年 1-3 折
2. **年付折扣**：比月付便宜 20-30%
3. **活动促销**：双11、618 有大额优惠
4. **学生认证**：有学生优惠计划

---

## 📱 使用方式

部署完成后，你可以：

### 1. 直接访问
```
http://你的服务器IP
或
https://你的域名.com
```

### 2. 添加到手机主屏幕
- iOS: Safari → 分享 → 添加到主屏幕
- Android: Chrome → 菜单 → 添加到主屏幕

### 3. 分享给朋友
直接分享链接或二维码

---

## 🎯 下一步

1. ✅ 购买云服务器
2. ✅ 运行部署脚本
3. ✅ 上传项目代码
4. ✅ 安装依赖
5. ✅ 访问测试
6. 🌐 配置域名（可选）
7. 🔒 配置 HTTPS（可选）

---

**祝你部署顺利！** 🚀

如有问题，查看故障排查章节或查看服务日志。
