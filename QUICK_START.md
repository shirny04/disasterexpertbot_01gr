# 快速开始指南 / Quick Start Guide

## 🚀 3步开始使用 / 3 Steps to Get Started

### 步骤1：找到文件 / Step 1: Locate Files

所有文件位于：
All files are located at:

```
C:\Users\shirn\.qoderworkcn\workspace\mqacgoow5o9eun7d\outputs\disaster-bot\
```

### 步骤2：启动机器人 / Step 2: Start the Bot

**选项A - 最简单（推荐）/ Option A - Easiest (Recommended)**

双击 `index.html` 文件  
Double-click the `index.html` file

**选项B - 使用启动脚本 / Option B - Use Startup Script**

Windows用户：双击 `start.bat`  
Mac/Linux用户：运行 `./start.sh`

### 步骤3：开始使用 / Step 3: Start Using

浏览器会自动打开，您将看到：
The browser will open automatically, and you will see:

- 📋 **案例栏目** - 浏览地震案例
- 📋 **治理建议** - 查看防灾建议
- 📋 **地震前兆** - 学习前兆知识 + 图片识别
- 📋 **专家问答** - 提问并获得答案

---

## 💡 核心功能演示 / Core Features Demo

### 1. 语言切换 / Language Toggle

点击右上角的 **"English"** 或 **"中文"** 按钮  
Click the **"English"** or **"中文"** button in the top right corner

### 2. 浏览案例 / Browse Cases

点击 **"案例"** 标签  
Click the **"Cases"** tab

查看：
- 汶川大地震
- 唐山大地震
- 日本311地震
- 应急处置要点

### 3. 查看治理建议 / View Governance Recommendations

点击 **"治理建议"** 标签  
Click the **"Governance Recommendations"** tab

查看学校、政府、社区三个层面的建议  
View recommendations for schools, government, and communities

### 4. 学习地震前兆 / Learn Earthquake Precursors

点击 **"地震前兆"** 标签  
Click the **"Earthquake Precursors"** tab

了解：
- 动物异常行为
- 地下水异常
- 地光现象
- 地面裂缝
- 气象异常

### 5. 上传图片识别 / Upload Image for Recognition

在"地震前兆"栏目中：
In the "Earthquake Precursors" section:

1. 点击上传区域或拖拽图片  
   Click the upload area or drag an image

2. 等待分析（约2秒）  
   Wait for analysis (about 2 seconds)

3. 查看分析结果和警告等级  
   View analysis results and warning level

⚠️ **注意：** 当前为模拟演示，实际部署需接入AI服务  
⚠️ **Note:** Currently a simulation demo. Connect to AI service for production.

### 6. 专家问答 / Expert Q&A

点击 **"专家问答"** 标签  
Click the **"Expert Q&A"** tab

输入问题，例如：
Enter a question, such as:

**中文示例：**
- "汶川地震的情况如何？"
- "学校应该如何防灾？"
- "地震前动物会有什么异常？"

**English Examples:**
- "What happened in Wenchuan earthquake?"
- "How should schools prevent disasters?"
- "What abnormal animal behavior before earthquakes?"

按 **Ctrl+Enter** 或点击 **"提交问题"** 按钮  
Press **Ctrl+Enter** or click **"Submit Question"** button

---

## 📱 在不同设备上使用 / Use on Different Devices

### 桌面电脑 / Desktop Computer
- 完整功能支持
- 最佳浏览体验
- 推荐使用Chrome或Edge浏览器

### 平板电脑 / Tablet
- 自动适配屏幕
- 触摸操作友好
- 支持横屏和竖屏

### 手机 / Mobile Phone
- 单列布局
- 字体自动调整
- 所有功能可用

---

## 🌐 在线访问（可选）/ Online Access (Optional)

如果想让其他人也能访问，可以部署到网上：
If you want others to access it too, you can deploy it online:

### 免费部署选项 / Free Deployment Options

1. **GitHub Pages**
   - 完全免费
   - 自动HTTPS
   - 详见 DEPLOYMENT.md

2. **Netlify**
   - 拖拽即可部署
   - 10秒完成
   - 详见 DEPLOYMENT.md

3. **Vercel**
   - 极速部署
   - 全球CDN
   - 详见 DEPLOYMENT.md

---

## ❓ 常见问题 / FAQ

### Q: 为什么图片上传后没有反应？
### Q: Why is there no response after uploading an image?

A: 如果直接打开HTML文件，浏览器可能限制文件访问。请使用本地服务器（双击start.bat）。  
A: If you open the HTML file directly, the browser may restrict file access. Please use a local server (double-click start.bat).

### Q: 如何添加更多问答内容？
### Q: How to add more Q&A content?

A: 编辑 index.html 文件中的 `knowledgeBase` 数组，添加新的条目。详见 README.md。  
A: Edit the `knowledgeBase` array in index.html to add new entries. See README.md for details.

### Q: 可以在没有网络的情况下使用吗？
### Q: Can I use it without internet?

A: 可以！这是纯前端应用，完全离线可用。  
A: Yes! This is a pure frontend application, fully usable offline.

### Q: 如何修改界面颜色？
### Q: How to change interface colors?

A: 编辑 index.html 中的 `<style>` 部分，修改CSS颜色值。  
A: Edit the `<style>` section in index.html to modify CSS color values.

---

## 📚 更多文档 / More Documentation

- **README.md** - 完整使用说明
- **TESTING.md** - 测试指南
- **DEPLOYMENT.md** - 部署指南
- **PROJECT_SUMMARY.md** - 项目总结

---

## 🎯 下一步 / Next Steps

1. ✅ 熟悉各个栏目功能
2. ✅ 尝试中英文切换
3. ✅ 测试问答功能
4. ✅ 体验图片识别
5. 📖 阅读完整文档了解更多

---

**祝您使用愉快！**  
**Enjoy using the bot!** 🎉

如有任何问题，请参考完整文档或联系技术支持。  
For any questions, please refer to the full documentation or contact technical support.
