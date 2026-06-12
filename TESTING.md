# 防灾害专家问答机器人 - 测试指南
# Disaster Prevention Expert Q&A Bot - Testing Guide

## 测试清单 / Testing Checklist

### 1. 基础功能测试 / Basic Functionality Tests

#### 1.1 页面加载 / Page Loading
- [ ] 页面能正常打开
- [ ] 所有样式正确显示
- [ ] 无JavaScript错误
- [ ] 响应式布局正常

#### 1.2 语言切换 / Language Toggle
- [ ] 点击"English"/"中文"按钮能切换语言
- [ ] 所有文本内容正确翻译
- [ ] 按钮文字正确更新
- [ ] 占位符文本正确更新

**测试步骤：**
1. 打开页面，默认为中文
2. 点击右上角"English"按钮
3. 验证所有文本变为英文
4. 再次点击"中文"按钮
5. 验证所有文本变回中文

---

### 2. 栏目功能测试 / Tab Functionality Tests

#### 2.1 案例栏目 / Cases Tab
- [ ] 点击"案例"标签能切换到案例页面
- [ ] 显示4个地震案例卡片
- [ ] 每个案例包含中英双语内容
- [ ] 悬停效果正常

**测试用例：**
- 验证汶川地震案例内容完整
- 验证唐山地震案例内容完整
- 验证日本311案例内容完整
- 验证应急处置要点内容完整

#### 2.2 治理建议栏目 / Governance Recommendations Tab
- [ ] 点击"治理建议"标签能切换
- [ ] 显示3个层面的建议（学校、政府、社区）
- [ ] 列表格式正确
- [ ] 内容完整可读

#### 2.3 地震前兆栏目 / Earthquake Precursors Tab
- [ ] 点击"地震前兆"标签能切换
- [ ] 显示5种前兆现象说明
- [ ] 图片上传区域可见
- [ ] 安全提醒显示正确

#### 2.4 专家问答栏目 / Expert Q&A Tab
- [ ] 点击"专家问答"标签能切换
- [ ] 输入框可正常输入
- [ ] 提交按钮可点击
- [ ] 答案区域能正确显示

---

### 3. 图片识别功能测试 / Image Recognition Tests

#### 3.1 文件上传 / File Upload
- [ ] 点击上传区域能选择文件
- [ ] 拖拽文件到上传区域能识别
- [ ] 支持JPG格式
- [ ] 支持PNG格式

**测试步骤：**
1. 准备一张测试图片（JPG格式，小于10MB）
2. 点击上传区域选择图片
3. 验证图片预览显示
4. 验证加载动画出现
5. 等待2秒后显示分析结果

#### 3.2 文件验证 / File Validation
- [ ] 上传非图片文件时显示错误提示
- [ ] 上传超过10MB的文件时显示错误提示
- [ ] 错误提示支持中英双语

**测试用例：**
```
测试1: 上传.txt文件
预期: 弹出提示"请上传JPG或PNG格式的图片"

测试2: 上传大于10MB的图片
预期: 弹出提示"图片大小不能超过10MB"
```

#### 3.3 分析结果显示 / Analysis Result Display
- [ ] 显示警告等级（高/中/低）
- [ ] 显示是否疑似地震前兆
- [ ] 显示判断依据
- [ ] 显示建议行动
- [ ] 颜色编码正确（红色=危险，绿色=安全）

**测试场景：**
- 高度警惕场景（红色背景）
- 中等警惕场景（黄色背景）
- 低度警惕场景（绿色背景）

#### 3.4 安全提醒 / Safety Notice
- [ ] 每张图片分析后都显示安全提醒
- [ ] 提醒内容为中英双语
- [ ] 提醒位置固定在底部

---

### 4. 问答功能测试 / Q&A Function Tests

#### 4.1 关键词匹配测试 / Keyword Matching Tests

**中文测试：**
```
问题1: "汶川地震的情况如何？"
预期: 返回汶川大地震案例内容

问题2: "学校应该如何防灾？"
预期: 返回学校层面防灾治理建议

问题3: "地震前动物会有什么异常？"
预期: 返回动物异常行为说明

问题4: "地下水变化能预测地震吗？"
预期: 返回地下水异常说明

问题5: "什么是地光？"
预期: 返回地光现象说明
```

**英文测试：**
```
Question 1: "What happened in Wenchuan earthquake?"
Expected: Return Wenchuan earthquake case content

Question 2: "How should schools prevent disasters?"
Expected: Return school-level governance recommendations

Question 3: "What abnormal animal behavior before earthquakes?"
Expected: Return abnormal animal behavior description

Question 4: "Can groundwater changes predict earthquakes?"
Expected: Return groundwater anomalies description

Question 5: "What is earth light?"
Expected: Return earth light phenomenon description
```

#### 4.2 无匹配问题测试 / No Match Question Tests
```
问题: "火星上有地震吗？"
预期: 返回通用防灾建议

问题: "How to cook rice?"
预期: 返回通用防灾建议（英文版）
```

#### 4.3 加载状态测试 / Loading State Tests
- [ ] 点击提交后显示加载动画
- [ ] 显示"正在思考答案..."文字
- [ ] 1.5秒后显示答案
- [ ] 加载动画消失

