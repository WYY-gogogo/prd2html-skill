<p align="center">
  <img src="https://img.shields.io/badge/version-1.1.0-blue" alt="version">
  <img src="https://img.shields.io/badge/license-MIT-green" alt="license">
  <img src="https://img.shields.io/badge/skill_type-Agent_Skill-orange" alt="skill type">
</p>

# prd2html

> PRD 文档 → 品牌级交互式 HTML 可视化页面

**一份 PRD，除了作者自己，几乎没人完整读过。**

产品经理花几十个小时写的 PRD——BD 只扫了一眼"功能清单"，开发只看了"技术栈"，老板只翻了"路线图"。信息完整不等于信息被消费。

prd2html 把一份被束之高阁的 PRD，变成**任何人 5 分钟就能理解的交互式可视化页面**——不是阉割内容，而是改变信息的消费方式。

<p align="center">
  <i>Skill = 完整工作流 + 设计系统 + 交互模板 + 质量门控</i>
</p>

---

## 🎯 产品定位

| 维度 | 说明 |
|------|------|
| **形态** | Agent Skill（不是 CLI 工具、不是 Prompt、不是独立应用） |
| **输入** | PDF / Markdown / Word 格式的 PRD 文档 |
| **输出** | 单文件交互式 HTML，浏览器直接打开，无需任何服务器 |
| **调用方式** | 任何能调用 Skill 工具的 AI Agent 均可执行（WorkBuddy / OpenClaw 等） |

```
用户说"把PRD转成HTML" → agent 调用 prd2html Skill
  → 读取PRD → 分析调性 → 匹配视觉风格
  → 生成含SVG动画和交互解构模块的完整HTML → 输出单文件
```

---

## ✨ 核心卖点

### 1. 调性自适应：10 大类预设 × 9 种流行风格

PRD 内容自动匹配视觉风格，无需手动选择：

| 大类预设（自动匹配） | 流行风格（可选叠加） |
|-------------------|-------------------|
| 科技硬核风、科技清爽风、软件产品风 | Apple 极简、Linear 科技感、Stripe 支付感 |
| 硬件产品风、金融严谨风、医疗健康风 | Notion 清新白、Figma 协作感、Airbnb 旅行暖 |
| 教育学习风、创意设计风、家居生活风 | Vercel Dev、Vercel Geist、微信移动感 |
| 生态自然风 | — |

每套风格包含完整的 Token 系统 + 组件样式 + 签名示例（190~250 行设计代码）。

### 2. 7 种交互模板：概念驱动，一型一模板

交互形式由 PRD 内容的概念类型决定，不是套同一套模板：

| 概念类型 | 交互模板 | 适用场景 |
|---------|---------|---------|
| 流程型 | 进度条 + 脉冲圆点 + 方向感知切换 | 用户操作流、审批流 |
| 对比型 | VS 徽章 + 玻璃光泽条 + 差异指示器 | 竞品分析、方案对比 |
| 分类型 | 滑动指示器 + 交错入场 + 玻璃拟态 | 功能分类、模块展示 |
| 时间线型 | 渐变光晕轴 + 双层脉冲节点 | 版本路线图、里程碑 |
| 状态切换型 | 发光环 + 面板滑入过渡 | 状态机、模式切换 |
| 数据处理型 | SVG 贝塞尔连接线 + 虚线流动 | 数据流、ETL管道 |
| 架构层级型 | 渐变卡片 + SVG 渐变虚线连接器 | 系统架构、技术栈 |

### 3. 品牌色自动检测

扫描 PRD 品牌名 → WebSearch 品牌 VI/官网 → 自动提取品牌 Primary/Secondary 色号 + 设计语言 → 覆盖风格预设色彩。支持 Champion、米哈游、美团、腾讯等 20+ 品牌。

### 4. 架构图 SVG 精准复现

架构图、流程图、系统关系图不截图——从 PRD 文字提取结构，生成精确 SVG（方框+连线+箭头+文字标签）。UI 截图/照片才用截图兜底。

### 5. 23 项 QA 自动审查

生成后自动执行 23 项质量检查：内容完整性、视觉一致性、信息可读性、交互质量、技术合规。

---

## 🚫 能力边界（5 个拒绝场景）

| 场景 | 原因 | 替代方案 |
|------|------|---------|
| 纯 API 文档 / 技术规格书 | 无产品视角 | Swagger / Mintlify |
| 超过 25 屏的超长 PRD | 长滚动疲劳 | 拆分子 PRD |
| 完全无产品视角的需求列表 | 无叙事结构 | 先结构化整理 |
| 对外官网 / 落地页 | 目标不同 | `frontend-design` |
| 需要 CMS 持续编辑 | 一次性快照 | Notion / GitBook |

---

## 🏗️ Skill 架构

```
prd2html-skill/
├── SKILL.md              (244行, 路由中枢 — 全量工作流)
├── references/           (35个文件, Agent按需Read)
│   ├── README.md              (全量路由索引)
│   ├── brand-palettes.md      (品牌色板检测算法)
│   ├── category-*.md          (10套大类预设)
│   ├── style-*.md             (9套流行风格, 含Token+组件+签名示例)
│   ├── layout-skeletons.md    (12种版式骨架+匹配规则)
│   ├── svg-animation.md       (SVG动画设计指南)
│   ├── image-extraction.md    (图片提取: SVG复现/边界检测/用户原图)
│   ├── js-robustness.md       (JS健壮性约束)
│   ├── qa-checklist.md        (23项QA审查清单)
│   ├── design-constants.md    (间距/字号/对比度/断点)
│   └── interactive-templates/ (7种概念类型×7种交互模板)
└── scripts/run.sh        (SkillHub 标准入口占位)
```

---

## 📊 验证状态

| PRD | 结果 | 亮点 |
|-----|:----:|------|
| 米哈游 AI 即时小游戏生成平台 | ✅ | 352KB HTML, 4 张嵌入图 |
| Champion 会员日活动 | ✅ | 品牌色自动识别 |
| 美团 AI 多维表格 — BD 商户管理 | ✅ | 721KB HTML, 10 张嵌入图 |

三份真实 PRD 实测通过，覆盖品牌色自动检测、SVG 复现、交互解构等核心能力。

---

## 🚀 安装与使用

### 作为 WorkBuddy Skill 安装

将本仓库克隆到 `~/.workbuddy/skills/` 目录：

```bash
git clone https://github.com/WYY-gogogo/prd2html-skill.git ~/.workbuddy/skills/prd2html
```

然后在 WorkBuddy 对话中说：

```
把这份 PRD 转成 HTML：@/path/to/PRD.pdf
```

### 作为 OpenClaw Skill 安装

```bash
openclaw install https://github.com/WYY-gogogo/prd2html-skill
```

### 触发方式（用户真实会说的话）

- "把这份 PRD 转成 HTML"
- "PRD 可视化"
- "生成 PRD 交互页面"
- "文档转网页"
- "prd to html"

---

## ©️ 许可

MIT License — 自由使用、修改、分发。
