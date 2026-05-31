# Apple 极简风

> 参考：Apple Design Resources — 超大留白、SF 风格排版、克制动效

---

## Token System

```css
:root {
  /* === Background & Surface === */
  --color-bg: #FAFAFA;
  --color-surface: #FFFFFF;
  --color-surface-elevated: #FFFFFF;
  --color-overlay: rgba(0,0,0,0.04);

  /* === Text === */
  --color-text-primary: #1D1D1F;
  --color-text-secondary: #86868B;
  --color-text-tertiary: #AEAEB2;
  --color-text-inverse: #FFFFFF;

  /* === Brand === */
  --color-primary: #0071E3;
  --color-primary-hover: #0077ED;
  --color-accent: #5E5CE6;
  --color-accent-soft: rgba(94,92,230,0.12);

  /* === Semantic === */
  --color-success: #34C759;
  --color-success-bg: rgba(52,199,89,0.10);
  --color-warning: #FF9F0A;
  --color-warning-bg: rgba(255,159,10,0.10);
  --color-danger: #FF3B30;
  --color-danger-bg: rgba(255,59,48,0.10);
  --color-info: #5AC8FA;
  --color-info-bg: rgba(90,200,250,0.10);

  /* === Border === */
  --color-border: #D2D2D7;
  --color-border-light: #E5E5EA;
  --color-divider: #F2F2F2;

  /* === Typography === */
  --font-heading: 'Inter', -apple-system, 'SF Pro Display', sans-serif;
  --font-body: 'Inter', -apple-system, 'SF Pro Text', sans-serif;
  --fw-heading: 700;
  --fw-subheading: 600;
  --fw-body: 400;
  --ls-heading: -0.03em;           /* Apple signature: tight tracking on headings */
  --ls-body: 0.01em;

  /* === Radius === */
  --radius: 12px;
  --radius-lg: 18px;
  --radius-xl: 24px;
  --radius-full: 980px;            /* Pill shape */

  /* === Shadow (multi-layer, very subtle) === */
  --shadow-sm: 0 1px 2px rgba(0,0,0,0.04);
  --shadow-md: 0 2px 8px rgba(0,0,0,0.06);
  --shadow-lg: 0 4px 16px rgba(0,0,0,0.08);
  --shadow-xl: 0 8px 32px rgba(0,0,0,0.10);
  --shadow-card-hover: 0 8px 32px rgba(0,0,0,0.12);

  /* === Gradient (rarely used — Apple prefers solid) === */
  --gradient-hero: linear-gradient(180deg, #FBFBFD 0%, #F5F5F7 100%);
  --gradient-primary: linear-gradient(135deg, #0071E3 0%, #5E5CE6 100%);

  /* === Transition === */
  --ease-out: cubic-bezier(0.25, 0.1, 0.25, 1);
  --ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);   /* Apple bounce on key actions */
  --duration-fast: 150ms;
  --duration-normal: 250ms;
  --duration-slow: 400ms;
}
```

---

## Component Recipes

### Button

```css
/* Primary — Blue solid, full-height press feedback */
.btn-apple-primary {
  background: var(--color-primary);
  color: #FFF;
  border: none;
  border-radius: var(--radius-full);
  padding: 10px 22px;
  font-size: 14px;
  font-weight: 500;
  letter-spacing: -0.01em;
  transition:
    background var(--duration-fast) var(--ease-out),
    transform var(--duration-fast) var(--ease-out),
    box-shadow var(--duration-fast) var(--ease-out);
}
.btn-apple-primary:hover {
  background: var(--color-primary-hover);
  box-shadow: 0 2px 8px rgba(0,113,227,0.28);
}
.btn-apple-primary:active {
  transform: scale(0.97);
}

/* Secondary — Light gray pill */
.btn-apple-secondary {
  background: rgba(142,142,147,0.12);
  color: var(--color-text-primary);
  border: none;
  border-radius: var(--radius-full);
  padding: 10px 22px;
  font-weight: 500;
  transition: background var(--duration-fast) ease;
}
.btn-apple-secondary:hover {
  background: rgba(142,142,147,0.20);
}

/* Ghost — Text only, underline on hover */
.btn-apple-ghost {
  background: transparent;
  color: var(--color-primary);
  border: none;
  padding: 8px 4px;
  text-decoration: none;
  position: relative;
}
.btn-apple-ghost::after {
  content: '';
  position: absolute;
  bottom: 2px;
  left: 0;
  width: 100%;
  height: 1px;
  background: currentColor;
  transform: scaleX(0);
  transition: transform var(--duration-normal) var(--ease-out);
}
.btn-apple-ghost:hover::after { transform: scaleX(1); }
```

### Card

```css
.card-apple {
  background: var(--color-surface);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-md);
  padding: 28px;
  transition:
    box-shadow var(--duration-normal) var(--ease-out),
    transform var(--duration-normal) var(--ease-out);
}
.card-apple:hover {
  box-shadow: var(--shadow-lg);
  transform: translateY(-2px);
}

/* No visible border — Apple cards use shadow for definition */
```

### Badge / Tag

```css
.badge-apple {
  display: inline-flex;
  align-items: center;
  padding: 4px 10px;
  border-radius: var(--radius-full);
  font-size: 11px;
  font-weight: 600;
  letter-spacing: 0.02em;
  line-height: 1;
}
.badge-apple--primary { background: var(--color-primary); color: #FFF; }
.badge-apple--success { background: var(--color-success-bg); color: var(--color-success); }
.badge-apple--new      { background: var(--color-danger); color: #FFF; }     /* "New" badge in red */
```

---

## Visual Identity Guide

| 维度 | 规范 |
|------|------|
| **色彩哲学** | 单色主调，primary 仅用于 CTA 和关键交互；大面积留白+浅灰背景营造"呼吸感" |
| **排版节奏** | 标题超大超粗（Display 56px+/letter-spacing:-0.03em），正文舒适宽松（line-height:1.5），形成强烈对比 |
| **间距哲学** | 激进留白——section 间 96~128px，卡片内 28~32px，信息密度极低 |
| **圆角策略** | 统一偏大（12~24px），按钮用全圆角 pill，避免尖锐几何感 |
| **阴影策略** | 极淡多层——从不使用硬边框定义卡片，只用 shadow + bg 差异 |
| **动效原则** | "有目的的动效"——只在做反馈时出现（hover/press/状态切换），禁止装饰性动画 |
| **签名元素** | ① 蓝色 pill 按钮 ② 超大 bold 标题 + 负字距 ③ 纯白卡片无 border ④ "New"红标 |

---

## Signature Component

```html
<!-- Apple-style Hero Section -->
<section style="background:var(--gradient-hero); padding:100px 24px 80px; text-align:center;">
  <span class="badge-apple badge-apple--new" style="margin-bottom:20px;">New</span>
  <h1 style="
    font-family:var(--font-heading);
    font-weight:800;
    font-size:clamp(40px,6vw,64px);
    letter-spacing:var(--ls-heading);
    color:var(--color-text-primary);
    margin:0 0 16px;
    line-height:1.05;
  ">Designed for what comes next.</h1>
  <p style="
    font-size:clamp(16px,2vw,21px);
    color:var(--color-text-secondary);
    max-width:600px;
    margin:0 auto 36px;
    line-height:1.5;
  ">The next generation of performance arrives with a breakthrough design.</p>
  <div style="display:flex;gap:12px;justify-content:center;">
    <button class="btn-apple-primary">Learn more</button>
    <button class="btn-apple-secondary">Buy</button>
  </div>
</section>
```
