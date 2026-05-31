# 微信移动感

> 参考：微信生态 — 绿色主色、扁平化、移动优先、小程序风格

---

## Token System

```css
:root {
  /* === Background & Surface (light gray base) === */
  --color-bg: #EDEDED;                    /* WeChat's signature light gray bg */
  --color-surface: #FFFFFF;
  --color-surface-elevated: #FFFFFF;
  --color-overlay: rgba(0,0,0,0.5);

  /* === Text === */
  --color-text-primary: #191919;
  --color-text-secondary: #888888;
  --color-text-tertiary: #B2B2B2;
  --color-text-inverse: #FFFFFF;

  /* === Brand (WeChat green) === */
  --color-primary: #07C160;               /* WeChat Green */
  --color-primary-hover: #06AD55;
  --color-primary-dark: #069A4D;
  --color-primary-soft: rgba(7,193,96,0.08);
  --color-accent: #FFC300;                /* Gold accent for stars/highlights */
  --color-accent-soft: rgba(255,195,0,0.10);

  /* === Semantic (familiar) === */
  --color-success: #07C160;              /* Same as primary in this system */
  --color-success-bg: rgba(7,193,96,0.08);
  --color-warning: #F39C12;             /* Orange for warnings */
  --color-warning-bg: rgba(243,156,18,0.08);
  --color-danger: #E74C3C;              /* Red for errors/delete actions */
  --color-danger-bg: rgba(231,76,60,0.06);
  --color-link: #576B95;                 /* WeChat link blue (not primary) */

  /* === Border === */
  --color-border: #E5E5E5;
  --color-border-light: #F0F0F0;
  --color-divider: #E5E5E5;              /* Same as border in flat design */

  /* === Typography (system fonts for Chinese) === */
  --font-heading: -apple-system, 'SF Pro Display', 'PingFang SC',
    'Microsoft YaHei', 'Noto Sans SC', sans-serif;
  --font-body: -apple-system, 'SF Pro Text', 'PingFang SC',
    'Microsoft YaHei', 'Noto Sans SC', sans-serif;
  --fw-heading: 600;
  --fw-subheading: 500;
  --fw-body: 400;
  --ls-heading: 0;                        /* Chinese doesn't use letter-spacing */

  /* === Radius (small, consistent) === */
  --radius: 4px;
  --radius-lg: 8px;
  --radius-xl: 12px;
  --radius-full: 980px;

  /* === Shadow (very minimal) === */
  --shadow-sm: 0 1px 2px rgba(0,0,0,0.04);
  --shadow-md: 0 2px 8px rgba(0,0,0,0.05);
  --shadow-lg: 0 4px 16px rgba(0,0,0,0.06);

  /* === Gradient (rarely used — flat design) === */
  --gradient-hero: linear-gradient(
    180deg,
    var(--color-primary-dark) 0%,
    var(--color-primary) 100%
  );                                     /* Only used in header bars */
  --gradient-chat-bubble-in: linear-gradient(
    180deg, #FFFFFF 0%, #F8F8F8 100%
  );
  --gradient-chat-bubble-out: linear-gradient(
    180deg, var(--color-primary) 0%, var(--color-primary-dark) 100%
  );

  /* === Transition (fast — touch-first) === */
  --ease-out: ease;
  --duration-fast: 100ms;                 /* Touch devices need instant feedback */
  --duration-normal: 200ms;
  --duration-slow: 250ms;
}
```

---

## Component Recipes

### Button

```css
/* Primary — WeChat green solid */
.btn-wechat-primary {
  background: var(--color-primary);
  color: #FFFFFF;
  border: none;
  border-radius: var(--radius);          /* 4px sharp */
  padding: 10px 24px;
  font-size: 16px;                         /* Mobile-friendly size */
  font-weight: 500;
  transition:
    background var(--duration-fast) ease,
    opacity var(--duration-fast) ease;
}
.btn-wechat-primary:hover {
  background: var(--color-primary-hover);
}
.btn-wechat-primary:active {
  opacity: 0.85;                          /* Press feedback on mobile */
}

/* Secondary — White with green text + border */
.btn-wechat-secondary {
  background: #FFFFFF;
  color: var(--color-primary);
  border: 1px solid var(--color-primary);
  border-radius: var(--radius);
  padding: 10px 24px;
  font-size: 16px;
  font-weight: 500;
  transition:
    background var(--duration-fast) ease,
    color var(--duration-fast) ease;
}
.btn-wechat-secondary:hover {
  background: var(--color-primary-soft);
}

/* Link button — no background, just text */
.btn-wechat-link {
  background: transparent;
  color: var(--color-link);
  border: none;
  padding: 8px 4px;
  font-size: 15px;
  text-decoration: none;
}
.btn-wechat-link:active { opacity: 0.6; }
```

### Card (mini-program style)

