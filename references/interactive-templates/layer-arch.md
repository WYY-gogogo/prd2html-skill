# 架构/层级型交互模板

> 适用概念：系统分层、技术栈分层、数据分层、模块关系
> 交互模式：分层堆叠 + 深度视觉 + 层级高亮 + 层间协议标注

## 核心交互

- 自上而下分层堆叠，每层带**渐变背景 + 左侧彩色标识条**
- 点击某层展开详情（高度动画 + 内容淡入）
- **层间连接器**带 SVG 箭头指示数据流向
- 悬停时层卡片**轻微右移 + 左侧色条加宽**（深度暗示）
- 展开态：背景微变色 + 详情面板滑入
- 支持键盘导航（Tab/Shift+Tab 在层级间切换）

## HTML 结构

```html
<div class="interactive-module" data-module="MODULE_NAME">
  <div class="interactive-header">
    <div class="interactive-title">
      <span class="title-icon"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="12,2 22,8.5 22,15.5 12,22 2,15.5 2,8.5"/><line x1="12" y1="22" x2="12" y2="15.5"/><polyline points="22,8.5 12,15.5 2,8.5"/></svg></span>
      <span>交互式理解 → 架构标题</span>
    </div>
    <div class="interactive-toggle">▼</div>
  </div>
  <div class="interactive-content">
    <div class="arch-container">

      <!-- 第一层 -->
      <div class="arch-layer" data-layer="layer-1" style="--layer-color: #E879F9; --layer-glow: rgba(232,121,249,0.12);" tabindex="0" role="button" aria-expanded="false">
        <div class="layer-body">
          <div class="layer-header">
            <div class="layer-left">
              <span class="layer-color-bar"></span>
              <div class="layer-info">
                <span class="layer-name">展示层</span>
                <span class="layer-desc">用户可见界面</span>
              </div>
            </div>
            <span class="layer-tag">Frontend</span>
          </div>
          <div class="layer-detail">
            <p>层1详细说明：包含的组件、技术栈、职责范围。例如 React/Vue 前端框架、UI 组件库、状态管理方案等。</p>
            <div class="layer-tech-stack">
              <span class="tech-tag">React</span>
              <span class="tech-tag">TypeScript</span>
              <span class="tech-tag">Tailwind</span>
            </div>
          </div>
        </div>
      </div>

      <!-- 连接器 1→2 -->
      <div class="arch-connector" data-from="layer-1" data-to="layer-2">
        <svg width="100%" height="28" preserveAspectRatio="none">
          <defs>
            <linearGradient id="connGrad-MODULE-1" x1="0%" y1="0%" x2="0%" y2="100%">
              <stop offset="0%" stop-color="#E879F9" stop-opacity="0.6"/>
              <stop offset="100%" stop-color="#38BDF8" stop-opacity="0.6"/>
            </linearGradient>
          </defs>
          <line x1="50%" y1="0" x2="50%" y2="100%"
                stroke="url(#connGrad-MODULE-1)" stroke-width="2"
                stroke-dasharray="4,3"/>
          <!-- 下箭头 -->
          <polygon points="50%,20 46%,14 54%,14"
                   fill="#38BDF8" opacity="0.7" transform="translate(0,10)"/>
        </svg>
        <span class="connector-label">REST API / WebSocket / GraphQL</span>
      </div>

      <!-- 第二层 -->
      <div class="arch-layer" data-layer="layer-2" style="--layer-color: #38BDF8; --layer-glow: rgba(56,189,248,0.12);" tabindex="0" role="button" aria-expanded="false">
        <div class="layer-body">
          <div class="layer-header">
            <div class="layer-left">
              <span class="layer-color-bar"></span>
              <div class="layer-info">
                <span class="layer-name">业务逻辑层</span>
                <span class="layer-desc">核心业务处理</span>
              </div>
            </div>
            <span class="layer-tag">Backend</span>
          </div>
          <div class="layer-detail">
            <p>层2详细说明：服务端业务逻辑、领域模型、工作流引擎。负责请求处理、数据校验、业务规则执行。</p>
            <div class="layer-tech-stack">
              <span class="tech-tag">Node.js</span>
              <span class="tech-tag">PostgreSQL</span>
              <span class="tech-tag">Redis</span>
            </div>
          </div>
        </div>
      </div>

      <!-- 连接器 2→3 -->
      <div class="arch-connector" data-from="layer-2" data-to="layer-3">
        <svg width="100%" height="28" preserveAspectRatio="none">
          <defs>
            <linearGradient id="connGrad-MODULE-2" x1="0%" y1="0%" x2="0%" y2="100%">
              <stop offset="0%" stop-color="#38BDF8" stop-opacity="0.6"/>
              <stop offset="100%" stop-color="#22C55E" stop-opacity="0.6"/>
            </linearGradient>
          </defs>
          <line x1="50%" y1="0" x2="50%" y2="100%"
                stroke="url(#connGrad-MODULE-2)" stroke-width="2"
                stroke-dasharray="4,3"/>
          <polygon points="50%,20 46%,14 54%,14"
                   fill="#22C55E" opacity="0.7" transform="translate(0,10)"/>
        </svg>
        <span class="connector-label">SQL / ORM / Repository Pattern</span>
      </div>

      <!-- 第三层 -->
      <div class="arch-layer" data-layer="layer-3" style="--layer-color: #22C55E; --layer-glow: rgba(34,197,94,0.12);" tabindex="0" role="button" aria-expanded="false">
        <div class="layer-body">
          <div class="layer-header">
            <div class="layer-left">
              <span class="layer-color-bar"></span>
              <div class="layer-info">
                <span class="layer-name">数据层</span>
                <span class="layer-desc">持久化存储</span>
              </div>
            </div>
            <span class="layer-tag">Database</span>
          </div>
          <div class="layer-detail">
            <p>層3详细說明：数据库设计、缓存策略、数据备份与恢复机制。</p>
            <div class="layer-tech-stack">
              <span class="tech-tag">PostgreSQL</span>
              <span class="tech-tag">Redis</span>
              <span class="tech-tag">S3</span>
            </div>
          </div>
        </div>
      </div>

    </div>
  </div>
</div>
```

