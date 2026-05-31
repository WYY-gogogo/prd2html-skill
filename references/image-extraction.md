# PRD 图片提取策略

> 加载时机：Phase 0 + Phase 2.6
> 原则：架构图/流程图的本质是**结构信息**，截图会有边界偏差和分辨率问题。能用 SVG 复现的优先用 SVG，UI 截图/照片才用截图兜底。

---

## 提取策略：按内容类型分级（从高到低优先级）

### ⭐ 策略 P0：用户提供的原图 → 直接嵌入（最高优先级，不可跳过）

**执行时机：Step 2 用户询问之后**

某些视觉内容（UI 原型截图、产品渲染图、专属图表、照片）AI 无法精准复现，且截图提取极易失真。用户亲自提供的原图是唯一可信来源。

**用户操作流程：**
1. 在 PRD 同目录下创建 `images/` 文件夹
2. 按章节+内容命名：`{序号}_{章节名}.png`（如 `04_产品架构图.png`、`07_UI原型-首页.png`）
3. 告诉 Agent "已就绪"

**Agent 操作：**
```bash
# 检测 images/ 目录，读取所有图片文件
python -c "
import os, base64
img_dir = 'PRD_DIR/images'
if os.path.isdir(img_dir):
    files = sorted([f for f in os.listdir(img_dir) if f.lower().endswith(('.png','.jpg','.jpeg','.webp'))])
    for f in files:
        with open(os.path.join(img_dir, f), 'rb') as img:
            b64 = base64.b64encode(img.read()).decode()
            mime = 'image/png' if f.endswith('.png') else 'image/jpeg'
            print(f'USER_IMG:{f}:{mime}:{b64[:50]}...')
else:
    print('NO_USER_IMAGES')
"
```

**嵌入规则：**
- 从文件名提取章节序号，匹配对应 section
- `<img src="data:image/png;base64,..." alt="从文件名提取的描述">`
- 用户原图 = 唯一真理，不裁剪、不缩放、不转换
- `images/` 目录存在且非空 → 覆盖所有自动提取策略

### 🔴 策略 A：架构图 / 流程图 / 系统关系图 → SVG 精准复现（首选）

架构图、流程图、层级图等**结构化图表**，必须用 SVG 精确复现——不要截图。

**为什么 SVG 优于截图：**
- 截图边界可能偏斜（截多了含无关文字，截少了丢内容）
- SVG 与页面设计系统一致（色彩、字体、间距统一）
- SVG 文字可搜索、可访问、任意分辨率清晰
- 不存在"截错区域"的问题——结构信息直接转化为精确的几何元素

**执行流程：**
```
检测到架构图/流程图标注
  → 从 PRD 原文提取图表描述（层级关系、模块名、连接线方向）
  → 生成 SVG（方框+文字+连接线+箭头+图例）
  → 放置于对应 section 的标题下方（原文标注位置）
  → 所有文字必须与 PRD 原文一致，不允许编造
```

**SVG 生成规范：**
- 使用页面 CSS 变量（`--color-primary` 等）保持视觉一致性
- 方框：`<rect rx="6">` + 品牌色填充/描边
- 连接线：`<line>` 或 `<path>` + `stroke-dasharray` 虚线
- 箭头：`<polygon>` 或 `marker-end`
- 文字：`<text>` + 页面字体栈，确保可读字号（≥12px）
- 层级分组：`<g>` 按层级组织，便于后续样式调整
- 支持 `prefers-reduced-motion`：SVG 内动画在此模式下停止

**示例——架构三层模型 SVG：**
```svg
<svg viewBox="0 0 800 360" class="arch-diagram">
  <!-- Layer 1: 数据层 -->
  <rect x="50" y="20" width="700" height="80" rx="8" fill="var(--color-surface)" stroke="var(--color-primary)" stroke-width="2"/>
  <text x="400" y="65" text-anchor="middle" font-size="16" font-weight="700">数据采集层</text>
  <!-- Layer 2: 处理层 -->
  <rect x="50" y="140" width="700" height="80" rx="8" fill="var(--color-surface)" stroke="var(--color-accent)" stroke-width="2"/>
  <text x="400" y="185" text-anchor="middle" font-size="16" font-weight="700">AI 处理引擎</text>
  <!-- 连接箭头 -->
  <line x1="400" y1="100" x2="400" y2="135" stroke="var(--color-text-tertiary)" stroke-dasharray="6,4" marker-end="url(#arrow)"/>
  <!-- Layer 3: 应用层 -->
  <rect x="50" y="260" width="700" height="80" rx="8" fill="var(--color-surface)" stroke="var(--color-success)" stroke-width="2"/>
  <text x="400" y="305" text-anchor="middle" font-size="16" font-weight="700">多维表格应用</text>
  <line x1="400" y1="220" x2="400" y2="255" stroke="var(--color-text-tertiary)" stroke-dasharray="6,4" marker-end="url(#arrow)"/>
</svg>
```

