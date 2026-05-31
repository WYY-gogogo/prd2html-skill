# Figma 协作风

> 参考：Figma — 多色渐变、深色创意空间、协作氛围、活力光晕

---

## Token System

```css
:root {
  /* === Background & Surface (dark creative) === */
  --color-bg: #1E1E1E;
  --color-surface: #2C2C2C;
  --color-surface-elevated: #353535;
  --color-overlay: rgba(0,0,0,0.7);
  --color-glass: rgba(255,255,255,0.04);

  /* === Text === */
  --color-text-primary: #FFFFFF;
  --color-text-secondary: #B3B3B3;
  --color-text-tertiary: #808080;
  --color-text-inverse: #1E1E1E;

  /* === Brand (multi-color — Figma's identity) === */
  --color-primary: #0D99FF;               /* Figma blue */
  --color-primary-hover: #3DABFF;
  --color-primary-glow: rgba(13,153,255,0.30);
  --color-accent: #9747FF;                /* Purple */
  --color-accent-soft: rgba(151,71,255,0.15);
  --color-tertiary: #F24822;              /* Orange-red for CTAs */

  /* === Semantic (vibrant on dark) === */
  --color-success: #14AE5C;
  --color-success-bg: rgba(20,174,92,0.12);
  --color-warning: #FFA629;
  --color-warning-bg: rgba(255,166,41,0.12);
  --color-danger: #F24822;
  --color-danger-bg: rgba(242,72,34,0.12);

  /* === Border === */
  --color-border: #444444;
  --color-border-light: #505050;
  --color-divider: #333333;

  /* === Typography === */
  --font-heading: 'Inter', -apple-system, sans-serif;
  --font-body: 'Inter', sans-serif;
  --fw-heading: 600;
  --fw-subheading: 500;
  --fw-body: 400;
  --ls-heading: -0.01em;

  /* === Radius (rounded-friendly) === */
  --radius: 8px;
  --radius-lg: 12px;
  --radius-xl: 16px;
  --radius-full: 980px;

  /* === Shadow (with colored glow) === */
  --shadow-sm: 0 1px 3px rgba(0,0,0,0.4);
  --shadow-md: 0 4px 16px rgba(0,0,0,0.5);
  --shadow-lg: 0 8px 32px rgba(0,0,0,0.6);
  --shadow-glow-blue:
    0 0 20px var(--color-primary-glow),
    0 0 60px rgba(13,153,255,0.06);
  --shadow-glow-purple:
    0 0 20px rgba(151,71,255,0.25);

  /* === Gradient (core identity!) === */
  --gradient-brand-multi: linear-gradient(
    135deg,
    #0D99FF 0%,
    #9747FF 50%,
    #F24822 100%
  );                                     /* Figma signature tri-color gradient */
  --gradient-brand-duo: linear-gradient(
    135deg,
    var(--color-primary) 0%,
    var(--color-accent) 100%
  );
  --gradient-hero: linear-gradient(
    180deg,
    #262626 0%,
    var(--color-bg) 100%
  );
  --gradient-shimmer: linear-gradient(
    90deg,
    transparent,
    rgba(255,255,255,0.06),
    transparent
  );

  /* === Transition === */
  --ease-out: cubic-bezier(0.25, 0.46, 0.45, 0.94);
  --ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);
  --duration-fast: 120ms;
  --duration-normal: 200ms;
  --duration-slow: 300ms;
}
```

---

## Component Recipes

### Button

```css
/* Primary — Blue with glow */
.btn-figma-primary {
  background: var(--color-primary);
  color: #FFF;
  border: none;
  border-radius: var(--radius-lg);
  padding: 10px 20px;
  font-size: 14px;
  font-weight: 600;
  transition:
    background var(--duration-fast) ease,
    box-shadow var(--duration-normal) ease,
    transform var(--duration-fast) ease;
}
.btn-figma-primary:hover {
  background: var(--color-primary-hover);
  box-shadow: var(--shadow-glow-blue);
}

/* Multi-color gradient CTA */
.btn-figma-gradient {
  background: var(--gradient-brand-multi);
  color: #FFF;
  border: none;
  border-radius: var(--radius-lg);
  padding: 10px 22px;
  font-size: 14px;
  font-weight: 600;
  position: relative;
  overflow: hidden;
  background-size: 200% 100%;
  animation: figmaGradientShift 3s ease infinite;
}
@keyframes figmaGradientShift {
  0%,100% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
}

/* Ghost toolbar button */
.btn-figma-toolbar {
  background: transparent;
  color: var(--color-text-secondary);
  border: none;
  border-radius: var(--radius);
  padding: 8px;
  display:flex;align-items:center;justify-content:center;
  width:32px;height:32px;
  transition:
    color var(--duration-fast) ease,
    background var(--duration-fast) ease;
}
.btn-figma-toolbar:hover {
  color: var(--color-text-primary);
  background: var(--color-glass);
}
```

