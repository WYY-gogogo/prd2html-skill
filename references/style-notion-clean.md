# Notion 清新白

> 参考：Notion — 暖白基底、轻量级交互、知识工具美学、极简边框

---

## Token System

```css
:root {
  /* === Background & Surface (warm white) === */
  --color-bg: #FFFFFF;
  --color-surface: #FBFBFB;
  --color-surface-elevated: #FFFFFF;
  --color-overlay: rgba(0,0,0,0.3);
  --color-hover: rgba(55,53,47,0.04);

  /* === Text (warm black — Notion's signature) === */
  --color-text-primary: #37352F;
  --color-text-secondary: #9B9A97;
  --color-text-tertiary: #C4C3C1;           /* Very light gray, almost invisible borders */
  --color-text-inverse: #FFFFFF;
  --color-text-on-color: #FFFFFF;

  /* === Brand (Notion blue + warm red accent) === */
  --color-primary: #2EAADC;
  --color-primary-hover: #2398BF;
  --color-primary-soft: rgba(46,170,220,0.10);
  --color-accent: #E16259;                   /* Warm red for highlights/mentions */
  --color-accent-soft: rgba(225,98,89,0.08);

  /* === Semantic === */
  --color-success: #0F7B6C;
  --color-success-bg: rgba(15,123,108,0.08);
  --color-warning: #D9730D;
  --color-warning-bg: rgba(217,115,13,0.08);
  --color-danger: #D44C47;
  --color-danger-bg: rgba(212,76,71,0.08);

  /* === Border (very subtle, almost invisible) === */
  --color-border: #E8E7E4;
  --color-border-light: #F1F0EF;
  --color-divider: #EBEAE8;

  /* === Typography === */
  --font-heading: 'Inter', -apple-system, sans-serif;
  --font-body: 'Inter', -apple-system, sans-serif;
  --fw-heading: 600;
  --fw-subheading: 500;
  --fw-body: 400;
  --ls-heading: -0.01em;                    /* Barely noticeable tightening */

  /* === Radius (small and soft) === */
  --radius: 6px;
  --radius-lg: 8px;
  --radius-xl: 12px;
  --radius-full: 980px;

  /* === Shadow (border-style — almost no visible shadow) === */
  --shadow-sm:
    0 0 0 1px rgba(15,15,15,0.04);         /* Notion signature: "shadow = border" */
  --shadow-md:
    0 0 0 1px rgba(15,15,15,0.05),
    0 2px 4px rgba(15,15,15,0.06);
  --shadow-lg:
    0 0 0 1px rgba(15,15,15,0.05),
    0 4px 12px rgba(15,15,15,0.08);
  --shadow-dropdown:
    0 4px 16px rgba(15,15,15,0.10),
    0 0 0 1px rgba(15,15,15,0.06);

  /* === Gradient (minimal use) === */
  --gradient-hero: linear-gradient(180deg, #FEFEFE 0%, #F7F6F3 100%);
  --gradient-page-header: linear-gradient(
    to right,
    transparent 0%,
    var(--color-border-light) 100%
  );

  /* === Transition (gentle) === */
  --ease-out: cubic-bezier(0.25, 0.1, 0.25, 1);
  --duration-fast: 100ms;                   /* Notion is famously fast/snappy */
  --duration-normal: 150ms;
  --duration-slow: 250ms;
}
```

---

## Component Recipes

### Button

```css
/* Primary — Blue solid, subtle */
.btn-notion-primary {
  background: var(--color-primary);
  color: var(--color-text-on-color);
  border: none;
  border-radius: var(--radius);
  padding: 8px 14px;
  font-size: 14px;
  font-weight: 500;
  transition:
    background var(--duration-fast) ease,
    box-shadow var(--duration-fast) ease;
}
.btn-notion-primary:hover {
  background: var(--color-primary-hover);
}

/* Default — Light gray with hover fill */
.btn-notion-default {
  background: transparent;
  color: var(--color-text-primary);
  border: none;
  border-radius: var(--radius);
  padding: 8px 12px;
  font-size: 14px;
  transition: background var(--duration-fast) ease;
}
.btn-notion-default:hover {
  background: var(--color-hover);
}
```

