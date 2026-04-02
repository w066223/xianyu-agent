# 🚀 Railway 部署完整指南

## 📋 部署前准备

### ✅ 你需要：
- GitHub 账号（免费）
- Railway 账号（免费，用 GitHub 登录）
- 5-10 分钟时间

---

## 第一步：上传代码到 GitHub

### 1.1 创建 GitHub 仓库

1. 访问 https://github.com
2. 点击右上角 **+** → **New repository**
3. 填写信息：
   - Repository name: `xianyu-agent`
   - Description: `闲鱼智能助手`
   - 选择 **Public**（公开，免费）
   - ✅ 勾选 **Add a README file**
   - ✅ 勾选 **Add .gitignore** → 选择 **Python**
4. 点击 **Create repository**

### 1.2 上传代码到 GitHub

**方法一：使用 Git 命令（推荐）**

```bash
# 1. 初始化 Git 仓库
cd /workspace/projects
git init

# 2. 添加所有文件
git add .

# 3. 提交
git commit -m "feat: 闲鱼智能助手 - 具备记忆、自主判断和扩展能力"

# 4. 连接到 GitHub 仓库（替换 YOUR_USERNAME）
git remote add origin https://github.com/YOUR_USERNAME/xianyu-agent.git

# 5. 推送到 GitHub
git branch -M main
git push -u origin main
```

**方法二：使用 GitHub 网页上传**

1. 在 GitHub 仓库页面，点击 **uploading an existing file**
2. 将 `/workspace/projects` 目录下的所有文件拖拽到上传区域
3. 填写 Commit 信息：`feat: 闲鱼智能助手`
4. 点击 **Commit changes**

**方法三：使用 GitHub Desktop**

1. 下载安装 GitHub Desktop: https://desktop.github.com
2. 打开软件，登录 GitHub 账号
3. File → Add Local Repository → 选择 `/workspace/projects`
4. Publish repository → Repository name: `xianyu-agent`
5. 点击 **Publish repository**

---

## 第二步：部署到 Railway

### 2.1 登录 Railway

1. 访问 https://railway.app
2. 点击右上角 **Login**
3. 选择 **Login with GitHub**
4. 授权 Railway 访问你的 GitHub

### 2.2 创建新项目

1. 登录后，点击 **+ New Project**
2. 选择 **Deploy from GitHub repo**
3. 第一次使用需要点击 **Configure GitHub App**
4. 选择 **Only select repositories**
5. 勾选你的 `xianyu-agent` 仓库
6. 点击 **Save**
7. 回到 Railway，刷新页面，选择 `xianyu-agent`
8. 点击 **Deploy Now**

### 2.3 等待部署

Railway 会自动：
- ✅ 检测到 Python 项目
- ✅ 安装依赖（requirements.txt）
- ✅ 配置环境
- ✅ 启动服务

部署过程约 2-3 分钟，你会看到：
```
Building...
Installing dependencies...
Starting deployment...
SUCCESS
```

### 2.4 获取访问地址

1. 部署成功后，点击项目名称进入详情页
2. 点击 **Settings** 标签
3. 滚动到 **Domains** 部分
4. 点击 **Generate Domain**
5. Railway 会给你一个地址，例如：
   ```
   https://xianyu-agent-production-xxxx.up.railway.app
   ```

**这就是你的公网访问地址！** 🎉

---

## 第三步：手机访问测试

### 3.1 直接访问

在手机浏览器中打开你的 Railway 地址：
```
https://xianyu-agent-production-xxxx.up.railway.app
```

### 3.2 测试功能

尝试以下功能：
- ✅ 点击快捷按钮测试
- ✅ 输入问题测试
- ✅ 检查响应是否正常

---

## 第四步：配置环境变量（可选）

如果需要配置 API 密钥等环境变量：

1. 在 Railway 项目页面，点击 **Variables** 标签
2. 点击 **Add Variable**
3. 添加环境变量：
   ```
   COZE_WORKLOAD_IDENTITY_API_KEY=你的密钥
   ```
4. Railway 会自动重新部署

---

## 🎯 部署成功后的优势

✅ **24小时可用**：服务一直在云端运行
✅ **免费使用**：Railway 免费额度足够个人使用
✅ **公网访问**：手机随时随地访问
✅ **自动重启**：服务异常会自动恢复
✅ **无需维护**：Railway 自动管理服务器

---

## 📱 使用方式

部署成功后，你可以：

1. **手机浏览器访问**
   ```
   https://你的railway地址.up.railway.app
   ```

2. **添加到主屏幕**（像 App 一样使用）
   - iOS Safari：点击分享按钮 → 添加到主屏幕
   - Android Chrome：点击菜单 → 添加到主屏幕

3. **分享给朋友**
   - 直接分享链接给朋友使用

---

## 💰 费用说明

Railway 免费套餐包含：
- ✅ 512 MB 内存
- ✅ 共享 CPU
- ✅ 每月 $5 免费额度
- ✅ 足够个人使用

**费用估算：**
- 简单应用：约 $2-3/月
- 完全在免费额度内，**0 费用**

---

## ❓ 常见问题

### Q1: 部署失败？

**检查项：**
1. 确认 `requirements.txt` 存在
2. 确认 `Procfile` 文件存在
3. 查看 Railway 日志，找到错误原因

**解决方法：**
```bash
# 本地测试是否正常
python src/main.py -m http -p 8000
```

### Q2: 访问显示 502 错误？

**原因：** 服务启动中或启动失败

**解决方法：**
1. 查看 Railway 日志
2. 确认环境变量是否正确
3. 检查端口是否使用 `$PORT`

### Q3: 响应很慢？

**原因：** Railway 免费套餐资源有限

**解决方法：**
- 等待服务预热（首次访问较慢）
- 升级到付费套餐（如需要）

### Q4: 如何更新代码？

**方法：**
```bash
# 1. 修改代码后提交到 GitHub
git add .
git commit -m "update: 更新功能"
git push

# 2. Railway 会自动检测并重新部署
# 或在 Railway 项目页面点击 "Redeploy"
```

### Q5: 如何查看日志？

**方法：**
1. 进入 Railway 项目页面
2. 点击 **Deployments** 标签
3. 点击最新的部署
4. 查看 **Build Logs** 和 **Deploy Logs**

---

## 🔧 高级配置

### 自定义域名

如果你有自己的域名：

1. 在 Railway 项目 Settings → Domains
2. 点击 **Custom Domain**
3. 输入你的域名，如：`xianyu.yourdomain.com`
4. 按提示在域名服务商添加 CNAME 记录
5. 等待 DNS 生效

### 设置健康检查

在 `railway.json` 中添加：
```json
{
  "deploy": {
    "healthcheckPath": "/",
    "healthcheckTimeout": 100
  }
}
```

---

## 📞 获取帮助

如遇问题：

1. **查看 Railway 文档**: https://docs.railway.app
2. **查看项目日志**: Railway 项目页面 → Deployments
3. **检查 GitHub 仓库**: 确认所有文件都已上传

---

## 🎉 部署成功！

现在你可以在手机上使用闲鱼智能助手了！

**访问地址：**
```
https://你的railway地址.up.railway.app
```

**随时随地，免费使用！** 📱✨
