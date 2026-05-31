# Stripe 支付感

> 参考：Stripe Dashboard — 靛紫品牌色、胶囊按钮、数据密集卡片、渐变 CTA

---

## Token System

```css
:root {
  /* === Background & Surface (cool white-blue tint) === */
  --color-bg: #F6F9FC;
  --color-surface: #FFFFFF;
  --color-surface-elevated: #FFFFFF;
  --color-overlay: rgba(0,0,0,0.5);
  --color-stripe: #0A2540;           /* Deep navy — Stripe's signature dark */

  /* === Text === */
  --color-text-primary: #0A2540;
  --color-text-secondary: #586C86;
  --color-text-tertiary: #8898AA;
  --color-text-inverse: #FFFFFF;

  /* === Brand (indigo-purple core) === */
  --color-primary: #635BFF;
  --color-primary-hover: #5147E8;
  --color-primary-dark: #4338CA;
  --color-primary-soft: rgba(99,91,255,0.08);
  --color-accent: #00D4FF;            /* Cyan accent for highlights */
  --color-accent-soft: rgba(0,212,255,0.10);

  /* === Semantic === */
  --color-success: #33C27F;
  --color-success-bg: rgba(51,194,127,0.08);
  --color-warning: #F2C94C;
  --color-warning-bg: rgba(242,201,76,0.12);
  --color-danger: #E25950;
  --color-danger-bg: rgba(226,89,80,0.08);

  /* === Border === */
  --color-border: #E0E6EB;
  --color-border-light: #EEF2F6;
  --color-divider: #F0F3F7;

  /* === Typography === */
  --font-heading: 'Inter', -apple-system, sans-serif;
  --font-body: 'Inter', -apple-system, sans-serif;
  --font-mono: 'JetBrains Mono', 'SF Mono', monospace;
  --fw-heading: 600;
  --fw-subheading: 500;
  --fw-body: 400;
  --ls-heading: -0.02em;
  --ls-body: 0;

  /* === Radius (rounded-friendly) === */
  --radius: 8px;
  --radius-lg: 20px;                 /* Large radius for cards */
  --radius-xl: 24px;
  --radius-full: 100px;              /* Very round pills */

  /* === Shadow (soft on light) === */
  --shadow-sm: 0 1px 3px rgba(37,40,50,0.06);
  --shadow-md: 0 4px 12px rgba(37,40,50,0.08);
  --shadow-lg: 0 8px 28px rgba(37,40,50,0.10);
  --shadow-card:
    0 1px 3px rgba(37,40,50,0.04),
    0 4px 16px rgba(37,40,50,0.06);
  --shadow-button:
    0 1px 3px rgba(99,91,255,0.20),
    0 4px 12px rgba(99,91,255,0.15);
  --shadow-card-hover:
    0 4px 12px rgba(37,40,50,0.08),
    0 12px 32px rgba(37,40,50,0.08);

  /* === Gradient (used sparingly but effectively) === */
  --gradient-hero: linear-gradient(135deg, #667EEA 0%, #764BA2 100%);
  --gradient-cta: linear-gradient(135deg, var(--color-primary) 0%, #7B68EE 100%);
  --gradient-badge-success: linear-gradient(135deg, #30A86B 0%, #33C27F 100%);

  /* === Transition === */
  --ease-out: cubic-bezier(0.25, 0.46, 0.45, 0.94);
  --ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);
  --duration-fast: 150ms;
  --duration-normal: 250ms;
  --duration-slow: 350ms;
}
```

---

## Component Recipes

### Button (pill shape is signature)

```css
/* Primary — Indigo pill with shadow lift */
.btn-stripe-primary {
  background: var(--color-primary);
  color: #FFF;
  border: none;
  border-radius: var(--radius-full);
  padding: 11px 26px;
  font-size: 14px;
  font-weight: 600;
  letter-spacing: -0.01em;
  box-shadow: var(--shadow-sm);
  transition:
    background var(--duration-fast) ease,
    box-shadow var(--duration-normal) ease,
    transform var(--duration-fast) ease;
}
.btn-stripe-primary:hover {
  background: var(--color-primary-hover);
  box-shadow: var(--shadow-button);
  transform: translateY(-1px);
}

/* Secondary — Light pill outline */
.btn-stripe-secondary {
  background: transparent;
  color: var(--color-primary);
  border: 1px solid var(--primary-color, var(--color-primary));
  border-radius: var(--radius-full);
  padding: 10px 24px;
  font-size: 14px;
  font-weight: 500;
  transition:
    background var(--duration-fast) ease,
    border-color var(--duration-fast) ease;
}
.btn-stripe-secondary:hover {
  background: var(--color-primary-soft);
  border-color: var(--color-primary-dark);
}
```

