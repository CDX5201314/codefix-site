# CodeFix - 代码修改接单平台

> 一个由 AI 搭建的 Freelancer 接单网站 + 配套工具包

## 📋 文件结构

```
codefix-site/
├── index.html              # 主页（中英双语，自适应）
├── assets/
│   ├── css/
│   │   └── style.css       # 深色主题样式
│   └── js/
│       ├── i18n.js          # 中英文切换引擎
│       └── main.js          # 表单处理 + 动效
├── price-calculator.ps1     # 报价计算器（PowerShell）
└── README.md
```

## 🚀 快速部署

### 1. GitHub Pages（免费，推荐）
```bash
# 第一步：注册 github.com
# 第二步：点右上角 + → New repository
#        仓库名随便填，比如 codefix-site
#        选 Public，不要勾任何东西，点创建
#
# 第三步：把 codefix-site/ 里的文件上传
#        进仓库 → Add file → Upload files
#        把下面这些文件拖进去：
#          index.html
#          assets/css/style.css
#          assets/js/i18n.js
#          assets/js/main.js
#          README.md
#          price-calculator.ps1
#        点 Commit changes
#
# 第四步：Settings → Pages → Branch: main → / (root) → Save
# 第五步：等2分钟，访问 https://你的用户名.github.io/codefix-site
```

### 2. Netlify（免费，支持表单）
注册 netlify.com → 拖拽 codefix-site/ 文件夹 → 部署完成

### 3. Vercel（免费）
注册 vercel.com → 导入项目 → 选 codefix-site/ 目录

## 📞 客户怎么联系你

GitHub Pages 是纯静态网站，<strong>不能直接收表单</strong>。
你需要选下面<strong>任意一个</strong>方案：

### 方案A：Formspree（推荐，免费）
```yaml
1. 打开 formspree.io，用 GitHub 登录
2. 点 "New Form"，随便起个名
3. 复制给你的 Form ID（形如 xyzabcde）
4. 打开 assets/js/main.js
   找到这行：
     fetch('https://formspree.io/f/REPLACE_WITH_YOUR_FORM_ID', ...)
   把 REPLACE_WITH_YOUR_FORM_ID 换成你的 Form ID
5. 上线后客户填表单，消息自动发到你邮箱
```
✅ 优点：客户直接网页提交，体验最好
❌ 缺点：免费版每月50条，对新手够了

### 方案B：mailto 链接（零配置）
```yaml
1. 打开 index.html
2. 搜索 your_email@example.com
3. 换成你的真实邮箱
4. 客户点提交会弹出邮件客户端
```
✅ 优点：零配置，零成本
❌ 缺点：客户需要有自己的邮箱客户端

### 方案C：在页面放你的微信二维码
```yaml
1. 微信截图你的二维码
2. 放到 codefix-site/ 目录下，改名叫 qr.png
3. 打开 index.html，找到「微信」那段改成：
   <img src="qr.png" style="width:160px;border-radius:8px;">
4. 客户扫码直接加你微信
```

## 💰 获客渠道（免费，立竿见影）

| 渠道 | 怎么搞 | 效果 |
|------|--------|------|
| **闲鱼** | 搜"代码代写""改代码"看同行怎么写的，copy 文案+挂你的网站链接 | ⭐⭐⭐⭐⭐ |
| **小红书** | 发技术帖："今天帮客户修了个诡异的Bug" 引流到网站 | ⭐⭐⭐⭐ |
| **V2EX** | 在「酷工作」节点发帖，标题写「接代码修改单 ¥99起」 | ⭐⭐⭐⭐ |
| **知乎** | 回答编程问题，末尾写 "需要帮改代码可以找我" | ⭐⭐⭐ |
| **朋友圈** | 发一条"开始接单了，第一单打8折" | ⭐⭐⭐ |
| **高校论坛** | 发帖"计算机作业/课设代做"，这需求很大 | ⭐⭐⭐⭐⭐ |

## 💵 建议定价（先按这个来）

| 服务 | 价格 | 交付 | 适用场景 |
|------|------|------|----------|
| Bug 修复 | ¥99-399 | 4-24h | 闲鱼引流款 |
| 小功能开发 | ¥299-799 | 1-3天 | 主要收入 |
| 整包项目 | ¥999起 | 按需 | 大单 |
| 课设/作业 | ¥199-599 | 1-3天 | 学生市场 |
| Code Review | ¥199/次 | 24h | 顺手做 |

## 🛡️ 收款防坑（血的教训）

```yaml
1. 闲鱼/淘宝开链接 → 客户拍下付款 → 你开工 → 交付 → 客户确认
2. 大项目（>1000）先收30%-50%定金
3. 交付源码加水印/注释掉关键部分，尾款到账给完整版
4. 金额>2000 写个简单的电子合同（网上有模板）
5. 学生单先收全款，学生跑单率极高
```

## 🧰 报价计算器

```powershell
# 在 PowerShell 中运行
.\codefix-site\price-calculator.ps1
```

自动按复杂度算出报价和谈判底线。

---

**有问题随时喊我改，我 24 小时待命 💪**