#### 4.4 快捷键测试 / Keyboard Shortcut Tests
- [ ] Ctrl+Enter能提交问题
- [ ] 在输入框外按Enter无反应

---

### 5. 响应式设计测试 / Responsive Design Tests

#### 5.1 桌面端 / Desktop (1920x1080)
- [ ] 布局正常
- [ ] 所有元素可见
- [ ] 无横向滚动条

#### 5.2 平板端 / Tablet (768x1024)
- [ ] 标签栏自动换行
- [ ] 双语内容垂直排列
- [ ] 触摸操作流畅

#### 5.3 移动端 / Mobile (375x667)
- [ ] 单列布局
- [ ] 字体大小合适
- [ ] 按钮易于点击
- [ ] 图片自适应宽度

**测试设备：**
- iPhone SE (375x667)
- iPhone 12 (390x844)
- iPad (768x1024)
- Desktop (1920x1080)

---

### 6. 浏览器兼容性测试 / Browser Compatibility Tests

#### Chrome
- [ ] 所有功能正常
- [ ] 样式渲染正确
- [ ] 性能良好

#### Firefox
- [ ] 所有功能正常
- [ ] 样式渲染正确

#### Safari
- [ ] 所有功能正常
- [ ] 样式渲染正确
- [ ] 触摸事件正常

#### Edge
- [ ] 所有功能正常
- [ ] 样式渲染正确

---

### 7. 性能测试 / Performance Tests

#### 7.1 页面加载时间 / Page Load Time
- [ ] 首次加载 < 2秒
- [ ] 资源文件大小合理
- [ ] 无内存泄漏

#### 7.2 交互响应时间 / Interaction Response Time
- [ ] 标签切换 < 100ms
- [ ] 语言切换 < 100ms
- [ ] 问答响应 ~1.5秒
- [ ] 图片分析 ~2秒

#### 7.3 内存使用 / Memory Usage
- [ ] 长时间运行无内存增长
- [ ] 多次上传图片后内存稳定
- [ ] 切换语言10次后无卡顿

---

### 8. 边界情况测试 / Edge Case Tests

#### 8.1 空输入 / Empty Input
```
测试: 不输入问题直接点击提交
预期: 弹出提示"请输入问题"
```

#### 8.2 超长输入 / Very Long Input
```
测试: 输入超过1000字的问题
预期: 能正常处理，无崩溃
```

#### 8.3 特殊字符 / Special Characters
```
测试: 输入包含emoji、HTML标签等
预期: 能正确处理，不破坏页面
```

#### 8.4 快速连续操作 / Rapid Operations
```
测试: 快速点击标签切换10次
预期: 最终状态正确，无卡死
```

---

### 9. 无障碍测试 / Accessibility Tests

- [ ] 所有按钮有清晰的标签
- [ ] 颜色对比度符合WCAG标准
- [ ] 键盘导航可用
- [ ] 屏幕阅读器能正确朗读

---

### 10. 部署测试 / Deployment Tests

#### 10.1 本地文件打开 / Local File Opening
- [ ] 直接双击index.html能打开
- [ ] 所有功能正常
- [ ] 图片上传功能可用

#### 10.2 HTTP服务器 / HTTP Server
```bash
python -m http.server 8080
```
- [ ] 通过localhost访问正常
- [ ] 所有资源加载正确

#### 10.3 GitHub Pages
- [ ] 推送到GitHub
- [ ] 启用Pages功能
- [ ] 在线访问正常

#### 10.4 Netlify/Vercel
- [ ] 拖拽部署成功
- [ ] HTTPS访问正常
- [ ] CDN加速生效

---

## 自动化测试脚本 / Automated Test Script

```javascript
// 简单的自动化测试示例
function runTests() {
    console.log('开始运行测试...');
    
    // 测试1: 语言切换
    toggleLanguage();
    console.assert(document.getElementById('lang-btn-text').textContent === '中文', 
                   '语言切换失败');
    
    // 测试2: 标签切换
    switchTab('cases');
    console.assert(document.getElementById('cases-tab').classList.contains('active'),
                   '标签切换失败');
    
    // 测试3: 问答功能
    document.getElementById('question-input').value = '汶川地震';
    askQuestion();
    
    console.log('测试完成！');
}

// 在浏览器控制台运行: runTests()
```

---

## 问题报告模板 / Issue Report Template

如果发现问题，请按以下格式报告：

```
【问题描述】
简要描述遇到的问题

【重现步骤】
1. ...
2. ...
3. ...

【预期结果】
应该发生什么

【实际结果】
实际发生了什么

【环境信息】
- 浏览器: Chrome/Firefox/Safari/Edge 版本XX
- 操作系统: Windows/Mac/Linux
- 设备: 桌面/平板/手机

【截图】
如有必要，附上截图
```

---

## 测试完成确认 / Test Completion Confirmation

完成所有测试后，请确认：

- [ ] 所有核心功能正常工作
- [ ] 无明显bug或错误
- [ ] 用户体验良好
- [ ] 文档完整准确
- [ ] 可以正式发布

**测试人员签名 / Tester Signature:** _______________  
**测试日期 / Test Date:** _______________  
**测试结果 / Test Result:** ✅ 通过 / ❌ 未通过

---

祝测试顺利！如有问题请及时反馈。  
Happy testing! Please report any issues promptly.