### Card

```css
.card-figma {
  background: var(--color-surface);
  border-radius: var(--radius-lg);
  padding: 18px;
  transition:
    box-shadow var(--duration-normal) ease,
    transform var(--duration-normal) var(--ease-out);
}
.card-figma:hover {
  box-shadow: var(--shadow-md);
  transform: translateY(-2px);
}

/* Avatar + comment pattern */
.avatar-ring {
  width:32px;height:32px;border-radius:50%;
  border:2px solid var(--color-surface);
  box-shadow:0 0 0 2px var(--color-primary); /* Figma avatar ring style */
}
```

### Badge / Tag

```css
.badge-figma {
  display:inline-flex;
  align-items:center;
  gap:5px;
  padding:4px 10px;
  border-radius:var(--radius-full);
  font-size:11px;
  font-weight:600;
  letter-spacing:0.02em;
}
.badge-figma--blue   { background:rgba(13,153,255,0.15); color:#4DB8FF; }
.badge-figma--purple{ background:var(--color-accent-soft); color:#BB7AE6; }
.badge-figma--green  { background:var(--color-success-bg); color:#4DD681; }
.badge-figma--orange { background:var(--color-danger-bg); color:#F47A61; }

/* Color swatch badge (Figma-specific) */
.color-swatch {
  width:14px;height:14px;border-radius:4px;display:inline-block;margin-right:6px;
  vertical-align:middle;
}
```

---

## Visual Identity Guide

| 维度 | 规范 |
|------|------|
| **色彩哲学** | 深色基底（`#1E1E1E`）+ 三色品牌体系（蓝/紫/橙）；颜色饱和度高，在暗底上跳跃感强 |
| **排版节奏** | 中等字号（14~16px），heading 不追求极端大小；信息密度中等 |
| **间距哲学** | 舒适宽松——卡片内 18~20px，元素间 12~16px；给视觉"呼吸空间" |
| **圆角策略** | 中等偏大（8~12px），友好但不夸张；按钮和卡片统一 |
| **阴影策略** | hover 时带彩色光晕——蓝色元素蓝光、紫色元素紫光，营造"霓虹工作室"氛围 |
| **渐变策略** | **核心识别元素！** 三色渐变（蓝→紫→橙）用于 hero、CTA、branding 区域；可加 shimmer 动画 |
| **动效原则** | "愉悦的微交互"——hover 带上浮+光晕；工具栏按钮即时响应；CTA 渐变可缓慢流动 |
| **签名元素** | ① 蓝→紫→橙三色渐变 ② 彩色光晕 hover ③ 头像彩色环 ④ 工具栏图标按钮 |

---

## Signature Component

```html
<!-- Figma-style Collaborative Card -->
<div class="card-figma" style="max-width:400px;">
  <!-- Preview thumbnail -->
  <div style="
    aspect-ratio:16/10;background:linear-gradient(135deg,#2a2a2a,#3a3a3a);
    border-radius:8px;margin-bottom:14px;display:flex;
    align-items:center;justify-content:center;
  ">
    <span style="
      background:var(--gradient-brand-multi);-webkit-background-clip:text;
      -webkit-text-fill-color:transparent;font-size:20px;font-weight:700;
    ">Design System</span>
  </div>

  <!-- Title row -->
  <div style="display:flex;align-items:center;justify-content:space-between;">
    <h3 style="
      margin:0;font-size:14px;font-weight:600;color:var(--color-text-primary);
    ">Component Library v3</h3>
    <span class="badge-figma badge-figma--purple">Draft</span>
  </div>

  <!-- Avatars -->
  <div style="display:flex;align-items:center;margin-top:12px;">
    <div class="avatar-ring" style="background:#5E6AD2;"></div>
    <div class="avatar-ring" style="background:#E14F62;margin-left:-8px;"></div>
    <div class="avatar-ring" style="background:#46D6A0;margin-left:-8px;"></div>
    <span style="margin-left:10px;font-size:12px;color:var(--color-text-secondary);">+2</span>
  </div>
</div>
```
