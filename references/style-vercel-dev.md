# Vercel 开发者风

> 参考：Vercel Dark Mode + Terminal Aesthetic — 深黑底、紫粉点缀、等宽体突出

---

## Token System

```css
:root {
  /* === Background & Surface (pure black) === */
  --color-bg: #000000;
  --color-surface: #111111;
  --color-surface-elevated: #1A1A1A;
  --color-overlay: rgba(0,0,0,0.8);
  --color-glass: rgba(255,255,255,0.03);
  --color-hover: rgba(255,255,255,0.05);

  /* === Text (warm white) === */
  --color-text-primary: #FAFAFA;
  --color-text-secondary: #888888;
  --color-text-tertiary: #555555;
  --color-text-inverse: #000000;

  /* === Brand (purple-pink on black) === */
  --color-primary: #8B5CF6;               /* Purple */
  --color-primary-hover: #A78BFA;
  --color-primary-glow: rgba(139,92,246,0.30);
  --color-accent: #EC4899;                 /* Pink */
  --color-accent-soft: rgba(236,72,153,0.12);

  /* === Semantic (vibrant) === */
  --color-success: #22C55E;               /* Bright green for success/running */
  --color-success-bg: rgba(34,197,94,0.10);
  --color-warning: #F59E0B;              /* Amber */
  --color-warning-bg: rgba(245,158,11,0.08);
  --color-danger: #EF4444;                /* Red */
  --color-danger-bg: rgba(239,68,68,0.08);
  --color-info: #3B82F6;

  /* === Border (subtle dark) === */
  --color-border: #27272A;
  --color-border-light: #333336;
  --color-divider: #1C1C1E;

  /* === Typography (mono-forward) === */
  --font-heading: 'Inter', -apple-system, sans-serif;
  --font-body: 'Inter', sans-serif;
  --font-mono: 'JetBrains Mono', 'SF Mono', 'Fira Code', monospace;
  --fw-heading: 700;
  --fw-subheading: 600;
  --fw-body: 400;
  --ls-heading: -0.02em;
  --ls-mono: 0.02em;                     /* Monospace expanded */

  /* === Radius (sharp-tech) === */
  --radius: 4px;
  --radius-lg: 6px;
  --radius-xl: 8px;
  --radius-full: 980px;

  /* === Shadow (dark with glow) === */
  --shadow-sm: 0 1px 2px rgba(0,0,0,0.5);
  --shadow-md: 0 4px 12px rgba(0,0,0,0.6);
  --shadow-lg: 0 8px 24px rgba(0,0,0,0.7);
  --shadow-glow-purple:
    0 0 24px var(--color-primary-glow),
    0 0 60px rgba(139,92,246,0.06);
  --shadow-glow-pink:
    0 0 16px rgba(236,72,153,0.20);

  /* === Gradient (subtle brand) === */
  --gradient-brand: linear-gradient(
    135deg,
    var(--color-primary) 0%,
    var(--color-accent) 100%
  );
  --gradient-hero: linear-gradient(
    180deg,
    #111111 0%,
    #080808 100%
  );
  --gradient-terminal:
    repeating-linear-gradient(
      0deg,
      transparent,
      transparent 2px,
      rgba(255,255,255,0.01) 2px,
      rgba(255,255,255,0.01) 4px
    );                                     /* Scanline effect for terminal areas */

  /* === Transition === */
  --ease-out: cubic-bezier(0.16, 1, 0.3, 1);   /* Snappy like Linear */
  --duration-fast: 120ms;
  --duration-normal: 200ms;
  --duration-slow: 300ms;
}
```

---

## Component Recipes

### Button

```css
/* Primary — Purple with glow ring */
.btn-vercel-dev-primary {
  background: var(--color-primary);
  color: #FFF;
  border: none;
  border-radius: var(--radius);          /* 4px sharp */
  padding: 8px 18px;
  font-size: 13.5px;
  font-weight: 600;
  transition:
    background var(--duration-fast) ease,
    box-shadow var(--duration-normal) ease;
}
.btn-vercel-dev-primary:hover {
  background: var(--color-primary-hover);
  box-shadow: var(--shadow-glow-purple);
}

/* Ghost — For toolbar / nav items */
.btn-vercel-dev-ghost {
  background: transparent;
  color: var(--color-text-secondary);
  border: none;
  border-radius: var(--radius);
  padding: 7px 12px;
  font-size: 13.5px;
  transition:
    color var(--duration-fast) ease,
    background var(--duration-fast) ease;
}
.btn-vercel-dev-ghost:hover {
  color: var(--color-text-primary);
  background: var(--color-hover);
}
```

### Terminal Block (signature component!)