```css
.card-wechat {
  background: var(--color-surface);
  border-radius: var(--radius-lg);
  padding: 16px;
  box-shadow: var(--shadow-sm);
  margin-bottom: 12px;
  /* Minimal hover — mobile-first means less emphasis on hover */
}

/* List item pattern (WeChat Settings-style) */
.list-item-wechat {
  display:flex;
  align-items:center;
  justify-content:space-between;
  padding:14px 16px;
  background:#FFF;
  position:relative;
  /* Bottom border via pseudo-element (not real div) */
}
.list-item-wechat::after {
  content:'';
  position:absolute;
  bottom:0;left:48px;right:0;height:1px;
  background:var(--color-divider);
}
.list-item-wechat:active { background:#F5F5F5; }   /* Touch feedback */
```

### Chat Bubble (signature pattern!)

```css
.chat-bubble--in {
  max-width:70%;
  background:var(--color-surface);
  border-radius:4px 8px 8px 8px;         /* Tail points left */
  padding:10px 14px;
  font-size:15px;line-height:1.5;color:var(--color-text-primary);
  box-shadow:var(--shadow-sm);
}
.chat-bubble--out {
  max-width:70%;
  background:var(--color-primary);
  color:#FFF;
  border-radius:8px 4px 8px 8px;         /* Tail points right */
  padding:10px 14px;
  font-size:15px;line-height:1.5;
}
```

### Badge / Tag

```css
.badge-wechat {
  display:inline-flex;
  align-items:center;
  padding:1px 6px;
  border-radius:var(--radius-full);
  font-size:11px;
  line-height:1.6;font-weight:500;
}
.badge-wechat--unread {
  background:var(--color-danger);color:#FFF;
  min-width:16px;text-align:center;border-radius:8px;
}                                      /* Red dot badge */
.badge-wechat--tag   { background:var(--color-primary-soft); color:var(--color-primary); }
.badge-wechat--gold  { background:var(--color-accent-soft); color:#B8860B; }
```

---

## Visual Identity Guide

| 维度 | 规范 |
|------|------|
| **色彩哲学** | 浅灰底 `#EDEDED`（微信聊天列表底色）+ 绿色 `#07C160` 主色；蓝色仅用于链接文本 |
| **排版节奏** | **中文优先**——font-stack 必须包含 PingFang SC / Microsoft YaHei；移动端字号偏大（base 15~16px） |
| **间距哲学** | 移动端紧凑——list item 高度约 52~56px；卡片间距 12px；内容区左右留白 16px |
| **圆角策略** | 统一小圆角（4~8px）；按钮 4px（接近直角），卡片 8px，气泡 4/8px 不对称 |
| **阴影策略** | 极简——只有最轻微的 `shadow-sm` 用于卡片浮起；大部分元素靠背景色差区分层级 |
| **渐变策略** | 几乎不用——仅 header 栏和聊天气泡有极淡渐变；"扁平即高级"的微信设计哲学 |
| **动效原则** | **触觉反馈优先**——active 状态用 `opacity` 或 `bg` 变化而非 transform（移动端性能）；100ms 即时响应 |
| **签名元素** | ① 微信绿按钮 ② 聊天气泡不对称圆角 ③ 列表项左图标右箭头 ④ 红色未读角标 ⑤ 浅灰全局底色 |

---

## Signature Component

```html
<!-- WeChat Mini Program Style Page -->
<div style="max-width:414px;margin:0 auto;background:var(--color-bg);min-height:600px;">
  <!-- Nav bar -->
  <div style="
    background:var(--color-primary);padding:44px 16px 14px;
    display:flex;align-items:center;
  ">
    <span style="color:#FFF;font-size:17px;font-weight:600;">小程序</span>
  </div>

  <!-- Content area -->
  <div style="background:var(--color-surface);margin:12px 16px;border-radius:var(--radius-lg);">
    <!-- List items -->
    <div class="list-item-wechat">
      <div style="display:flex;align-items:center;gap:12px;">
        <span style="font-size:22px;">📦</span>
        <span style="font-size:15px;color:var(--color-text-primary);">我的订单</span>
      </div>
      <span style="color:var(--color-text-tertiary);font-size:13px;">›</span>
    </div>
    <div class="list-item-wechat">
      <div style="display:flex;align-items:center;gap:12px;">
        <span style="font-size:22px;">📍</span>
        <span style="font-size:15px;color:var(--color-text-primary);">收货地址</span>
      </div>
      <span style="color:var(--color-text-tertiary);font-size:13px;">›</span>
    </div>
    <div class="list-item-wechat">
      <div style="display:flex;align-items:center;gap:12px;">
        <span style="font-size:22px;">⭐</span>
        <span style="font-size:15px;color:var(--color-text-primary);">我的评价</span>
      </div>
      <span style="color:var(--color-text-tertiary);font-size:13px;">›</span>
    </div>
  </div>

  <!-- Action bar at bottom -->
  <div style="
    position:sticky;bottom:0;padding:12px 16px;
    background:var(--color-surface);border-top:1px solid var(--color-border-light);
  ">
    <button class="btn-wechat-primary" style="width:100%;">提交</button>
  </div>
</div>
```