## JS 代码

```javascript
// ========== 展开/收起 ==========
document.querySelectorAll('.interactive-module').forEach(function(mod) {
  var header = mod.querySelector('.interactive-header');
  if (header) {
    header.addEventListener('click', function() {
      var content = mod.querySelector('.interactive-content');
      var toggle = mod.querySelector('.interactive-toggle');
      content.classList.toggle('active');
      if (toggle) toggle.textContent = content.classList.contains('active') ? '\u25B2' : '\u25BC';
    });
  }
});

// ========== 层级点击 & 键盘操作 ==========
document.querySelectorAll('.arch-layer').forEach(function(layer) {
  // 点击展开/收起
  layer.addEventListener('click', function(e) {
    if (e.target.closest('.tech-tag')) return; /* 防止点标签时触发 */
    toggleLayer(layer);
  });

  // 键盘支持
  layer.addEventListener('keydown', function(e) {
    if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); toggleLayer(layer); }
  });

  // 悬停效果 — 使用 outline 替代 box-shadow（SVG 安全）
  layer.addEventListener('mouseenter', function() {
    if (!layer.classList.contains('expanded')) {
      layer.style.outline = '2px solid ' + getComputedStyle(layer).getPropertyValue('--layer-color');
      layer.style.outlineOffset = '-1px';
    }
  });
  layer.addEventListener('mouseleave', function() {
    if (!layer.classList.contains('expanded')) { layer.style.outline = ''; layer.style.outlineOffset = ''; }
  });
});

function toggleLayer(layer) {
  var wasExpanded = layer.classList.contains('expanded');

  // 手风琴模式：收起其他已展开的层
  document.querySelectorAll('.arch-layer.expanded').forEach(function(l) { l.classList.remove('expanded'); l.setAttribute('aria-expanded', 'false'); });

  if (!wasExpanded) {
    layer.classList.add('expanded');
    layer.setAttribute('aria-expanded', 'true');
    // 聚焦到当前层（无障碍）
    layer.focus({ preventScroll: true });
  }
}
```

## CSS