### 🟡 策略 B：UI 截图 / 照片 / 不可复现的视觉 → 边界检测截图（兜底）

仅当图表是**照片级视觉内容**（UI 原型截图、设计稿、产品照片）且无法还原为结构化 SVG 时，使用截图。

流程遵循边界检测策略（文字锚点 + 矢量区域包围盒），详见下方。

---

## 内容完整性保证

> 🔴 图片处理完成后必须验证：PRD 原文中标注"图：XXX"的章节，HTML 中是否有对应的视觉内容（SVG 或 img）。缺少任何一处 = Phase 0 不合格。

**验证清单：**
1. 遍历 PRD 所有章节标题
2. 对每个含图表标注的章节，确认 HTML 中有对应的 `<svg>` 或 `<img>`
3. 统计遗漏数：遗漏 > 0 → 重做该章节的视觉内容

```python
# 找到"图：XXX"标注 → 在标注上下 400px 范围内搜索图片边界
import pdfplumber

for marker in find_image_markers(page):
    y_center = marker['y']
    search_top = max(0, y_center - 400)
    search_bottom = min(page.height, y_center + 400)
    
    # 在搜索区域内找到最近的图片
    candidates = []
    for img in page.images:
        if img['y0'] >= search_top and img['y1'] <= search_bottom:
            candidates.append(img)
    
    if candidates:
        # 精确裁剪到图片边界
        best = max(candidates, key=lambda i: (i['x1']-i['x0'])*(i['y1']-i['y0']))
        cropped = page.crop((best['x0'], best['y0'], best['x1'], best['y1']))
        yield cropped.to_image(resolution=300)
```

### 策略 2: 矢量区域边界检测

当 `page.images` 为空但页面布局显示有非文字密集区域时，检测矢量元素集群的包围盒：

```python
def detect_vector_image_region(page):
    """通过矢量元素密度检测图片区域边界"""
    rects = page.rects
    curves = [c for c in page.curves if ...]  # 过滤细小曲线
    
    if not rects and not curves:
        return None
    
    # 计算所有矢量元素的包围盒
    all_x = [r['x0'] for r in rects] + [r['x1'] for r in rects]
    all_y = [r['y0'] for r in rects] + [r['y1'] for r in rects]
    
    if not all_x:
        return None
    
    x0, x1 = min(all_x), max(all_x)
    y0, y1 = min(all_y), max(all_y)
    
    # 过滤过小区域（<100×100px 可能是图标/装饰）
    if (x1 - x0) < 100 or (y1 - y0) < 100:
        return None
    
    # 过滤文字密集区域（可能是表格）
    words_in_region = [w for w in page.extract_words() 
                       if x0 <= w['x0'] <= x1 and y0 <= w['top'] <= y1]
    if len(words_in_region) > 200:  # 文字太多 → 是表格
        return None
    
    return (x0, y0, x1, y1)
```

### 策略 3: pdf2image 区域截图（仅在确认有图时）

**只有**当策略 1/2 检测到明确的图片区域边界后，才用 `pdf2image` 按该区域截图：

```python
# ⚠️ 不是整页截图——按检测到的边界区域裁剪
if detected_region:  # 从策略 1 或 2 获取的边界
    x0, y0, x1, y1 = detected_region
    from pdf2image import convert_from_path
    full_page = convert_from_path(pdf_path, first_page=page_num, 
                                   last_page=page_num, dpi=300)[0]
    # 按边界裁剪
    cropped = full_page.crop((x0 * scale, y0 * scale, x1 * scale, y1 * scale))
    yield cropped
```

---

## 内容驱动判断：这张图值得截吗？

```
问：PRD 原文是否描述了需要视觉才能理解的内容？
   ├─ "产品架构图如下" → ✅ 必须提取
   ├─ "竞品对比矩阵"   → 可以，但不强求（表格已表达）
   ├─ "UI 交互原型"     → ✅ 必须提取
   ├─ "数据趋势图"       → ✅ 值得提取
   ├─ 纯文本段落无配图标注 → ❌ 跳过
   └─ 页面边框/装饰线    → ❌ 跳过（排除规则）
```

---

## 排除规则（不是图片）

| 条件 | 判断 |
|------|------|
| 区域 < 100×100px | 图标或装饰 |
| 矢量紧贴页面边缘（< 20px） | 页面边框 |
| 文字密度高（区域内 > 200 个单词）且矢量 < 10 | 表格或文本区 |
| 全区域 > 95% 空白 | 页面留白 |

---

## 图片内嵌到 HTML

- 所有图片转为 `data:image/png;base64,...`，确保单文件约束
- 图片按流式顺序分配到对应 section
- 图片容器：`max-width: 100%; height: auto`
- `alt` 属性来自 PRD 原文图注（如"图：XXX"）

---

## 缺失图片处理

如果 PRD 文字描述提到了图片（如"图：XXX架构图"）但找不到对应视觉内容：
1. 保留占位符：`<figure class="prd-image-placeholder"><figcaption>图：XXX（原始 PRD 中为占位符）</figcaption></figure>`
2. **不要截取不相关的区域来凑数**——宁可留空
3. 检查用户是否提供了截图目录

