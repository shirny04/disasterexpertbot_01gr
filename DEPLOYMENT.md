# 防灾害专家问答机器人 - 部署指南
# Disaster Prevention Expert Q&A Bot - Deployment Guide

## 目录 / Table of Contents

1. [本地部署 / Local Deployment](#1-本地部署--local-deployment)
2. [GitHub Pages部署 / GitHub Pages Deployment](#2-github-pages部署--github-pages-deployment)
3. [Netlify部署 / Netlify Deployment](#3-netlify部署--netlify-deployment)
4. [Vercel部署 / Vercel Deployment](#4-vercel部署--vercel-deployment)
5. [传统服务器部署 / Traditional Server Deployment](#5-传统服务器部署--traditional-server-deployment)
6. [Docker部署 / Docker Deployment](#6-docker部署--docker-deployment)
7. [故障排除 / Troubleshooting](#7-故障排除--troubleshooting)

---

## 1. 本地部署 / Local Deployment

### 方法一：直接打开文件 / Method 1: Open File Directly

**最简单的方式 / Easiest Method**

1. 找到 `index.html` 文件
   Locate the `index.html` file

2. 双击文件，在默认浏览器中打开
   Double-click the file to open in default browser

3. 开始使用！
   Start using!

**优点 / Advantages:**
- ✅ 无需安装任何软件 / No software installation needed
- ✅ 即时可用 / Immediately available
- ✅ 离线可用 / Works offline

**限制 / Limitations:**
- ⚠️ 图片上传功能可能受浏览器安全策略限制
- ⚠️ Image upload may be limited by browser security policies

---

### 方法二：使用本地服务器 / Method 2: Use Local Server

#### Python 3

```bash
# 进入项目目录
cd disaster-bot

# 启动HTTP服务器（端口8080）
python -m http.server 8080

# 在浏览器中访问
# Visit in browser:
# http://localhost:8080
```

#### Node.js (http-server)

```bash
# 安装http-server（首次需要）
npm install -g http-server

# 进入项目目录
cd disaster-bot

# 启动服务器
http-server -p 8080

# 访问
# Visit:
# http://localhost:8080
```

#### PHP

```bash
# 进入项目目录
cd disaster-bot

# 启动PHP内置服务器
php -S localhost:8080

# 访问
# Visit:
# http://localhost:8080
```

**优点 / Advantages:**
- ✅ 完整的功能支持 / Full feature support
- ✅ 模拟真实Web环境 / Simulates real web environment
- ✅ 便于测试 / Easy to test

---

## 2. GitHub Pages部署 / GitHub Pages Deployment

### 步骤 / Steps

#### Step 1: 创建GitHub仓库 / Create GitHub Repository

1. 登录 GitHub (https://github.com)
2. 点击 "New repository"
3. 输入仓库名称，如 `disaster-prevention-bot`
4. 选择 Public 或 Private
5. 点击 "Create repository"

#### Step 2: 上传文件 / Upload Files

**方法A：使用Git命令 / Method A: Using Git Commands**

```bash
# 进入项目目录
cd disaster-bot

# 初始化Git仓库
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: Disaster prevention bot"

# 添加远程仓库（替换为你的仓库地址）
git remote add origin https://github.com/你的用户名/disaster-prevention-bot.git

# 推送到GitHub
git push -u origin main
```

**方法B：通过网页上传 / Method B: Via Web Interface**

1. 在GitHub仓库页面点击 "Add file" > "Upload files"
2. 拖拽所有文件到上传区域
3. 点击 "Commit changes"

#### Step 3: 启用GitHub Pages / Enable GitHub Pages

1. 进入仓库的 "Settings"
2. 左侧菜单找到 "Pages"
3. 在 "Source" 下拉框中选择分支（通常是 main）
4. 文件夹选择 "/ (root)"
5. 点击 "Save"

#### Step 4: 访问网站 / Access Website

等待几分钟部署完成后，访问：
```
https://你的用户名.github.io/disaster-prevention-bot/
```

**自定义域名（可选）/ Custom Domain (Optional):**

1. 在Pages设置中添加自定义域名
2. 在DNS服务商处配置CNAME记录
3. 在项目根目录创建 `CNAME` 文件，写入你的域名

**优点 / Advantages:**
- ✅ 完全免费 / Completely free
- ✅ 自动HTTPS / Automatic HTTPS
- ✅ 全球CDN / Global CDN
- ✅ 易于更新 / Easy to update

---

## 3. Netlify部署 / Netlify Deployment

### 方法一：拖拽部署 / Method 1: Drag and Drop

**最简单的部署方式 / Easiest Deployment**

1. 访问 https://app.netlify.com/drop
2. 将 `disaster-bot` 文件夹拖拽到指定区域
3. 等待部署完成（约10-30秒）
4. 获得随机生成的URL，如 `https://xxx-xxx-xxx.netlify.app`

### 方法二：通过Git连接 / Method 2: Connect via Git

#### Step 1: 注册Netlify账号 / Sign up for Netlify

访问 https://www.netlify.com 并注册

#### Step 2: 连接GitHub仓库 / Connect GitHub Repository

1. 登录后点击 "New site from Git"
2. 选择 "GitHub"
3. 授权Netlify访问你的GitHub
4. 选择你的仓库
5. 保持默认构建设置（无需构建命令）
6. 点击 "Deploy site"

#### Step 3: 配置自定义域名（可选）/ Configure Custom Domain (Optional)

1. 进入 "Domain settings"
2. 点击 "Add custom domain"
3. 输入你的域名
4. 按照提示配置DNS

**环境变量配置（如需要）/ Environment Variables (if needed):**

Netlify > Site settings > Build & deploy > Environment

**优点 / Advantages:**
- ✅ 超快部署 / Ultra-fast deployment
- ✅ 自动HTTPS / Automatic HTTPS
- ✅ 全球CDN / Global CDN
- ✅ 免费套餐 generous / Generous free tier
- ✅ 支持持续集成 / Supports continuous integration

---

## 4. Vercel部署 / Vercel Deployment

### 步骤 / Steps

#### Step 1: 注册Vercel / Sign up for Vercel

访问 https://vercel.com 并使用GitHub账号登录

#### Step 2: 导入项目 / Import Project

1. 点击 "New Project"
2. 选择 "Import Git Repository"
3. 选择你的GitHub仓库
4. 保持默认配置：
   - Framework Preset: Other
   - Build Command: 留空
   - Output Directory: 留空
5. 点击 "Deploy"

#### Step 3: 等待部署完成 / Wait for Deployment

通常只需几秒钟，你会获得一个类似这样的URL：
```
https://disaster-prevention-bot.vercel.app
```

**配置文件（可选）/ Configuration File (Optional):**

创建 `vercel.json` 文件以自定义配置：

```json
{
  "routes": [
    { "handle": "filesystem" },
    { "src": "/.*", "dest": "/index.html" }
  ]
}
```

**优点 / Advantages:**
- ✅ 极速部署 / Lightning-fast deployment
- ✅ 自动HTTPS / Automatic HTTPS
- ✅ 边缘网络 / Edge network
- ✅ 与GitHub完美集成 / Perfect GitHub integration
- ✅ 免费套餐 / Free tier

---

## 5. 传统服务器部署 / Traditional Server Deployment

### Nginx配置 / Nginx Configuration

#### Step 1: 安装Nginx / Install Nginx

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install nginx

# CentOS/RHEL
sudo yum install nginx

# 启动Nginx
sudo systemctl start nginx
sudo systemctl enable nginx
```

#### Step 2: 上传文件 / Upload Files

```bash
# 创建网站目录
sudo mkdir -p /var/www/disaster-bot

# 上传文件（使用scp、ftp或其他方式）
scp -r disaster-bot/* user@your-server:/var/www/disaster-bot/

# 设置权限
sudo chown -R www-data:www-data /var/www/disaster-bot
sudo chmod -R 755 /var/www/disaster-bot
```

#### Step 3: 配置Nginx / Configure Nginx

创建配置文件 `/etc/nginx/sites-available/disaster-bot`:

```nginx
server {
    listen 80;
    server_name your-domain.com;
    
    root /var/www/disaster-bot;
    index index.html;
    
    # 启用gzip压缩
    gzip on;
    gzip_types text/plain text/css application/json application/javascript text/xml application/xml;
    
    # 缓存静态资源
    location ~* \.(jpg|jpeg|png|gif|ico|css|js)$ {
        expires 30d;
        add_header Cache-Control "public, immutable";
    }
    
    # 主页面
    location / {
        try_files $uri $uri/ =404;
    }
    
    # 日志
    access_log /var/log/nginx/disaster-bot.access.log;
    error_log /var/log/nginx/disaster-bot.error.log;
}
```

#### Step 4: 启用站点 / Enable Site

```bash
# 创建符号链接
sudo ln -s /etc/nginx/sites-available/disaster-bot /etc/nginx/sites-enabled/

# 测试配置
sudo nginx -t

# 重新加载Nginx
sudo systemctl reload nginx
```

#### Step 5: 配置HTTPS（推荐）/ Configure HTTPS (Recommended)

```bash
# 安装Certbot
sudo apt install certbot python3-certbot-nginx

# 获取SSL证书
sudo certbot --nginx -d your-domain.com

# 自动续期
sudo systemctl enable certbot.timer
```

### Apache配置 / Apache Configuration

#### Step 1: 安装Apache / Install Apache

```bash
# Ubuntu/Debian
sudo apt install apache2

# CentOS/RHEL
sudo yum install httpd
```

#### Step 2: 创建虚拟主机配置 / Create Virtual Host Configuration

`/etc/apache2/sites-available/disaster-bot.conf`:

```apache
<VirtualHost *:80>
    ServerName your-domain.com
    DocumentRoot /var/www/disaster-bot
    
    <Directory /var/www/disaster-bot>
        Options Indexes FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>
    
    ErrorLog ${APACHE_LOG_DIR}/disaster-bot-error.log
    CustomLog ${APACHE_LOG_DIR}/disaster-bot-access.log combined
</VirtualHost>
```

#### Step 3: 启用站点 / Enable Site

```bash
# 启用站点
sudo a2ensite disaster-bot

# 启用mod_rewrite（如需要）
sudo a2enmod rewrite

# 重新加载Apache
sudo systemctl reload apache2
```

---

## 6. Docker部署 / Docker Deployment

### 创建Dockerfile

```dockerfile
# 使用Nginx作为基础镜像
FROM nginx:alpine

# 复制文件到Nginx默认目录
COPY . /usr/share/nginx/html/

# 暴露80端口
EXPOSE 80

# 启动Nginx
CMD ["nginx", "-g", "daemon off;"]
```

### 创建docker-compose.yml

```yaml
version: '3.8'

services:
  disaster-bot:
    build: .
    ports:
      - "8080:80"
    restart: unless-stopped
    volumes:
      - ./index.html:/usr/share/nginx/html/index.html:ro
```

### 构建和运行 / Build and Run

```bash
# 构建镜像
docker build -t disaster-bot .

# 运行容器
docker run -d -p 8080:80 --name disaster-bot-container disaster-bot

# 或使用docker-compose
docker-compose up -d

# 访问
# http://localhost:8080
```

### 部署到服务器 / Deploy to Server

```bash
# 上传文件到服务器
scp -r disaster-bot user@server:~/

# 在服务器上构建和运行
ssh user@server
cd disaster-bot
docker-compose up -d
```

**优点 / Advantages:**
- ✅ 环境一致 / Consistent environment
- ✅ 易于扩展 / Easy to scale
- ✅ 隔离性好 / Good isolation
- ✅ 快速部署 / Fast deployment

---

## 7. 故障排除 / Troubleshooting

### 常见问题 / Common Issues

#### 问题1: 页面显示空白 / Page Shows Blank

**可能原因 / Possible Causes:**
- JavaScript错误
- 文件路径不正确

**解决方案 / Solutions:**
```bash
# 检查浏览器控制台错误
# Check browser console for errors

# 确保所有文件在同一目录
# Ensure all files are in the same directory
ls -la disaster-bot/
```

#### 问题2: 样式不加载 / Styles Not Loading

**可能原因 / Possible Causes:**
- CSS文件路径错误
- MIME类型配置错误

**解决方案 / Solutions:**
```nginx
# Nginx配置中添加
# Add to Nginx config
location ~* \.css$ {
    add_header Content-Type text/css;
}
```

#### 问题3: 图片上传失败 / Image Upload Fails

**可能原因 / Possible Causes:**
- 浏览器安全策略（file://协议）
- 文件大小超限

**解决方案 / Solutions:**
```bash
# 使用本地服务器而不是直接打开文件
# Use local server instead of opening file directly
python -m http.server 8080
```

#### 问题4: 语言切换不工作 / Language Toggle Not Working

**可能原因 / Possible Causes:**
- JavaScript未加载
- 浏览器缓存问题

**解决方案 / Solutions:**
```javascript
// 清除缓存后刷新
// Clear cache and refresh
// Ctrl + Shift + R (Windows/Linux)
// Cmd + Shift + R (Mac)
```

#### 问题5: 移动端显示异常 / Mobile Display Issues

**解决方案 / Solutions:**
```html
<!-- 确保meta viewport标签存在 -->
<!-- Ensure meta viewport tag exists -->
<meta name="viewport" content="width=device-width, initial-scale=1.0">
```

### 性能优化建议 / Performance Optimization Tips

#### 1. 压缩文件 / Compress Files

```bash
# 使用gzip压缩
gzip -k index.html

# 或使用工具如uglifyjs压缩JavaScript
npm install -g uglify-js
uglifyjs script.js -o script.min.js
```

#### 2. 启用浏览器缓存 / Enable Browser Caching

```nginx
# Nginx配置
# Nginx configuration
location ~* \.(js|css|png|jpg|jpeg|gif|ico)$ {
    expires 30d;
    add_header Cache-Control "public, immutable";
}
```

#### 3. 使用CDN / Use CDN

- Cloudflare (免费 / Free)
- AWS CloudFront
- 阿里云CDN

#### 4. 图片优化 / Image Optimization

```bash
# 使用imagemin压缩图片
npm install -g imagemin-cli
imagemin *.jpg *.png --out-dir=optimized/
```

### 监控和日志 / Monitoring and Logging

#### Nginx日志查看 / View Nginx Logs

```bash
# 访问日志
# Access log
tail -f /var/log/nginx/disaster-bot.access.log

# 错误日志
# Error log
tail -f /var/log/nginx/disaster-bot.error.log
```

#### 使用分析工具 / Use Analytics Tools

- Google Analytics
- Matomo (开源 / Open source)
- Plausible (隐私友好 / Privacy-friendly)

---

## 部署检查清单 / Deployment Checklist

在正式发布前，请确认：

Before going live, please confirm:

- [ ] 所有功能测试通过 / All functions tested and working
- [ ] 响应式设计正常 / Responsive design working properly
- [ ] 中英双语切换正常 / Bilingual toggle working
- [ ] 图片上传功能正常 / Image upload working
- [ ] 问答功能正常 / Q&A function working
- [ ] HTTPS已配置 / HTTPS configured
- [ ] 自定义域名已设置（如需要）/ Custom domain set (if needed)
- [ ] 性能优化完成 / Performance optimized
- [ ] SEO元标签已添加 / SEO meta tags added
- [ ]  analytics已集成 / Analytics integrated
- [ ] 备份已完成 / Backup completed
- [ ] 文档已完善 / Documentation complete

---

## 后续维护 / Ongoing Maintenance

### 更新内容 / Update Content

```bash
# 修改index.html中的知识库
# Modify knowledge base in index.html

# 提交更改
git add index.html
git commit -m "Update knowledge base"
git push

# 部署平台会自动检测并重新部署
# Deployment platforms will auto-detect and redeploy
```

### 监控网站状态 / Monitor Website Status

```bash
# 使用uptime监控
# Use uptime monitoring services:
- UptimeRobot (免费 / Free)
- Pingdom
- StatusCake
```

### 定期备份 / Regular Backups

```bash
# 创建备份脚本
#!/bin/bash
DATE=$(date +%Y%m%d)
tar -czf disaster-bot-backup-$DATE.tar.gz disaster-bot/
aws s3 cp disaster-bot-backup-$DATE.tar.gz s3://your-backup-bucket/
```

---

## 技术支持 / Technical Support

如遇到部署问题，请：

If you encounter deployment issues:

1. 检查上述故障排除部分 / Check troubleshooting section above
2. 查看浏览器控制台错误 / Check browser console errors
3. 查看服务器日志 / Check server logs
4. 联系技术支持 / Contact technical support

---

**祝部署顺利！Happy deploying!** 🚀
