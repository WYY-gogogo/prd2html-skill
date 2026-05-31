# 分类型交互模板

> 适用概念：多类别展示、用户画像、功能模块分类、条件分支（如按阈值分三档）
> 交互模式：卡片网格 + 动态筛选/高亮 + 交错入场动画 + 详情面板

## 核心交互

- 顶部**药丸标签栏**，点击切换类别（带滑动指示器）
- 卡片网格**动态过滤**——隐藏时缩小淡出，显示时放大淡入（交错延迟）
- 选中卡片**玻璃拟态效果** + 详情面板内容过渡
- 卡片悬停时**轻微上浮 + 边框发光**
- 空状态提示（某类别无卡片时）
- 支持触屏手势友好

## HTML 结构

```html
<div class="interactive-module" data-module="MODULE_NAME">
  <div class="interactive-header">
    <div class="interactive-title">
      <span class="title-icon"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg></span>
      <span>交互式理解 → 分类标题</span>
    </div>
    <div class="interactive-toggle">▼</div>
  </div>
  <div class="interactive-content">
    <!-- 筛选标签栏 -->
    <div class="filter-bar">
      <div class="filter-tags-wrapper">
        <button class="filter-tag active" data-filter="all"><span class="tag-text">全部</span><span class="tag-count">9</span></button>
        <button class="filter-tag" data-filter="category-a"><span class="tag-text">类别 A</span><span class="tag-count">3</span></button>
        <button class="filter-tag" data-filter="category-b"><span class="tag-text">类别 B</span><span class="tag-count">4</span></button>
        <button class="filter-tag" data-filter="category-c"><span class="tag-text">类别 C</span><span class="tag-count">2</span></button>
        <!-- 滑动指示器 -->
        <div class="filter-indicator"></div>
      </div>
    </div>

    <!-- 卡片网格 -->
    <div class="card-grid">
      <div class="filter-card" data-category="category-a" style="--card-accent: #8b5cf6;">
        <div class="card-icon-wrap" style="background: linear-gradient(135deg, #ede9fe, #ddd6fe);">
          <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#7c3aed" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
        </div>
        <h4 class="card-title">卡片 1 标题</h4>
        <p class="card-desc">卡片描述文字，简要说明该分类下的核心特征。</p>
        <div class="card-meta"><span class="meta-tag">标签信息</span></div>
      </div>

      <div class="filter-card" data-category="category-a" style="--card-accent: #8b5cf6;">
        <div class="card-icon-wrap" style="background: linear-gradient(135deg, #ede9fe, #ddd6fe);">
          <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#7c3aed" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
        </div>
        <h4 class="card-title">卡片 2 标题</h4>
        <p class="card-desc">第二张卡片的描述。</p>
        <div class="card-meta"><span class="meta-tag">标签B</span></div>
      </div>

      <div class="filter-card" data-category="category-b" style="--card-accent: #06b6d4;">
        <div class="card-icon-wrap" style="background: linear-gradient(135deg, #cffafe, #a5f3fc);">
          <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#0891b2" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="22,12 18,12 15,21 9,3 6,12 2,12"/></svg>
        </div>
        <h4 class="card-title">卡片 3 标题</h4>
        <p class="card-desc">属于类别B的卡片。</p>
        <div class="card-meta"><span class="meta-tag">数据</span></div>
      </div>

      <!-- 更多卡片... -->
    </div>

    <!-- 详情面板 -->
    <div class="filter-detail" id="MODULE_NAME-detail">
      <div class="detail-content">
        <div class="empty-hint">
          <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
          <p>选择一张卡片查看详情</p>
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

// ========== 筛选标签切换 + 滑动指示器 ==========
document.querySelectorAll('.filter-bar').forEach(function(bar) {
  var wrapper = bar.querySelector('.filter-tags-wrapper');
  var indicator = bar.querySelector('.filter-indicator');

  // 初始化指示器位置
  updateIndicator(bar.querySelector('.filter-tag.active'));

  bar.querySelectorAll('.filter-tag').forEach(function(tag) {
    tag.addEventListener('click', function() {
      var wasActive = this.classList.contains('active');
      if (wasActive) return;

      bar.querySelectorAll('.filter-tag').forEach(function(t) { t.classList.remove('active'); });
      this.classList.add('active');

      // 移动滑动指示器
      updateIndicator(this);

      // 执行筛选
      var filter = this.dataset.filter;
      var grid = bar.nextElementSibling;
      if (!grid) return;

      var cards = grid.querySelectorAll('.filter-card');
      var visibleCount = 0;

      cards.forEach(function(card, idx) {
        var matches = filter === 'all' || card.dataset.category === filter;

        if (matches) {
          /* 显示：先重置，再带延迟交错入场 */
          card.style.display = '';
          card.classList.remove('card-out');
          setTimeout(function() {
            card.classList.add('card-in');
          }, visibleCount * 80);
          visibleCount++;
        } else {
          /* 隐藏：缩小淡出 */
          card.classList.remove('card-in'); card.classList.add('card-out');
          setTimeout(function() { card.style.display = 'none'; }, 280);
        }
      });
    });
  });

  function updateIndicator(activeTag) {
    if (!indicator || !activeTag || !wrapper) return;
    indicator.style.width = activeTag.offsetWidth + 'px';
    indicator.style.left = (activeTag.offsetLeft - wrapper.offsetLeft) + 'px';
  }
});

// ========== 卡片点击 — 选中 + 详情面板 ==========
document.querySelectorAll('.filter-card').forEach(function(card) {
  card.addEventListener('click', function() {
    var wasActive = card.classList.contains('selected');

    // 取消其他选中
    document.querySelectorAll('.filter-card.selected').forEach(function(c) { c.classList.remove('selected'); });

    if (!wasActive) {
      card.classList.add('selected');

      // 更新详情面板
      var detailPanel = card.closest('.interactive-content').querySelector('.detail-content');
      if (detailPanel) {
        var title = card.querySelector('.card-title');
        var desc = card.querySelector('.card-desc');
        var meta = card.querySelector('.meta-tag');

        detailPanel.innerHTML =
          '<div class="detail-enter">' +
            '<h4>' + (title ? title.textContent : '') + '</h4>' +
            '<p>' + (desc ? desc.textContent : '') + '</p>' +
            (meta ? '<div class="detail-meta"><span class="meta-tag">' + meta.textContent + '</span></div>' : '') +
          '</div>';
      }
    } else {
      /* 取消选中 → 恢复空状态 */
      var detailPanel = card.closest('.interactive-content').querySelector('.detail-content');
      if (detailPanel) {
        detailPanel.innerHTML =
          '<div class="empty-hint">' +
            '<svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="1.5"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>' +
            '<p>\u9009\u62E9\u4E00\u5F20\u5361\u7247\u67E5\u770B\u8BE6\u60C5</p>' +
          '</div>';
      }
    }
  });
});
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
.interactive-content.active { max-height: 5000px; }

/* ========== 筛选标签栏 ========== */
.filter-bar { margin-bottom: 20px; }
.filter-tags-wrapper {
  display: inline-flex; gap: 6px; padding: 4px;
  background: var(--color-surface, #f9fafb);
  border-radius: 9999px; position: relative;
}

/* 滑动背景指示器 */
.filter-indicator {
  position: absolute; top: 4px; height: calc(100% - 8px);
  background: var(--color-primary, #38bdf8); border-radius: 9999px;
  transition: all 0.35s cubic-bezier(0.4,0,0.2,1);
  z-index: 0;
}

/* 标签按钮 */
.filter-tag {
  position: relative; z-index: 1;
  display: flex; align-items: center; gap: 6px;
  padding: 8px 16px; border-radius: 9999px;
  border: none; background: transparent;
  color: var(--color-text-secondary, #6b7280); cursor: pointer;
  font-size: 0.84rem; font-weight: 500; transition: color 0.25s; outline: none;
  white-space: nowrap;
}
.filter-tag .tag-count {
  font-size: 0.68rem; padding: 1px 6px; border-radius: 9999px;
  background: var(--color-border, #e5e7eb); line-height: 1.2;
  transition: all 0.25s;
}
.filter-tag.active { color: #fff; }
.filter-tag.active .tag-count { background: rgba(255,255,255,0.25); color: #fff; }
.filter-tag:hover:not(.active) { color: var(--color-text-primary, #111827); }

/* ========== 卡片网格 ========== */
.card-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
  gap: 16px; min-height: 120px;
}

/* 卡片基础样式 */
.filter-card {
  background: var(--color-surface, #f9fafb);
  border: 1.5px solid transparent;
  border-radius: var(--radius-lg, 12px);
  padding: 20px; cursor: pointer;
  transition: all 0.35s cubic-bezier(0.4,0,0.2,1);
  position: relative; overflow: hidden;
}

/* 入场/退场动画 */
.filter-card.card-in { animation: cardEnter 0.4s cubic-bezier(0.34,1.56,0.64,1) forwards; }
.filter-card.card-out { animation: cardExit 0.28s ease forwards; }
@keyframes cardEnter {
  from { opacity: 0; transform: scale(0.92) translateY(12px); }
  to   { opacity: 1; transform: scale(1) translateY(0); }
}
@keyframes cardExit {
  from { opacity: 1; transform: scale(1); }
  to   { opacity: 0; transform: scale(0.93) translateY(-8px); }
}

/* 悬停态 */
.filter-card:hover {
  transform: translateY(-4px);
  border-color: var(--card-accent, #38bdf8);
  box-shadow: 0 8px 30px rgba(0,0,0,0.08), 0 0 0 1px rgba(56,189,248,0.06);
}

/* 选中态 — 玻璃拟态 */
.filter-card.selected {
  border-color: var(--card-accent, #38bdf8);
  background: linear-gradient(135deg,
    rgba(255,255,255,0.95),
    color-mix(in srgb, var(--card-accent, #38bdf8), white 90%)
  );
  box-shadow:
    0 0 0 3px rgba(56,189,248,0.12),
    0 8px 30px rgba(0,0,0,0.06),
    inset 0 1px 0 rgba(255,255,255,0.6);
}

/* ========== 图标区（替代 emoji）========== */
.card-icon-wrap {
  width: 48px; height: 48px; border-radius: 12px;
  display: flex; align-items: center; justify-content: center;
  margin-bottom: 14px; flex-shrink: 0;
}

/* 文本区 */
.card-title { font-weight: 700; margin-bottom: 6px; font-size: 0.95rem; color: var(--color-text-primary, #111827); }
.card-desc { font-size: 0.83rem; color: var(--color-text-secondary, #6b7280); line-height: 1.55; margin-bottom: 10px; }
.card-meta { margin-top: auto; }
.meta-tag {
  font-size: 0.72rem; padding: 2px 10px; border-radius: 9999px;
  background: var(--color-bg, #fff); color: var(--card-accent, #38bdf8);
  border: 1px solid rgba(139,92,246,0.15); font-weight: 500;
}

/* ========== 详情面板 ========== */
.filter-detail {
  margin-top: 20px; padding: 20px;
  background: linear-gradient(135deg, #fafbfc, #f1f5f9);
  border-radius: var(--radius-lg, 12px);
  border: 1px solid var(--color-border, #e5e7eb);
  min-height: 80px;
}
.detail-enter { animation: detailSlideIn 0.35s ease; }
@keyframes detailSlideIn {
  from { opacity: 0; transform: translateY(8px); }
  to   { opacity: 1; transform: translateY(0); }
}

.detail-enter h4 { margin-bottom: 8px; color: var(--color-text-primary, #111827); font-size: 1rem; }
.detail-enter p { color: var(--color-text-secondary, #6b7280); line-height: 1.6; font-size: 0.88rem; }
.detail-meta { margin-top: 10px; }

.empty-hint { text-align: center; padding: 16px; color: #94a3b8; }
.empty-hint p { margin-top: 8px; font-size: 0.85rem; }
.empty-hint svg { opacity: 0.5; }

/* ========== 响应式 ========== */
@media (max-width: 768px) { .card-grid { grid-template-columns: 1fr 1fr; } .filter-tags-wrapper { flex-wrap: wrap; } }
@media (max-width: 480px) { .card-grid { grid-template-columns: 1fr; } }

/* 无障碍 */
@media (prefers-reduced-motion: reduce) {
  .filter-card.card-in,.filter-card.card-out,.detail-enter{animation:none!important;transition:none!important}
  .filter-card,.filter-indicator,.filter-tag{transition:none!important}
  .filter-card{opacity:1;transform:none}
}
```