### Card (data-dense, elevated)

```css
.card-stripe {
  background: var(--color-surface);
  border: 1px solid var(--color-border-light);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-card);
  padding: 22px 24px;
  transition:
    box-shadow var(--duration-normal) ease,
    transform var(--duration-normal) ease;
}
.card-stripe:hover {
  box-shadow: var(--shadow-card-hover);
  transform: translateY(-2px);
}

/* Metric card header */
.card-stripe__metric-value {
  font-size: 28px;
  font-weight: 700;
  color: var(--color-text-primary);
  letter-spacing: -0.03em;
  line-height: 1;
}
.card-stripe__metric-label {
  font-size: 13px;
  color: var(--color-text-secondary);
  margin-top: 6px;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  font-weight: 500;
}
```

### Badge / Tag

```css
.badge-stripe {
  display:inline-flex;
  align-items:center;
  gap:5px;
  padding:4px 12px;
  border-radius:var(--radius-full);
  font-size:12px;
  font-weight:600;
  line-height:1.4;
}
.badge-stripe--success { background:var(--color-success-bg); color:#228F63; }
.badge-stripe--warning { background:var(--color-warning-bg); color:#B08A1E; }
.badge-stripe--danger   { background:var(--color-danger-bg); color:#C4433C; }
.badge-stripe--info    { background:var(--color-accent-soft); color:#009AB7; }

/* Status dot + label combo (Stripe pattern) */
.status-dot {
  width:8px;height:8px;border-radius:50%;display:inline-block;
}
.status-dot--live   { background:var(--color-success); box-shadow:0 0 6px rgba(51,194,127,0.4); }
.status-dot--pending{ background:var(--color-warning); }
.status-dot--failed { background:var(--color-danger); }
```

---

## Visual Identity Guide

| 维度 | 规范 |
|------|------|
| **色彩哲学** | 冷白底（`#F6F9FC` 偏蓝灰）+ 靛蓝主色 + 青色点缀；数据用海军黑 `#0A2540` 表达专业权威 |
| **排版节奏** | 标题 600 weight + 负字距；指标数值超大超粗（28~36px）；标签全大写 + 宽字距（`letter-spacing:0.05em`）|
| **间距哲学** | 卡片内紧凑但舒适（22~24px），卡片间宽松（24~32px）；信息密度中高——适合数据面板 |
| **圆角策略** | **按钮必用 pill 形**（这是 Stripe 最标志性的特征）；卡片偏大圆角（20px）营造友好感 |
| **阴影策略** | 暖色调阴影（`rgba(37,40,50,x)`）——不是纯黑的，在冷白底上更自然；hover 时带主色调投影 |
| **渐变策略** | 仅用于 hero 区域和关键 CTA；日常界面保持纯色——"克制是高级的" |
| **动效原则** | 功能性为主——按钮 hover 上浮 1px+投影加深；卡片 hover 上浮 2px+阴影扩大 |
| **签名元素** | ① 靛紫色 pill 按钮 ② 大数字指标卡 ③ 状态绿点+光晕 ④ 冷白底色 `#F6F9FC` |

---

## Signature Component

```html
<!-- Stripe-style Metric Dashboard Row -->
<div style="display:flex;gap:16px;flex-wrap:wrap;">
  <!-- Metric Card -->
  <div class="card-stripe" style="flex:1;min-width:200px;">
    <p class="card-stripe__metric-label">Total volume</p>
    <p class="card-stripe__metric-value">$48,295.00</p>
    <div style="margin-top:10px;display:flex;align-items:center;gap:6px;">
      <span style="color:var(--color-success);font-size:13px;font-weight:600;">↑ 12.5%</span>
      <span style="color:var(--color-text-tertiary);font-size:12px;">vs last month</span>
    </div>
  </div>
  <!-- Metric Card 2 -->
  <div class="card-stripe" style="flex:1;min-width:200px;">
    <p class="card-stripe__metric-label">Success rate</p>
    <p class="card-stripe__metric-value">98.7%</p>
    <div style="margin-top:10px;display:flex;align-items:center;gap:8px;">
      <span class="status-dot status-dot--live"></span>
      <span style="color:var(--color-text-secondary);font-size:13px;">All systems operational</span>
    </div>
  </div>
</div>
```