> 核心原则：按 PDF 阅读顺序（y 坐标）交错提取文字和图片，保留原始图文排列关系。

### Step 1：提取有序内容流

```python
import pdfplumber

with pdfplumber.open("file.pdf") as pdf:
    for page in pdf.pages:
        elements = []
        # 文字块（带坐标）
        for w in page.extract_words():
            elements.append({'type': 'text', 'y': w['top'], 'text': w['text']})
        # 图片（带坐标）
        for img in page.images:
            elements.append({'type': 'image', 'y': img['y0'],
                           'data': page.crop((img['x0'], img['y0'], img['x1'], img['y1'])).to_image()})
        # 按 y 坐标排序 → 保留原始阅读顺序
        elements.sort(key=lambda e: e['y'])
```

### Step 2：图片分配到最近的文字上下文

1. 找到前一个文字块（y 坐标最近的上方文字）
2. 找到后一个文字块（y 坐标最近的下方文字）
3. 将图片关联到前一个文字块所在的章节
4. 如果图片前方有"图：XXX"标注文字，提取为 alt 属性

### Step 3：HTML 中按顺序插入

```html
<figure class="prd-image">
  <img src="data:image/png;base64,..." alt="图：XX概念图" />
  <figcaption>XX概念图</figcaption>
</figure>
```

---

## 文字锚点法（首选策略）

> 关键：图片可能在标注的上方或下方，必须双向搜索。且需验证提取结果确实包含视觉内容。

```python
import re, pdfplumber

# Step 1: 扫描全文，找到所有"图："标注
image_markers = []  # [{text, page_num, y_position}]
with pdfplumber.open("file.pdf") as pdf:
    for page_num, page in enumerate(pdf.pages, 1):
        words = page.extract_words()
        for w in words:
            if re.match(r'^图[：:]', w['text']) or 'Figure' in w['text']:
                image_markers.append({
                    'text': w['text'],
                    'page': page_num,
                    'y': w['top']
                })

# Step 2: 对每个标注，双向搜索图片区域
for marker in image_markers:
    page = pdf.pages[marker['page'] - 1]
    y = marker['y']
    candidates = []  # 候选图片区域
    
    # 方向 A：标注上方（常见：图在上，caption 在下）
    for img in page.images:
        if img['y1'] <= y and (y - img['y1']) < 200:
            candidates.append(('above', img))
    
    # 方向 B：标注下方（常见：caption 在上，图在下）
    for img in page.images:
        if img['y0'] >= y and (img['y0'] - y) < 200:
            candidates.append(('below', img))
    
    # 方向 C：同页面大区域嵌入图片
    for img in page.images:
        w = img['x1'] - img['x0']
        h = img['y1'] - img['y0']
        if w > 200 and h > 100:
            candidates.append(('large', img))
    
    # Step 3: 选择最佳候选（优先紧贴标注，其次面积最大）
    if candidates:
        best = max(candidates, key=lambda c: 
            (c[1]['x1']-c[1]['x0']) * (c[1]['y1']-c[1]['y0']))
        direction, img = best
        crop_box = (img['x0'], img['y0'], img['x1'], img['y1'])
        cropped = page.crop(crop_box)
        extracted_img = cropped.to_image(resolution=300)
    
    # Step 4: 无嵌入图片时，检查矢量区域（上下各 300px）
    for search_range in [(max(0, y-300), y), (y, min(page.height, y+300))]:
        top, bottom = search_range
        vectors = [r for r in page.rects if top <= r['top'] <= bottom]
        if len(vectors) > 10:
            pass  # 截图该区域
    
    # Step 5: 验证提取结果
    # 如果提取区域 > 90% 空白 → 可能错误
    # 如果只有文字无图形 → 可能截到了表格
    # 此时标记为"需人工确认"
```

---

## 识别真正图片 vs 排版元素

按优先级：
1. **文字锚点法（首选）**：扫描"图："/"Figure:"/"图示：" → 定位 → 截取
2. **嵌入图片法**：`page.images`（已验证可靠）
3. **大区域矢量法（最后手段）**：仅当 >50 个曲线/矩形且文字少时

### 排除规则（不是图片）

| 条件 | 判断 |
|------|------|
| 矩形 < 5 且曲线 < 5 | 排版元素 |
| 矢量区域 < 100×100px | 图标或装饰 |
| 矢量紧贴页面边缘（< 20px） | 页面边框 |
| 文字密度高（>500 单词）且矢量少 | 表格或列表 |

---

## 缺失图片处理

PRD 提到"图：XXX"但找不到对应视觉内容时：
1. 保留占位符：`<figure class="prd-image-placeholder"><figcaption>图：XXX（原始 PRD 中为占位符）</figcaption></figure>`
2. **不要截取不相关的区域来凑数**——宁可留空
3. 检查用户是否提供了截图目录
