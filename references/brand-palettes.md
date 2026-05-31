# 品牌色板参考

> 加载时机：Phase 1（调性发现）
> 原则：PRD 中几乎不会写明品牌色号。识别品牌名后，**必须通过网络搜索自行分析品牌色调、色系和设计语言**。

---

## 品牌识别流程

```
PRD文本扫描 → 匹配品牌名 → WebSearch 品牌VI/官网 → 分析提取色板+设计语言 → 覆盖 :root
```

### Step 1: 检测品牌名

扫描 PRD 标题、元数据、正文中的品牌名。使用下方关键词表做初始匹配，但**品牌名可以不在表中**——Agent 应自行识别 PRD 中频繁出现、带有商业属性的专有名词。

```python
BRAND_KEYWORDS = {
    "champion": ["champion", "冠军"],
    "mihoyo": ["米哈游", "mihoyo", "幻造"],
    "tencent": ["腾讯", "tencent", "微信", "wechat"],
    "douyin": ["抖音", "douyin", "tiktok"],
    "tesla": ["特斯拉", "tesla"],
    "nio": ["蔚来", "nio"],
    "starbucks": ["星巴克", "starbucks"],
    "yuyuan": ["豫园", "yuyuan"],
    "disney": ["迪士尼", "disney"],
    "nike": ["nike", "耐克"],
    "adidas": ["adidas", "阿迪达斯"],
}
```

### Step 2: 网络搜索品牌视觉 (MUST)

**匹配到品牌名后，必须执行网络搜索**，不要依赖下方静态色板表（那是上次搜索结果的缓存，可能已过时）。

搜索关键词模板：
```
"{品牌名} brand color palette"
"{品牌名} 品牌色 hex"
"{品牌名} brand design guidelines"
"{品牌名} official website design"
"{品牌名} logo color"
```

搜索后必须提取：
1. **Primary 色**（十六进制）——品牌最标志性的颜色
2. **Secondary/Accent 色**（1-2 个十六进制）——辅助色
3. **背景偏好**（深色/浅色/中性）
4. **设计语言关键词**（如 "brutalist", "minimal", "bold typography", "gradient-heavy"）
5. **字体偏好**（如有明确品牌字体）
6. **特殊视觉元素**（如 Nike 的 Swoosh 曲线、Starbucks 的圆形徽章、Champion 的大 C logo）

### Step 3: 应用品牌色

```
品牌 Primary  → --color-primary, --color-primary-hover, --color-primary-glow
品牌 Secondary → --color-accent（或 --color-secondary）
Hero Gradient  → 从品牌色自动生成: linear-gradient(135deg, secondary 0%, primary 100%)
```

**色彩策略遵守原则**：
- 品牌深色主色 → 页面用深色背景（如 Nike 纯黑底 + 白字，Linear 暗色霓虹）
- 品牌亮色主色 → 页面用浅色背景，主色仅用于 CTA/点缀（如 Champion 白底 + 红按钮）
- 品牌多色 → 第三色用于交互高亮和 SVG 光晕

---

## 静态色板库（缓存 / 兜底）

> ⚠️ 以下为**上次搜索结果的缓存**。使用时必须标注 "from cache, verify if possible"。如果 WebSearch 成功取到更新的色号，用它覆盖缓存。

### 服装/运动

| 品牌 | Primary | Secondary | 背景 | 特征 |
|------|---------|-----------|------|------|
| Champion | `#E31E24` | `#1B2A4A` (navy) | white | bold collegiate, big C logo, vintage athletic |
| Nike | `#111111` | `#EA7E21` (orange) | black/white | swoosh curve, bold sans, high contrast |
| Adidas | `#000000` | `#FFFFFF`, three-stripe blue | white | 3-stripe motif, geometric, athletic |

### 科技/游戏

| 品牌 | Primary | Secondary | 背景 | 特征 |
|------|---------|-----------|------|------|
| 米哈游/miHoYo | `#5B5FEE` | `#FF6BB5` (pink) | dark | anime-inspired, gradient-heavy, celestial motifs |
| 腾讯 | `#07C160` | `#576B95` | light gray | flat design, mobile-first, rounded |
| 抖音 | `#010101` | `#FE2C55` (red), `#25F4EE` (cyan) | black/white | high energy, neon, short-video UI patterns |

### 汽车

| 品牌 | Primary | Secondary | 背景 | 特征 |
|------|---------|-----------|------|------|
| Tesla | `#E82127` | `#000000` | white/black | minimal, product-hero, high-contrast |
| NIO | `#0077FF` | `#000000` | white/dark | premium, clean, aspirational |

### 餐饮

| 品牌 | Primary | Secondary | 背景 | 特征 |
|------|---------|-----------|------|------|
| Starbucks | `#00704A` | `#FFFFFF`, `#27251F` | white/cream | circular logo, warm earthy tones |

### 文旅

| 品牌 | Primary | Secondary | 背景 | 特征 |
|------|---------|-----------|------|------|
| 豫园 | `#8B0000` (朱红) | `#DAA520` (gold) | warm cream | traditional Chinese, ornate details |

---

## 设计语言覆盖规则

品牌的设计语言不只影响色彩——还可能影响以下 token：

| 品牌特征 | Skill token 覆盖 |
|---------|-----------------|
| 深色/浅色偏好 | `--color-bg` / `--color-surface` |
| 品牌字体（如 Nike Futura, Geist for Vercel） | `--font-heading` |
| 圆角策略（极锐 vs 极圆） | `--radius` / `--radius-lg` |
| 阴影风格（硬投影 vs 发光） | `--shadow-*` 替换为品牌风格 |

---

## 无品牌 PRD

如果 PRD 不涉及已知品牌（内部项目/新品牌/通用方案）→ 正常走 Q1-Q3 决策树，跳过品牌检测步骤。**不要强行搜索不存在的品牌。**
