# 防灾害专家问答机器人 / Disaster Prevention Expert Q&A Bot

## 项目简介 / Project Overview

这是一个功能完整的防灾害专家问答机器人，基于权威防灾资料构建，提供中英双语智能问答服务。

This is a fully functional disaster prevention expert Q&A bot built on authoritative disaster prevention materials, providing bilingual intelligent Q&A services.

## 主要功能 / Main Features

### 1. 案例库 / Case Library
- 展示历史地震案例（汶川、唐山、日本311等）
- 应急处置经验和教训
- 完整的中英双语内容

### 2. 治理建议 / Governance Recommendations
- 学校层面防灾治理建议
- 政府层面政策建议
- 社区层面实施指南

### 3. 地震前兆识别 / Earthquake Precursor Recognition
- 动物异常行为
- 地下水异常
- 地光现象
- 地面裂缝
- 气象异常现象
- **图片识别功能**：上传图片分析是否疑似地震前兆

### 4. 专家智能问答 / Expert Intelligent Q&A
- 基于知识库的智能搜索
- 支持中英文提问
- 加权评分算法匹配最佳答案
- 无匹配时提供通用防灾建议

## 技术特点 / Technical Features

✅ **纯前端实现** - 无需服务器，可直接在浏览器中运行  
✅ **响应式设计** - 适配桌面和移动设备  
✅ **中英双语切换** - 一键切换语言，所有内容实时翻译  
✅ **图片识别** - 支持JPG/PNG格式，最大10MB，带加载动画  
✅ **智能搜索** - 多关键词匹配，加权评分算法  
✅ **用户友好** - 直观的界面设计，流畅的交互体验  

## 使用方法 / Usage

### 本地运行 / Local Running

1. 直接在浏览器中打开 `index.html` 文件
   Open `index.html` file directly in your browser

2. 或使用本地服务器：
   Or use a local server:
   ```bash
   # Python 3
   python -m http.server 8080
   
   # Node.js (需要安装 http-server)
   npx http-server -p 8080
   ```

3. 访问 `http://localhost:8080`
   Visit `http://localhost:8080`

### 在线部署 / Online Deployment

#### GitHub Pages
1. 将项目推送到GitHub仓库
2. 在Settings中启用GitHub Pages
3. 选择分支和文件夹

#### Netlify
1. 拖拽项目文件夹到Netlify
2. 自动部署完成

#### Vercel
1. 导入GitHub仓库
2. 一键部署

## 文件结构 / File Structure

```
disaster-bot/
├── index.html          # 主应用文件 / Main application file
└── README.md           # 说明文档 / Documentation
```

## 知识库内容 / Knowledge Base Content

### 案例部分 / Cases Section
- 汶川大地震 (Wenchuan Earthquake)
- 唐山大地震 (Tangshan Earthquake)
- 日本311地震与海啸 (Japan 311 Earthquake and Tsunami)
- 地震应急处置要点 (Earthquake Emergency Response Guidelines)

### 治理建议 / Governance Recommendations
- 学校层面 (School Level)
- 政府层面 (Government Level)
- 社区层面 (Community Level)

### 地震前兆 / Earthquake Precursors
- 动物异常行为 (Abnormal Animal Behavior)
- 地下水异常 (Groundwater Anomalies)
- 地光现象 (Earth Light Phenomenon)
- 地面裂缝 (Ground Cracks)
- 气象异常 (Meteorological Anomalies)

## 图片识别功能说明 / Image Recognition Feature

### 支持的格式 / Supported Formats
- JPG/JPEG
- PNG

### 文件大小限制 / File Size Limit
- 最大 10MB / Max 10MB

### 识别规则 / Recognition Rules
基于earthquake文档中的地震前兆识别规则：
- 动物异常聚集或行为异常
- 水体异常（浑浊、冒泡、变色）
- 地面裂缝或地表变形
- 天空异常现象（地光、异色云层）

Based on earthquake precursor recognition rules from the earthquake document:
- Abnormal animal aggregation or behavior
- Water body anomalies (turbidity, bubbling, discoloration)
- Ground cracks or surface deformation
- Sky anomalies (earth light, unusual cloud colors)

### 警告等级 / Warning Levels
- 🔴 高度警惕 / High Alert
- 🟡 中等警惕 / Medium Alert
- 🟢 低度警惕 / Low Alert

## 安全提醒 / Safety Notice

⚠️ **重要提示 / Important Notice:**

图片识别结果仅供参考，不能证明地震一定会发生，应以官方地震监测和预警信息为准。遇到实际晃动或危险时，请立即采取避险行动。

The image recognition result is for reference only and cannot prove that an earthquake will definitely occur. Please follow official earthquake monitoring and warning information. If you feel actual shaking or danger, take protective actions immediately.

## 扩展开发 / Extension Development

### 添加新的问答内容 / Add New Q&A Content

在 `index.html` 的 `knowledgeBase` 数组中添加新条目：

Add new entries to the `knowledgeBase` array in `index.html`:

```javascript
{
    keywords: ['关键词1', 'keyword1', '关键词2'],
    category: 'cases', // 或 governance, precursors
    zh: {
        title: '中文标题',
        content: '中文内容'
    },
    en: {
        title: 'English Title',
        content: 'English Content'
    }
}
```

### 集成真实AI图片识别 / Integrate Real AI Image Recognition

替换 `simulateAnalysis()` 函数，调用实际的AI服务API：

Replace the `simulateAnalysis()` function to call actual AI service APIs:

```javascript
async function analyzeImage(file) {
    const formData = new FormData();
    formData.append('image', file);
    
    const response = await fetch('YOUR_AI_API_ENDPOINT', {
        method: 'POST',
        body: formData
    });
    
    const result = await response.json();
    displayAnalysisResult(result);
}
```

## 浏览器兼容性 / Browser Compatibility

- ✅ Chrome (推荐 / Recommended)
- ✅ Firefox
- ✅ Safari
- ✅ Edge
- ⚠️ IE不支持 / IE not supported

## 许可证 / License

本项目用于防灾减灾教育和科普目的。  
This project is for disaster prevention education and popular science purposes.

## 联系方式 / Contact

如有问题或建议，欢迎反馈。  
For questions or suggestions, feedback is welcome.

---

**记住：防灾意识，人人有责！**  
**Remember: Disaster prevention awareness is everyone's responsibility!**
