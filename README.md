# PRD2HTML — WorkBuddy Skill / OpenClaw Skill

> 将 PRD 文档转化为品牌级交互式 HTML 可视化页面。

## 简介

**PRD2HTML** 是一个 AI 驱动技能，自动读取产品需求文档（PRD），分析其调性与内容结构，匹配最适合的视觉风格，生成包含动态 SVG 动画和交互解构模块的完整 HTML 页面。

- 🎨 **10 大类行业风格 × 9 套品牌设计系统**
- 🧩 **7 种交互模板**（流程图、时间线、对比、架构、数据流、状态切换、卡片筛选）
- 🔍 **自动品牌检测**：从 PRD 提取品牌信息，搜索真实品牌色/VI
- 🖼️ **图片提取**：SVG 精准复现 + 用户原图嵌入
- 📱 **响应式布局**，单文件 HTML，浏览器直接打开

## 安装

### OpenClaw 安装
```bash
openclaw install https://github.com/WYY-gogogo/prd2html-skill
```

### WorkBuddy 安装
```bash
git clone https://github.com/WYY-gogogo/prd2html-skill.git ~/.workbuddy/skills/prd2html
```
刷新 WorkBuddy 技能管理页面即可激活。

## 目录结构
```
prd2html-skill/
├── SKILL.md          # 【必须】技能配置 — AI指令与工作流
├── scripts/
│   └── run.sh        # 入口脚本
├── references/
│   ├── README.md     # 行业分类与风格索引
│   ├── brand-palettes.md
│   ├── design-constants.md
│   ├── image-extraction.md
│   ├── js-robustness.md
│   ├── layout-skeletons.md
│   ├── qa-checklist.md
│   ├── svg-animation.md
│   ├── category-*.md (×10)      # 行业风格
│   ├── style-*.md (×9)          # 设计系统模板
│   └── interactive-templates/   # 7种交互模块
│       ├── flow-steps.md
│       ├── timeline.md
│       ├── comparison.md
│       ├── layer-arch.md
│       ├── data-flow.md
│       ├── state-switch.md
│       └── card-filter.md
├── README.md
└── LICENSE
```

## 触发词
`PRD转HTML` · `PRD可视化` · `PRD交互页面` · `生成网页` · `prd to html`

## 许可
MIT License
