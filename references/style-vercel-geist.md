# Vercel Geist 白

> 参考：Vercel + Geist Design — 纯黑白、几何锐利、开发者美学、极简克制

---

## Token System

```css
:root {
  /* === Background & Surface (pure neutral) === */
  --color-bg: #FFFFFF;
  --color-surface: #FAFAFA;
  --color-surface-elevated: #FFFFFF;
  --color-overlay: rgba(0,0,0,0.4);
  --color-hover: rgba(0,0,0,0.04);

  /* === Text (pure black) === */
  --color-text-primary: #111111;
  --color-text-secondary: #666666;
  --color-text-tertiary: #999999;
  --color-text-inverse: #FFFFFF;

  /* === Brand (black-first — Vercel's radical minimalism) === */
  --color-primary: #000000;               /* Black as primary color! */
  --color-primary-hover: #222222;
  --color-accent: #0070F3;                /* Blue only for links/interactive */
  --color-accent-soft: rgba(0,112,243,0.08);
  --color-accent-hover: #005CC8;

  /* === Semantic (minimal) === */
  --color-success: #0070F3;               /* Blue for success in this system */
  --color-success-bg: rgba(0,112,243,0.06);
  --color-warning: #F5A623;              /* Amber */
  --color-danger: #EE0000;                /* Pure red */

  /* === Border (light gray) === */
  --color-border: #EAEAEA;
  --color-border-light: #F2F2F2;
  --color-divider: #F0F0F0;

  /* === Typography (Geist = Inter variant) === */
  --font-heading: 'Inter', 'Geist Sans', -apple-system, sans-serif;
  --font-body: 'Inter', 'Geist Sans', -apple-system, sans-serif;
  --font-mono: 'JetBrains Mono', 'Geist Mono', monospace;
  --fw-heading: 700;                     /* Bold headings */
  --fw-subheading: 600;
  --fw-body: 400;
  --ls-heading: -0.03em;                 /* Very tight tracking on headings */
  --ls-mono: 0;

  /* === Radius (sharp — "geometric" feel) === */
  --radius: 4px;
  --radius-lg: 6px;
  --radius-xl: 8px;
  --radius-full: 980px;

  /* === Shadow (very subtle) === */
  --shadow-sm: 0 1px 2px rgba(0,0,0,0.05);
  --shadow-md: 0 2px 8px rgba(0,0,0,0.06);
  --shadow-lg: 0 4px 16px rgba(0,0,0,0.08);

  /* === Gradient (almost none — purity) === */
  --gradient-hero: linear-gradient(
    180deg,
    #FFFFFF 0%,
    #FAFAFA 100%
  );                                     /* Barely perceptible */

  /* === Transition (instant) === */
  --ease-out: cubic-bezier(0.25, 0.1, 0.25, 1);
  --duration-fast: 80ms;                 /* Extremely fast — feels like native app */
  --duration-normal: 150ms;
  --duration-slow: 250ms;
}
```

---

## Component Recipes

### Button

```css
/* Primary — Pure black rectangle */
.btn-geist-primary {
  background: var(--color-primary);
  color: #FFF;
  border: none;
  border-radius: var(--radius);          /* 4px — sharp! */
  padding: 9px 18px;
  font-size: 13.5px;
  font-weight: 500;
  letter-spacing: -0.01em;
  transition:
    background var(--duration-fast) ease,
    box-shadow var(--duration-normal) ease;
}
.btn-geist-primary:hover {
  background: var(--color-primary-hover);
  box-shadow: var(--shadow-md);
}

/* Ghost — Text with underline on hover (link-style) */
.btn-geist-ghost {
  background: transparent;
  color: var(--color-accent);
  border: none;
  padding: 4px 0;
  font-size: 14px;
  text-decoration: none;
  position: relative;
}
.btn-geist-ghost::after {
  content:'';
  position:absolute;
  bottom:0;left:0;width:100%;height:1px;
  background:currentColor;
  transform:scaleX(0);transform-origin:left;
  transition:transform var(--duration-normal) ease;
}
.btn-geist-ghost:hover::after { transform:scaleX(1); }
```

### Card