```css
.terminal-block {
  background: var(--color-surface-elevated);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
  padding: 16px 20px;
  font-family: var(--font-mono);
  font-size: 12.5px;
  line-height: 1.75;
  color: var(--color-text-secondary);
  overflow-x: auto;
  position: relative;
}
/* Terminal header bar */
.terminal-block__header {
  display:flex;align-items:center;gap:7px;
  margin-bottom:14px;padding-bottom:12px;
  border-bottom:1px solid var(--color-divider);
  font-size:11px;color:var(--color-text-tertiary);
  font-weight:600;text-transform:uppercase;letter-spacing:0.06em;
}
/* Terminal dots */
.terminal-dot {
  width:10px;height:10px;border-radius:50%;display:inline-block;
}
.terminal-dot--red   { background:#EF4444; }
.terminal-dot--yellow{ background:#F59E0B; }
.terminal-dot--green { background:#22C55E; }

/* Syntax highlighting colors inside terminal */
.syn-comment  { color:#6A737D; }          /* Gray comments */
.syn-keyword  { color:var(--color-accent); } /* Pink keywords */
.syn-string   { color:var(--color-success); } /* Green strings */
.syn-function { color:var(--color-primary); } /* Purple functions */
.syn-operator { color:var(--color-text-secondary); }
```

### Card

```css
.card-vercel-dev {
  background: var(--color-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
  padding: 18px 20px;
  transition:
    border-color var(--duration-normal) ease,
    box-shadow var(--duration-normal) ease;
}
.card-vercel-dev:hover {
  border-color: var(--color-border-light);
  box-shadow: var(--shadow-sm);
}

/* Log line item */
.log-line {
  font-family: var(--font-mono);
  font-size: 12px;
  padding: 3px 0;
  display:flex;gap:12px;border-bottom:1px solid var(--color-divider);
}
.log-line__time  { color:var(--color-text-tertiary);min-width:70px;flex-shrink:0; }
.log-line__level{ font-weight:600;min-width:48px;flex-shrink:0; }
.log-line__level--info { color:var(--color-info); }
.log-line__level--warn { color:var(--color-warning); }
.log-line__level--error{ color:var(--color-danger); }
.log-line__msg   { color:var(--color-text-secondary); }
```

### Badge / Tag

```css
.badge-vdev {
  display:inline-flex;
  align-items:center;
  gap:5px;
  padding:3px 8px;
  border-radius:var(--radius-full);
  font-size:11px;
  font-weight:600;
  font-family:var(--font-mono);
  letter-spacing:0.02em;
  line-height:1.6;
}
.badge-vdev--deployed { background:var(--color-success-bg); color:var(--color-success); }
.badge-vdev--building { background:var(--color-warning-bg); color:var(--color-warning); }
.badge-vdev--error   { background:var(--color-danger-bg); color:var(--color-danger); }
.badge-vdev--branch  { background:rgba(59,130,246,0.10); color:var(--color-info); }
```

---

## Visual Identity Guide

| 维度 | 规范 |
|------|------|
| **色彩哲学** | 纯黑 `#000` 底 + 紫（`#8B5CF6`）主色 + 粉（`#EC4899`）辅助——"赛博朋克克制版" |
| **排版节奏** | **等宽体是主角**——代码块、日志行、badge 全用 mono；heading 用 Sans 但字重 700 |
| **间距哲学** | 紧凑——终端风格要求信息密度；卡片内 16~20px，行间距靠 line-height |
| **圆角策略** | 极小（4~6px），比 Geist 白稍大一点点但仍然锐利 |
| **阴影策略** | hover 带紫色光晕；terminal 区域几乎无阴影——靠 border 定义 |
| **渐变策略** | 仅用于品牌区域（紫→粉）；terminal 有 scanline 纹理而非颜色渐变 |
| **动效原则** | snappy 快速（120~200ms）；终端光标闪烁是唯一持续动画 |
| **签名元素** | ① 终端窗口组件（红黄绿三点）② 等宽字体主导 ③ 紫粉双色调 ④ scanline 纹理 ⑤ 日志时间戳 |

---

## Signature Component

```html
<!-- Vercel Dev-style Terminal Output -->
<div class="terminal-block">
  <div class="terminal-block__header">
    <span class="terminal-dot terminal-dot--red"></span>
    <span class="terminal-dot terminal-dot--yellow"></span>
    <span class="terminal-dot terminal-dot--green"></span>
    <span style="margin-left:auto;">Terminal</span>
  </div>

  <!-- Command -->
  <div style="margin-bottom:12px;font-family:var(--font-mono);font-size:12.5px;">
    <span style="color:var(--color-text-tertiary);">$</span>
    <span style="color:var(--color-text-primary);">vercel deploy --prod</span>
  </div>

  <!-- Output log lines -->
  <div class="log-line">
    <span class="log-line__time">00:01:03</span>
    <span class="log-line__level log-line__level--info">INFO</span>
    <span class="log-line__msg">Building...</span>
  </div>
  <div class="log-line">
    <span class="log-line__time">00:01:15</span>
    <span class="log-line__level log-line__level--info">INFO</span>
    <span class="log-line__msg"><span class="syn-function">√</span> Built in <span class="syn-string">12.3s</span></span>
  </div>
  <div class="log-line">
    <span class="log-line__time">00:01:22</span>
    <span class="log-line__level log-line__level--success">READY</span>
    <span class="log-line__msg">Deployed to <a href="#" style="color:var(--color-primary)">my-app.vercel.app</a></span>
  </div>
</div>
```
