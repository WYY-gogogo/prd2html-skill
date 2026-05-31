# Linear 科技感

> 参考：Linear App — 深色模式、霓虹渐变、命令面板美学、精密动效

---

## Token System

```css
:root {
  /* === Background & Surface (dark-first) === */
  --color-bg: #0D0D0D;
  --color-surface: #161616;
  --color-surface-elevated: #1E1E1E;
  --color-overlay: rgba(0,0,0,0.6);
  --color-glass: rgba(255,255,255,0.04);

  /* === Text === */
  --color-text-primary: #ECEDEE;
  --color-text-secondary: #83878B;
  --color-text-tertiary: #5C5F66;
  --color-text-inverse: #0D0D0D;

  /* === Brand (Linear signature indigo + coral) === */
  --color-primary: #5E6AD2;
  --color-primary-hover: #7C86E0;
  --color-primary-glow: rgba(94,106,210,0.35);
  --color-accent: #E14F62;
  --color-accent-soft: rgba(225,79,98,0.15);

  /* === Semantic === */
  --color-success: #46D6A0;
  --color-success-bg: rgba(70,214,160,0.10);
  --color-warning: #F0B849;
  --color-warning-bg: rgba(240,184,73,0.10);
  --color-danger: #E5484D;
  --color-danger-bg: rgba(229,72,77,0.10);

  /* === Border (subtle on dark) === */
  --color-border: #232326;
  --color-border-light: #2C2C30;
  --color-divider: #1E1E21;

  /* === Typography === */
  --font-heading: 'Inter', 'SF Pro Display', sans-serif;
  --font-body: 'Inter', sans-serif;
  --font-mono: 'JetBrains Mono', 'SF Mono', monospace;
  --fw-heading: 600;
  --fw-subheading: 500;
  --fw-body: 400;
  --ls-heading: -0.02em;
  --ls-mono: 0.02em;               /* Monospace slightly expanded for readability */

  /* === Radius (sharp-tech feel) === */
  --radius: 6px;
  --radius-lg: 8px;
  --radius-xl: 12px;
  --radius-full: 980px;

  /* === Shadow (colored glow on dark) === */
  --shadow-sm: 0 1px 2px rgba(0,0,0,0.3);
  --shadow-md: 0 4px 12px rgba(0,0,0,0.4);
  --shadow-lg: 0 8px 24px rgba(0,0,0,0.5);
  --shadow-glow-primary:
    0 0 20px var(--color-primary-glow),
    0 0 60px rgba(94,106,210,0.08);
  --shadow-glow-accent:
    0 0 16px rgba(225,79,98,0.2);

  /* === Gradient (core of Linear identity) === */
  --gradient-brand: linear-gradient(135deg, #5E6AD2 0%, #E14F62 100%);
  --gradient-hero: linear-gradient(180deg, #141414 0%, #0A0A0A 100%);
  --gradient-text-brand: linear-gradient(135deg, #818CF8 0%, #F472B6 100%);
  --gradient-shimmer: linear-gradient(
    90deg,
    transparent 0%,
    rgba(255,255,255,0.05) 50%,
    transparent 100%
  );
  --gradient-border: linear-gradient(
    var(--border-angle, 180deg),
    var(--color-border) 0%,
    var(--color-border-light) 50%,
    var(--color-border) 100%
  );

  /* === Transition (snappy) === */
  --ease-out: cubic-bezier(0.16, 1, 0.3, 1);     /* Linear's custom ease — overshoots slightly */
  --ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);
  --duration-fast: 120ms;
  --duration-normal: 200ms;
  --duration-slow: 350ms;
}
```

---

## Component Recipes

### Button

```css
/* Primary — Indigo with subtle glow ring */
.btn-linear-primary {
  background: var(--color-primary);
  color: #FFF;
  border: none;
  border-radius: var(--radius);
  padding: 9px 18px;
  font-size: 13.5px;
  font-weight: 500;
  transition:
    background var(--duration-fast) ease,
    box-shadow var(--duration-normal) ease,
    transform var(--duration-fast) ease;
}
.btn-linear-primary:hover {
  background: var(--color-primary-hover);
  box-shadow: var(--shadow-glow-primary);
}
.btn-linear-primary:active { transform: scale(0.97); }

/* Ghost — Text with colored hover underline */
.btn-linear-ghost {
  background: transparent;
  color: var(--color-text-secondary);
  border: none;
  padding: 6px 10px;
  font-size: 13.5px;
  border-radius: var(--radius);
  transition:
    color var(--duration-fast) ease,
    background var(--duration-fast) ease;
}
.btn-linear-ghost:hover {
  color: var(--color-text-primary);
  background: var(--color-glass);
}

/* Gradient CTA — For hero actions only */
.btn-linear-gradient {
  background: var(--gradient-brand);
  color: #FFF;
  border: none;
  border-radius: var(--radius);
  padding: 9px 20px;
  font-size: 13.5px;
  font-weight: 600;
  position: relative;
  overflow: hidden;
}
.btn-linear-gradient::before {
  content:'';
  position:absolute;
  inset:0;
  background:var(--gradient-shimmer);
  background-size:200% 100%;
  opacity:0;
  transition:opacity var(--duration-normal);
}
.btn-linear-gradient:hover::before { opacity:1; }
```

