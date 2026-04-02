# 🚀 快速部署步骤（已注册GitHub版）

## 📋 你现在需要做的（总共10分钟）

---

## 第一步：在GitHub创建仓库（2分钟）

### 操作步骤：

```
1. 打开浏览器，访问：https://github.com/new
   （或者：GitHub首页 → 右上角 + → New repository）

2. 填写仓库信息：
   - Repository name: xianyu-agent
   - Description: 闲鱼智能助手（可选）
   - 选择 Public（公开）
   - ❌ 不要勾选 "Add a README file"
   - ❌ 不要勾选 "Add .gitignore"
   - ❌ 不要勾选 "Choose a license"

3. 点击绿色的 "Create repository" 按钮

4. 创建成功后，你会看到一个页面，上面有仓库地址，类似：
   https://github.com/你的用户名/xianyu-agent.git
   
5. 复制这个地址！（后面要用）
```

---

## 第二步：推送代码到GitHub（3分钟）

### 在这里告诉我：

**你的GitHub用户名是什么？**

例如：
- 我的用户名是：zhangsan
- 那仓库地址就是：https://github.com/zhangsan/xianyu-agent.git

**告诉我你的用户名，我会帮你推送代码！**

或者你也可以自己操作：

```bash
# 1. 添加远程仓库（把 YOUR_USERNAME 改成你的用户名）
git remote add origin https://github.com/YOUR_USERNAME/xianyu-agent.git

# 2. 推送代码
git branch -M main
git push -u origin main
```

---

## 第三步：部署到Railway（5分钟）

### 3.1 登录Railway

```
1. 访问：https://railway.app
2. 点击右上角 "Login"
3. 选择 "Login with GitHub"
4. 点击 "Authorize Railway"
```

### 3.2 创建项目

```
1. 点击 "+ New Project"
2. 选择 "Deploy from GitHub repo"
3. 第一次使用会提示 "Configure GitHub App"
4. 点击 "Configure GitHub App"
5. 选择 "Only select repositories"
6. 勾选你的 "xianyu-agent" 仓库
7. 点击 "Save"
```

### 3.3 开始部署

```
1. 回到Railway首页
2. 再次点击 "+ New Project"
3. 选择 "Deploy from GitHub repo"
4. 选择 "xianyu-agent"
5. 点击 "Deploy Now"
```

### 3.4 等待部署（约2-3分钟）

你会看到：
```
Building...
Installing dependencies...
Starting deployment...
✅ SUCCESS
```

---

## 第四步：获取访问地址（10秒）

```
1. 点击项目名称（xianyu-agent）
2. 点击 "Settings" 标签
3. 滚动到 "Domains" 部分
4. 点击 "Generate Domain"
5. 等待几秒，会出现一个地址：
   https://xianyu-agent-production-xxxx.up.railway.app
```

**这就是你的访问地址！** 🎉

---

## 📱 手机访问

### 方式1：浏览器直接访问
```
在手机浏览器打开你的Railway地址即可
```

### 方式2：添加到桌面（像APP一样）
```
iOS: Safari → 分享 → 添加到主屏幕
Android: Chrome → 菜单 → 添加到主屏幕
```

---

## 🎯 现在需要你做的

### 步骤1：告诉我你的GitHub用户名

回复格式：
```
我的GitHub用户名是：xxxxxx
```

### 步骤2：我会帮你推送代码

### 步骤3：你去Railway部署

---

## 💡 重要提示

### 如果推送代码遇到问题：

**问题1：需要登录GitHub**
```
git config --global user.name "你的用户名"
git config --global user.email "你的邮箱"
```

**问题2：需要输入密码**
```
GitHub现在需要Personal Access Token，不是密码
创建token：https://github.com/settings/tokens
```

**或者更简单：**
```
告诉我你的用户名，我用其他方式帮你！
```

---

## ⏰ 时间规划

| 步骤 | 时间 | 操作者 |
|------|------|--------|
| 创建GitHub仓库 | 2分钟 | 你 |
| 推送代码 | 3分钟 | 我帮你 |
| 登录Railway | 1分钟 | 你 |
| 部署项目 | 3分钟 | 自动 |
| 获取地址 | 10秒 | 你 |
| **总计** | **约10分钟** | |

---

## 🎉 完成后你将获得

- ✅ 24小时在线的智能体
- ✅ 手机随时访问
- ✅ 电脑关机也能用
- ✅ 完全免费

---

## 📞 需要帮助？

任何步骤遇到问题，直接告诉我：
- 截图
- 错误信息
- 具体卡在哪一步

我立即帮你解决！

---

**现在告诉我你的GitHub用户名，我们继续！** 🚀