```css
.card-geist {
  background: var(--color-surface);
  border-radius: var(--radius-lg);
  padding: 20px;
  transition:
    box-shadow var(--duration-normal) ease,
    background var(--duration-fast) ease;
}
.card-geist:hover {
  box-shadow: var(--shadow-md);
}

/* Code block inside card */
.code-block-geist {
  background: #F5F5F5;
  border-radius: var(--radius);
  padding: 12px 16px;
  font-family: var(--font-mono);
  font-size: 12.5px;
  line-height: 1.7;
  color: #333;
  overflow-x: auto;
}
```

### Badge / Tag

```css
.badge-geist {
  display:inline-flex;
  align-items:center;
  padding:2px 8px;
  border-radius:var(--radius-full);
  font-size:11px;
  font-weight:600;
  line-height:1.8;
}
.badge-geist--accent { background:var(--color-accent-soft); color:var(--color-accent); }
.badge-geist--neutral{ background:#F0F0F0;color:var(--color-text-secondary); }

/* Status dot pattern */
.status-dot-geist {
  width:8px;height:8px;border-radius:50%;display:inline-block;
}
.status-dot-geist--live   { background:#22C55E; }
.status-dot-geist--building{ background:var(--color-warning); animation:pulse 1.5s infinite; }
@keyframes pulse { 50% { opacity:0.5; } }
```

---

## Visual Identity Guide

| 维度 | 规范 |
|------|------|
| **色彩哲学** | **黑白至上**——primary 是 `#000`，蓝色仅用于链接和交互暗示；极致克制传递"专业与自信" |
| **排版节奏** | 标题超粗超紧（700 weight + `-0.03em` 字距）；等宽体用于代码片段；信息密度高但有序 |
| **间距哲学** | 中等紧凑——section 间 64~80px；代码块内 12~16px；"不浪费空间但不拥挤" |
| **圆角策略** | **极小圆角**（4~6px）是核心识别特征——几乎接近直角，传递"精确/工程化"感 |
| **阴影策略** | 极淡极薄；hover 时才出现轻微 shadow；卡片靠 bg 色差而非 shadow 定义边界 |
| **渐变策略** | **几乎不用渐变**——这是与所有其他风格最大的差异。纯色即高级 |
| **动效原则** | "瞬时响应"——80~150ms 完成所有过渡；无弹性无弹跳；感觉比原生还快 |
| **签名元素** | ① 纯黑按钮 ② 超紧字距标题 ③ 4px 小圆角 ④ 等宽代码块 ⑤ 蓝色仅限链接 |

---

## Signature Component

```html
<!-- Vercel Geist-style Deployment Card -->
<div style="max-width:520px;">
  <!-- Project header -->
  <div style="display:flex;align-items:center;gap:12px;margin-bottom:16px;">
    <div style="
      width:36px;height:36px;border-radius:var(--radius-lg);
      background:linear-gradient(135deg,#000,#333);
      display:flex;align-items:center;justify-content:center;
      color:#FFF;font-weight:700;font-size:14px;">V</div>
    <div>
      <h3 style="
        margin:0;font-family:var(--font-heading);font-weight:700;font-size:15px;
        letter-spacing:var(--ls-heading);color:var(--color-text-primary);
      ">my-app</h3>
      <p style="margin:2px 0 0;font-size:12.5px;color:var(--color-text-tertiary);">
        vercel/my-app · main <span style="font-family:var(--font-mono);color:var(--color-text-secondary);">
        → a1b2c3d</span></p>
    </div>
  </div>

  <!-- Status bar -->
  <div style="
    display:flex;align-items:center;justify-content:space-between;
    padding:10px 14px;background:var(--color-surface);
    border-radius:var(--radius-lg);border:1px solid var(--color-border-light);
  ">
    <div style="display:flex;align-items:center;gap:8px;">
      <span class="status-dot-geist status-dot-geist--building"></span>
      <span style="font-size:13px;color:var(--color-text-primary);">Building…</span>
    </div>
    <span style="font-family:var(--font-mono);font-size:11.5px;color:var(--color-text-tertiary);">
      12s ago</span>
  </div>
</div>
```