### Card (glass morphism)

```css
.card-linear {
  background: var(--color-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
  padding: 20px;
  transition:
    border-color var(--duration-normal) ease,
    box-shadow var(--duration-normal) ease,
    transform var(--duration-normal) var(--ease-out);
}
.card-linear:hover {
  border-color: var(--color-border-light);
  box-shadow: var(--shadow-md);
  transform: translateY(-2px);
}

/* Elevated card — for active/selected state */
.card-linear--elevated {
  border-color: var(--color-primary);
  box-shadow: var(--shadow-glow-primary), var(--shadow-md);
}
```

### Badge / Tag

```css
.badge-linear {
  display:inline-flex;
  align-items:center;
  gap:5px;
  padding:3px 9px;
  border-radius:var(--radius-full);
  font-size:11px;
  font-weight:600;
  letter-spacing:0.03em;
  line-height:1.6;
}
.badge-linear--primary   { background:var(--color-primary-glow); color:#B4B9FA; }
.badge-linear--success   { background:var(--color-success-bg); color:var(--color-success); }
.badge-linear--warning   { background:var(--color-warning-bg); color:var(--color-warning); }
.badge-linear--accent    { background:var(--color-accent-soft); color:var(--color-accent); }
```

---

## Visual Identity Guide

| 维度 | 规范 |
|------|------|
| **色彩哲学** | 深色基底 + 靛蓝主色（信任感）+ 珊瑚强调色（活力）；语义色饱和度高，在暗底上清晰可辨 |
| **排版节奏** | 字号偏小（base 13.5~14px），字重偏轻（heading 600），代码用等宽体突出技术属性 |
| **间距哲学** | 紧凑——卡片内 16~20px，元素间 8~12px；信息密度高于 Apple 风格 |
| **圆角策略** | 偏小（6~8px），保持科技锐利感；按钮不用 pill 形 |
| **阴影策略** | **发光阴影是灵魂**——hover 时 primary 元素带靛蓝光晕，营造"霓虹"氛围 |
| **渐变策略** | 品牌 gradient（indigo→coral）用于 hero 标题和关键 CTA；shimmer 动效用于加载态 |
| **动效原则** | "反馈即愉悦"——每次交互都有微妙的弹性过渡；`cubic-bezier(0.16,1,0.3,1)` 是签名曲线 |
| **签名元素** | ① 霓虹辉光 hover ② 靛蓝→珊瑚 brand 渐变 ③ 命令面板式搜索框 ④ shimmer 加载动画 |

---

## Signature Component

```html
<!-- Linear-style Command Palette / Status Card -->
<div style="
  background:var(--color-surface);
  border:1px solid var(--color-border);
  border-radius:var(--radius-lg);
  padding:20px;
  max-width:480px;
">
  <!-- Header row -->
  <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:14px;">
    <div style="display:flex;align-items:center;gap:10px;">
      <span style="
        width:28px;height:28px;border-radius:6px;
        background:var(--gradient-brand);display:flex;
        align-items:center;justify-content:center;color:#FFF;
        font-size:12px;font-weight:700;">LIN</span>
      <span style="font-weight:600;font-size:14px;color:var(--color-text-primary);">
        Issue workflow</span>
    </div>
    <span class="badge-linear badge-linear--success">● Active</span>
  </div>
  <!-- Progress bar -->
  <div style="background:var(--color-border);border-radius:4px;height:6px;margin-bottom:16px;overflow:hidden;">
    <div style="
      width:68%;height:100%;border-radius:4px;
      background:var(--gradient-brand);
    "></div>
  </div>
  <!-- Meta -->
  <div style="display:flex;gap:12px;font-size:12px;color:var(--color-text-secondary);">
    <span>3 issues</span>
    <span>·</span>
    <span style="font-family:var(--font-mono);color:var(--color-text-tertiary)">#LIN-142</span>
  </div>
</div>
```
