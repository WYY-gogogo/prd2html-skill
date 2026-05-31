# Reference 文件索引

> 按需加载原则：Phase 确定后只加载需要的文件，不全部塞进上下文。

---

## Token 文件（Phase 2.1 加载）

### 大类预设（10 套）

| 文件 | 大类名 | 触发关键词 |
|------|--------|-----------|
| [category-tech-hardcore.md](category-tech-hardcore.md) | 科技硬核风 | AI, SaaS, 云, 数据中台, LLM, Agent |
| [category-tech-clean.md](category-tech-clean.md) | 科技清爽风 | 消费级App, SDK, 效率工具 |
| [category-software-product.md](category-software-product.md) | 软件产品风 | ERP, CRM, 管理后台, 协同 |
| [category-hardware-product.md](category-hardware-product.md) | 硬件产品风 | 智能终端, IoT, 机器人 |
| [category-home-living.md](category-home-living.md) | 家居生活风 | 家装, 家居, 生活服务 |
| [category-eco-nature.md](category-eco-nature.md) | 生态自然风 | 环保, 农业, 可持续 |
| [category-finance-rigorous.md](category-finance-rigorous.md) | 金融严谨风 | 金融, 风控, 合规, 支付 |
| [category-medical-health.md](category-medical-health.md) | 医疗健康风 | 医疗, 健康, 运动 |
| [category-education-learn.md](category-education-learn.md) | 教育学习风 | 教育, 知识管理, 培训 |
| [category-creative-design.md](category-creative-design.md) | 创意设计风 | 设计工具, 内容创作 |

### 流行风格（9 套）

| 文件 | 风格名 | 覆盖领域 |
|------|--------|---------|
| [style-apple-minimal.md](style-apple-minimal.md) | Apple极简风 | 色彩+字体 |
| [style-notion-clean.md](style-notion-clean.md) | Notion清新白 | 色彩+圆角 |
| [style-linear-tech.md](style-linear-tech.md) | Linear科技感 | 色彩+动效 |
| [style-stripe-payment.md](style-stripe-payment.md) | Stripe支付感 | 色彩+组件 |
| [style-vercel-dev.md](style-vercel-dev.md) | Vercel开发者风 | 色彩+等宽 |
| [style-vercel-geist.md](style-vercel-geist.md) | Vercel Geist白 | 色彩+字体 |
| [style-figma-collab.md](style-figma-collab.md) | Figma协作风 | 色彩+氛围 |
| [style-airbnb-warm.md](style-airbnb-warm.md) | Airbnb旅行暖 | 色彩+圆角 |
| [style-wechat-mobile.md](style-wechat-mobile.md) | 微信移动感 | 色彩+扁平 |

### 大类→风格映射

| 大类 | 推荐叠加风格 |
|------|------------|
| 科技硬核风 | Linear科技感 |
| 科技清爽风 | Notion清新白 / Vercel Geist白 |
| 软件产品风 | Stripe支付感 |
| 硬件产品风 | Apple极简风 |
| 家居生活风 | Airbnb旅行暖 |
| 生态自然风 | Apple极简风 |
| 金融严谨风 | Stripe支付感 |
| 医疗健康风 | Apple极简风 |
| 教育学习风 | Notion清新白 |
| 创意设计风 | Figma协作风 |

### 加载规则

1. 大类预设 → 加载对应 `category-*.md`
2. 风格叠加 → 额外加载 `style-*.md`（覆盖/补充 token）
3. 用户自定义 → 覆盖预设

---

## 工作流指南文件（按 Phase 加载）

| 文件 | 内容 | 加载时机 |
|------|------|---------|
| [layout-skeletons.md](layout-skeletons.md) | 12种版式骨架+匹配规则+交互骨架 | Phase 2.2 |
| [svg-animation.md](svg-animation.md) | SVG动画设计指南 | Phase 2.4 |
| [image-extraction.md](image-extraction.md) | 图片提取算法（文字锚点+流式+排除规则） | Phase 0 → 2.6 |
| [js-robustness.md](js-robustness.md) | JS健壮性约束+交互模板索引 | Phase 2.7 |
| [qa-checklist.md](qa-checklist.md) | 23项QA审查清单 | Phase 2 输出后 |
| [design-constants.md](design-constants.md) | 间距/字号/对比度/断点 | Phase 2.1 |

## 交互模板（Phase 2.5 按概念类型加载）

| 文件 | 概念类型 | 交互模式 |
|------|---------|---------|
| [flow-steps.md](interactive-templates/flow-steps.md) | 流程型 | 逐步推进+步骤指示器 |
| [comparison.md](interactive-templates/comparison.md) | 对比型 | 双列并排+差异高亮 |
| [card-filter.md](interactive-templates/card-filter.md) | 分类型 | 卡片网格+动态筛选 |
| [timeline.md](interactive-templates/timeline.md) | 时间驱动型 | 可点击时间线+详情解锁 |
| [state-switch.md](interactive-templates/state-switch.md) | 状态切换型 | 状态枚举+实时预览 |
| [data-flow.md](interactive-templates/data-flow.md) | 数据处理型 | 输入→路由→分发可视化 |
| [layer-arch.md](interactive-templates/layer-arch.md) | 架构/层级型 | 分层高亮+层间标注 |