### Card / Block (Notion calls them "blocks")

```css
.card-notion {
  background: var(--color-surface);
  border-radius: var(--radius-lg);
  padding: 18px 20px;
  /* No shadow by default — uses bg difference from page bg */
  transition:
    background var(--duration-fast) ease;
}
.card-notion:hover { background: var(--color-surface-elevated); }

/* Callout block — Notion signature pattern */
.callout-notion {
  display:flex;
  gap:12px;
  align-items:flex-start;
  background:var(--color-primary-soft);
  border-radius:var(--radius);
  padding:14px 16px;
  font-size:14px;
  line-height:1.5;
  color:var(--color-text-primary);
}
```

### Badge / Tag

```css
.badge-notion {
  display:inline-flex;
  align-items:center;
  gap:5px;
  padding:2px 8px;
  border-radius:var(--radius-full);
  font-size:12px;
  line-height:1.6;
}
.badge-notion--primary   { background:var(--color-primary-soft); color:#1A8CBF; }
.badge-notion--accent    { background:var(--color-accent-soft); color:#B84A42; }
.badge-notion--success   { background:var(--color-success-bg); color:#0A6B5E; }
.badge-notion--gray      { background:rgba(155,154,151,0.12); color:var(--color-text-secondary); }
```

---

## Visual Identity Guide

| 维度 | 规范 |
|------|------|
| **色彩哲学** | 纯白底 + 暖黑文字 `#37352F`（不是纯黑，带暖调）；primary 蓝克制使用；红色仅用于 @mention |
| **排版节奏** | 字号统一偏小（14px base），标题不追求大——信息密度优先于视觉冲击 |
| **间距哲学** | 紧凑但透气——块间距 4~8px，section 间 48~64px；"列表式"布局是核心 |
| **圆角策略** | 统一小圆角（4~8px），所有元素保持一致的小半径 |
| **阴影策略** | **"Shadow as border"**——几乎不用传统 shadow，而是用 `box-shadow` 的 inset 效果做 1px 边框线。这是 Notion 最标志性的技术特征 |
| **渐变策略** | 极少使用。仅在页面 header 区域用极淡的渐变过渡 |
| **动效原则** | "瞬时响应"——hover 在 100ms 内完成，无弹性/弹跳；感觉像原生应用而非网页 |
| **签名元素** | ① 1px border-as-shadow ② Callout 块（emoji+浅色底）③ 暖黑正文色 `#37352F` ④ @mention 红色高亮 |

---

## Signature Component

```html
<!-- Notion-style Page Content Block -->
<div style="max-width:720px;margin:0 auto;padding:40px 24px;">
  <!-- Page icon + title -->
  <div style="display:flex;align-items:center;gap:10px;margin-bottom:24px;">
    <span style="font-size:28px;">📋</span>
    <h1 style="
      font-family:var(--font-heading);font-weight:700;font-size:28px;
      letter-spacing:var(--ls-heading);color:var(--color-text-primary);margin:0;
    ">Project Roadmap</h1>
  </div>

  <!-- Callout -->
  <div class="callout-notion">
    <span style="font-size:18px;">💡</span>
    <span>This page tracks Q3 deliverables across all teams.</span>
  </div>

  <!-- Simple content blocks -->
  <div style="margin-top:20px;display:flex;flex-direction:column;gap:4px;">
    <div class="card-notion">
      <span style="color:var(--color-accent);margin-right:8px;">@</span>
      <span style="color:var(--color-text-primary);">Design review scheduled for Friday</span>
    </div>
    <div class="card-notion">
      <span style="margin-right:8px;">☐</span>
      <span style="color:var(--color-text-secondary);">Finalize component library tokens</span>
    </div>
  </div>
</div>
```