```css
/* ========== 容器 & Header ========== */
.interactive-module {
  border: 1px solid var(--color-border, #e5e7eb);
  border-radius: var(--radius-lg, 12px); margin: 24px 0;
  background: var(--color-bg, #fff); overflow: hidden;
}
.interactive-header {
  display: flex; justify-content: space-between; align-items: center;
  padding: 16px 24px; cursor: pointer;
  background: linear-gradient(135deg, var(--color-surface, #f9fafb), #fff);
  transition: all 0.25s ease; border-bottom: 1px solid transparent;
}
.interactive-header:hover { background: linear-gradient(135deg, #f3f4f6, #fff); border-bottom-color: var(--color-border, #e5e7eb); }
.interactive-title { display: flex; align-items: center; gap: 8px; font-weight: 600; color: var(--color-text-primary, #111827); }
.title-icon { color: var(--color-primary, #38bdf8); display: flex; }
.interactive-toggle { transition: transform 0.35s cubic-bezier(0.4,0,0.2,1); color: var(--color-text-secondary, #6b7280); font-size: 0.75rem; }
.interactive-content { max-height: 0; overflow: hidden; transition: max-height 0.6s cubic-bezier(0.4,0,0.2,1); }
.interactive-content.active { max-height: 4000px; }

/* ========== 架构容器 ========== */
.arch-container { padding: 24px; display: flex; flex-direction: column; }

/* ========== 层级卡片 — 核心 ==========
   设计理念：每层像一张有深度的卡片，
   左侧色条提供色彩识别，悬停时有"被抽出"的物理感 */
.arch-layer {
  position: relative; cursor: pointer;
  border-radius: var(--radius-lg, 12px);
  background: linear-gradient(135deg, #fff, var(--color-surface, #f9fafb));
  transition: all 0.35s cubic-bezier(0.4,0,0.2,1);
  outline: none;
}
.layer-body { padding: 20px 24px; }

/* 左侧彩色标识条 */
.arch-layer .layer-color-bar {
  position: absolute; left: 0; top: 0; bottom: 0;
  width: 4px; border-radius: 4px 0 0 4px;
  background: var(--layer-color, #38bdf8);
  transition: width 0.3s ease;
}

/* 悬停 — 右移 + 色条变宽 */
.arch-layer:hover { transform: translateX(5px); box-shadow: -4px 4px 20px rgba(0,0,0,0.06), 0 2px 8px rgba(0,0,0,0.04); }
.arch-layer:hover .layer-color-bar { width: 6px; }

/* 展开态 — 背景着色 + 加重投影 */
.arch-layer.expanded {
  background: var(--layer-glow, rgba(56,189,248,0.05));
  transform: translateX(6px);
  box-shadow: -6px 6px 28px rgba(0,0,0,0.08);
}
.arch-layer.expanded .layer-color-bar { width: 6px; }

/* ========== 层内头部 ========== */
.layer-header { display: flex; justify-content: space-between; align-items: center; gap: 12px; }
.layer-left { display: flex; align-items: center; gap: 14px; padding-left: 8px; }
.layer-info { display: flex; flex-direction: column; gap: 2px; }
.layer-name { font-weight: 700; font-size: 1.05rem; color: var(--color-text-primary, #111827); }
.layer-desc { font-size: 0.78rem; color: var(--color-text-secondary, #9ca3af); }
.layer-tag {
  font-size: 0.72rem; font-weight: 600; padding: 3px 10px; border-radius: 9999px;
  background: var(--layer-color, #38bdf8); color: #fff;
  white-space: nowrap; letter-spacing: 0.02em;
  flex-shrink: 0;
}

/* ========== 层详情区 — 折叠/展开 ========== */
.layer-detail {
  max-height: 0; overflow: hidden;
  transition: max-height 0.45s cubic-bezier(0.4,0,0.2,1), opacity 0.3s ease;
  opacity: 0;
  margin-top: 0;
  padding-left: 22px;
}
.arch-layer.expanded .layer-detail {
  max-height: 300px; opacity: 1; margin-top: 16px;
  padding-top: 16px;
  border-top: 1px dashed var(--color-border, #e5e7eb);
}
.layer-detail p {
  font-size: 0.9rem; color: var(--color-text-secondary, #6b7280);
  line-height: 1.7; margin-bottom: 12px;
}

/* 技术栈标签 */
.layer-tech-stack { display: flex; flex-wrap: wrap; gap: 6px; }
.tech-tag {
  font-size: 0.75rem; padding: 3px 10px; border-radius: 6px;
  background: var(--color-bg, #fff); color: var(--color-text-secondary, #6b7280);
  border: 1px solid var(--color-border, #e5e7eb);
  transition: all 0.2s;
}
.tech-tag:hover { border-color: var(--layer-color, #38bdf8); color: var(--layer-color, #38bdf8); }

/* ========== 层间连接器 ==========
   SVG 渐变虚线 + 协议标签 */
.arch-connector {
  text-align: center; position: relative;
  padding: 4px 0; display: flex; flex-direction: column; align-items: center;
}
.arch-connector svg { width: 100%; height: 28px; overflow: visible; }

.connector-label {
  position: relative; z-index: 1;
  background: var(--color-bg, #fff); padding: 2px 14px;
  font-size: 0.72rem; color: var(--color-text-secondary, #94a3b8);
  border: 1px solid var(--color-border, #e5e7eb);
  border-radius: 9999px; white-space: nowrap;
  letter-spacing: 0.01em;
  transition: all 0.25s;
}
.connector-label:hover { color: var(--color-primary, #38bdf8); border-color: var(--color-primary, #38bdf8); }

/* ========== 无障碍 & 响应式 ========== */
@media (max-width: 768px) {
  .arch-container { padding: 16px; }
  .layer-body { padding: 16px; }
  .layer-tag { font-size: 0.68rem; padding: 2px 8px; }
}
@media (prefers-reduced-motion: reduce) {
  .arch-layer,.arch-layer:hover,.arch-layer.expanded{transition:none!important;transform:none!important}
  .layer-detail,.arch-layer.expanded .layer-detail{transition:none!important}
}
```
