# ⚡ 云服务器快速部署（10分钟）

## 🎯 最快部署路径

### 前置准备
- ✅ 云服务器（已购买）
- ✅ 服务器 IP 地址
- ✅ 服务器密码

---

## 📝 快速部署（4步）

### 第 1 步：连接服务器（1分钟）

```bash
ssh root@你的服务器IP
# 输入密码
```

### 第 2 步：运行部署脚本（3分钟）

```bash
# 下载并运行脚本
curl -o deploy.sh https://raw.githubusercontent.com/你的仓库/deploy.sh
chmod +x deploy.sh
sudo bash deploy.sh
```

**等待脚本自动完成：**
- ✅ 更新系统
- ✅ 安装 Python
- ✅ 安装 Nginx
- ✅ 创建服务

### 第 3 步：上传代码（3分钟）

**方式 A：从本地上传**
```bash
# 在本地电脑执行
scp -r /workspace/projects/* root@你的服务器IP:/opt/xianyu-agent/
```

**方式 B：从 GitHub 克隆**
```bash
# 在服务器执行
cd /opt/xianyu-agent
git clone https://github.com/YOUR_USERNAME/xianyu-agent.git .
```

### 第 4 步：启动服务（3分钟）

```bash
# 在服务器执行
cd /opt/xianyu-agent
source venv/bin/activate
uv pip install -r requirements.txt
systemctl restart xianyu-agent
```

---

## ✅ 完成！

访问地址：
```
http://你的服务器IP
```

---

## 📱 常用命令

```bash
# 查看状态
systemctl status xianyu-agent

# 查看日志
journalctl -u xianyu-agent -f

# 重启服务
systemctl restart xianyu-agent
```

---

## 🔧 故障排查

### 无法访问？
1. 检查防火墙：`ufw status`
2. 开放端口：`ufw allow 80`
3. 检查服务：`systemctl status xianyu-agent`

### 服务启动失败？
查看日志：`journalctl -u xianyu-agent -n 50`

---

**详细文档：** `CLOUD_SERVER_DEPLOY_GUIDE.md`
