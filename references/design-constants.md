# 设计常量

> 加载时机：Phase 2.1（生成 HTML 时）
> 原则：以下为跨风格共用的基础设施。**圆角、阴影、品牌色等风格相关的具体值由 category/style reference 文件定义。**

---

## 间距系统（4px 基数）

```
--space-xs:  4px    --space-sm:  8px
--space-md:  16px   --space-lg:  24px
--space-xl:  32px   --space-2xl: 48px
--space-3xl: 64px
```

- Section 间：`--space-2xl` ~ `--space-3xl`
- 卡片内 padding：`--space-md` ~ `--space-lg`
- 网格 gap：`--space-md` ~ `--space-lg`

---

## 字号阶

| 层级 | 用途 | CSS（clamp 流体） | 字重 |
|------|------|-------------------|------|
| Display | Hero 大标题 | `clamp(2.5rem, 5vw, 4rem)` | 700-800 |
| H1 | Section 标题 | `clamp(1.75rem, 3vw, 2.5rem)` | 600-700 |
| H2 | 子标题 | `clamp(1.25rem, 2vw, 1.75rem)` | 600 |
| H3 | 卡片标题 | `1rem` | 600 |
| Body | 正文 | `0.95rem` | 400 |
| Small | 辅助说明 | `0.8rem` | 400 |
| Caption | 图注 | `0.7rem` | 400 |

行高：标题 `1.2` | 正文 `1.7` | 表格/列表 `1.5`

---

## 对比度阈值

| 场景 | 最低 | 检查 |
|------|------|------|
| 正文 vs 背景 | ≥ 4.5:1 | `#333` vs `#fff` OK / `#999` vs `#fff` ❌ |
| 标签 vs 有色背景 | ≥ 3:1 | 品牌色 badge 需显式验证字色 |
| 大标题 vs 渐变 | ≥ 3:1 | 必要时加 `text-shadow` 增强 |

---

## 阴影与 SVG

- **HTML 元素**：各 reference 文件定义自己的阴影层。默认建议 `--shadow-sm` / `--shadow-md` / `--shadow-lg` CSS 变量
- **SVG 元素**：**绝对禁止 `box-shadow`**（渲染为矩形投影，破坏 SVG 形状）。统一用 `filter: drop-shadow()`

---

## 响应式断点

| 断点 | 宽度 | 布局 |
|------|------|------|
| Mobile | < 768px | 1列, 导航折叠 |
| Tablet | 768-1024px | 2列, SVG纵向 |
| Desktop | 1024-1440px | 3-4列, 前3屏100vh |
| Wide | > 1440px | max-width 1200px 居中 |
