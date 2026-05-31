# Airbnb 旅行暖

> 参考：Airbnb — 珊瑚红主色、温暖氛围、大圆角、C端友好、生活感

---

## Token System

```css
:root {
  /* === Background & Surface (pure warm white) === */
  --color-bg: #FFFFFF;
  --color-surface: #F7F7F7;
  --color-surface-elevated: #FFFFFF;
  --color-overlay: rgba(0,0,0,0.5);

  /* === Text === */
  --color-text-primary: #222222;
  --color-text-secondary: #717171;
  --color-text-tertiary: #B0B0B0;
  --color-text-inverse: #FFFFFF;

  /* === Brand (warm coral-red core) === */
  --color-primary: #FF385C;               /* Airbnb signature red-coral */
  --color-primary-hover: #E03155;
  --color-primary-dark: #D61A3E;
  --color-primary-soft: rgba(255,56,92,0.08);
  --color-accent: #E31C5F;                /* Deeper rose for accents */
  --color-accent-soft: rgba(227,28,95,0.08);

  /* === Semantic (warm palette) === */
  --color-success: #008A05;               /* Green for availability/confirm */
  --color-success-bg: rgba(0,138,5,0.08);
  --color-warning: #F7A600;              /* Gold for ratings/stars */
  --color-warning-bg: rgba(247,166,0,0.10);
  --color-danger: #C13515;                /* Deep red for errors */
  --color-danger-bg: rgba(193,53,21,0.08);

  /* === Border === */
  --color-border: #DDDDDD;
  --color-border-light: #EEEEEE;
  --color-divider: #F2F2F2;

  /* === Typography === */
  --font-heading: 'Inter', -apple-system, 'Circular Std', sans-serif;
  --font-body: 'Inter', -apple-system, sans-serif;
  --fw-heading: 600;
  --fw-subheading: 500;
  --fw-body: 400;
  --ls-heading: -0.02em;

  /* === Radius (large and friendly) === */
  --radius: 12px;
  --radius-lg: 16px;
  --radius-xl: 24px;
  --radius-full: 980px;

  /* === Shadow (warm, soft) === */
  --shadow-sm: 0 1px 4px rgba(0,0,0,0.06);
  --shadow-md: 0 4px 16px rgba(0,0,0,0.08);
  --shadow-lg: 0 8px 32px rgba(0,0,0,0.12);
  --shadow-image:
    0 4px 20px rgba(0,0,0,0.15);        /* For listing image cards */
  --shadow-card-hover:
    0 8px 32px rgba(0,0,0,0.14),
    0 2px 8px rgba(0,0,0,0.06);

  /* === Gradient (warm, subtle) === */
  --gradient-hero: linear-gradient(
    180deg,
    #FFFFFF 0%,
    #FFF5F6 50%,
    #FFF0F1 100%
  );                                     /* Very faint pink tint at bottom */
  --gradient-cta: linear-gradient(
    135deg,
    var(--color-primary) 0%,
    var(--color-accent) 100%
  );
  --gradient-badge-rating: linear-gradient(
    135deg, #FF9800 0%, #F7A600 100%
  );

  /* === Transition === */
  --ease-out: cubic-bezier(0.25, 0.46, 0.45, 0.94);
  --ease-bounce: cubic-bezier(0.34, 1.56, 0.64, 1);   /* For heart/favorite animation */
  --duration-fast: 150ms;
  --duration-normal: 250ms;
  --duration-slow: 350ms;
}
```

---

## Component Recipes

### Button

```css
/* Primary — Coral-red, slightly rounded (not pill) */
.btn-airbnb-primary {
  background: var(--color-primary);
  color: #FFFFFF;
  border: none;
  border-radius: var(--radius-lg);         /* 16px — not full pill */
  padding: 11px 28px;
  font-size: 14px;
  font-weight: 700;                         /* Bold — CTA needs weight */
  letter-spacing: -0.01em;
  transition:
    background var(--duration-fast) ease,
    box-shadow var(--duration-normal) ease,
    transform var(--duration-fast) ease;
}
.btn-airbnb-primary:hover {
  background: var(--color-primary-hover);
  box-shadow: 0 4px 16px rgba(255,56,92,0.30);
  transform: translateY(-1px);
}

/* Secondary — White with coral border */
.btn-airbnb-secondary {
  background: #FFFFFF;
  color: var(--color-text-primary);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
  padding: 11px 28px;
  font-size: 14px;
  font-weight: 600;
  transition:
    border-color var(--duration-fast) ease,
    box-shadow var(--duration-normal) ease;
}
.btn-airbnb-secondary:hover {
  border-color: var(--color-text-tertiary);
  box-shadow: var(--shadow-md);
}
```

### Card (listing-style with image)

```css
.card-airbnb {
  background: var(--color-surface);
  border-radius: var(--radius-xl);
  overflow: hidden;                        /* For rounded image corners */
  box-shadow: var(--shadow-sm);
  transition:
    box-shadow var(--duration-normal) var(--ease-out),
    transform var(--duration-normal) var(--ease-out);
}
.card-airbnb:hover {
  box-shadow: var(--shadow-card-hover);
  transform: translateY(-4px);
}

/* Image area */
.card-airbnb__image {
  aspect-ratio: 1 / 1;
  width: 100%;
  object-fit: cover;
  transition: transform var(--duration-slow) ease;
}
.card-airbnb:hover .card-airbnb__image {
  transform: scale(1.04);
}

/* Heart button on image overlay */
.airbnb-heart {
  position:absolute;
  top:14px;right:14px;
  width:32px;height:32px;border-radius:50%;
  background:rgba(255,255,255,0.85);
  backdrop-filter:blur(8px);
  display:flex;align-items:center;justify-content:center;
  cursor:pointer;
  transition:
    background var(--duration-fast) ease,
    transform var(--duration-fast) var(--ease-bounce);
  color:#333;font-size:16px;border:none;
}
.airbnb-heart:hover { background:#FFF; }
.airbnb-heart.active {
  color:var(--color-primary);
  transform:scale(1.15);
}
```

### Badge / Tag

```css
.badge-airbnb {
  display:inline-flex;
  align-items:center;
  gap:4px;
  padding:4px 10px;
  border-radius:var(--radius-full);
  font-size:12px;
  font-weight:600;
  line-height:1.4;
}
.badge-airbnb--favorite { background:var(--color-primary-soft); color:var(--color-primary); }
.badge-airbnb--superhost { background:var(--color-warning-bg); color:#996F00; }
.badge-airbnb--available{ background:var(--color-success-bg); color:var(--color-success); }

/* Star rating */
.star-rating {
  display:flex;align-items:center;gap:2px;color:var(--color-warning);
  font-size:13px;font-weight:600;
}
```

---

## Visual Identity Guide

| 维度 | 规范 |
|------|------|
| **色彩哲学** | 纯白底 + 珊瑚红 `#FF385C`（温暖不刺眼）+ 金色辅助（评分）；整体暖色调，传递"归属感" |
| **排版节奏** | 标题偏大偏粗（600~700）；正文舒适宽松；信息层级靠大小对比而非颜色 |
| **间距哲学** | 宽松——section 间 64~96px；卡片内 16~20px；给图片大量空间 |
| **圆角策略** | **大圆角是灵魂**（12~24px）；按钮 16px，卡片 24px，营造"安全友好"的触感 |
| **阴影策略** | 暖色柔和阴影；卡片 hover 上浮 4px + 阴影加深；图片卡片有独立更强的阴影 |
| **渐变策略** | 极淡的粉红渐变用于 hero 底部（几乎不可见但能感知到温度）；CTA 可用 coral→rose |
| **动效原则** | "愉悦的物理感"——心形按钮弹跳（`ease-bounce`）、图片 hover 微放大、卡片上浮 |
| **签名元素** | ① 珊瑚红大圆角按钮 ② 心形收藏按钮（弹跳动画）③ 图片+文字竖排卡片 ④ 星级评分金标 |

---

## Signature Component

```html
<!-- Airbnb-style Listing Card -->
<div class="card-airbnb" style="max-width:320px;">
  <!-- Image -->
  <div style="
    position:relative;aspect-ratio:1/1;background:linear-gradient(
      135deg, #FFE0E5, #FFD0D8, #FFEEF2
    );border-radius:24px 24px 0 0;overflow:hidden;
  ">
    <button class="airbnb-heart">♡</button>
    <!-- Image badge -->
    <span class="badge-airbnb badge-airbnb--superhost"
      style="position:absolute;top:14px;left:14px;">Superhost</span>
  </div>

  <!-- Content -->
  <div style="padding:14px 18px 18px;">
    <!-- Location row -->
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:4px;">
      <h3 style="margin:0;font-size:15px;font-weight:600;color:var(--color-text-primary);">
        Kyoto, Japan</h3>
      </div>
    <span style="font-size:13px;color:var(--color-text-secondary);">2,450 km away</span>

    <!-- Dates -->
    <p style="margin:6px 0 0;font-size:13px;color:var(--color-text-secondary);">
      Jun 12 – 17</p>

    <!-- Price + Rating -->
    <div style="display:flex;align-items:center;gap:4px;margin-top:6px;">
      <span style="font-size:14px;font-weight:700;color:var(--color-text-primary);">
        ¥1,280</span>
      <span style="font-size:14px;">night</span>
      <span style="margin-left:auto;" class="star-rating">★ 4.92</span>
    </div>
  </div>
</div>
```
