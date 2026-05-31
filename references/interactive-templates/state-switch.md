# 状态切换型交互模板

> 适用概念：多状态枚举、网络适配（强网/弱网/断网）、模式切换、环境切换
> 交互模式：状态卡片 + 指示环动画 + 预览面板滑动过渡 + 功能状态矩阵

## 核心交互

- 多个状态卡片并排，点击**切换当前激活态**
- 激活态带**顶部指示条 + 外发光环**
- 右侧预览面板**内容滑入过渡**（非硬切）
- 状态间用细线连接，暗示"同一系统的不同模式"
- 功能列表用语义色标注可用/降级/不可用
- 支持键盘左右箭头切换
- 移动端自动垂直堆叠

## HTML 结构

```html
<div class="interactive-module" data-module="MODULE_NAME">
  <div class="interactive-header">
    <div class="interactive-title">
      <span class="title-icon"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2v4m0 12v4M4.93 4.93l2.83 2.83m8.48 8.48l2.83 2.83M2 12h4m12 0h4M4.93 19.07l2.83-2.83m8.48-8.48l2.83-2.83"/></svg></span>
      <span>交互式理解 → 状态切换标题</span>
    </div>
    <div class="interactive-toggle">▼</div>
  </div>
  <div class="interactive-content">
    <!-- 状态选择器 -->
    <div class="state-switcher">
      <!-- 连接线 -->
      <div class="state-connector"></div>

      <div class="state-card active" data-state="state-a">
        <div class="state-indicator-ring"></div>
        <div class="state-icon-wrap success">
          <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#22c55e" stroke-width="2.5" stroke-linecap="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22,4 12,14.01 9,11.01"/></svg>
        </div>
        <div class="state-label">状态 A</div>
        <div class="state-subtitle">全功能可用</div>
        <div class="state-top-bar"></div>
      </div>

      <div class="state-card" data-state="state-b">
        <div class="state-indicator-ring"></div>
        <div class="state-icon-wrap warning">
          <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#f59e0b" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
        </div>
        <div class="state-label">状态 B</div>
        <div class="state-subtitle">部分功能降级</div>
        <div class="state-top-bar"></div>
      </div>

      <div class="state-card" data-state="state-c">
        <div class="state-indicator-ring"></div>
        <div class="state-icon-wrap danger">
          <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#ef4444" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
        </div>
        <div class="state-label">状态 C</div>
        <div class="state-subtitle">离线 / 不可用</div>
        <div class="state-top-bar"></div>
      </div>
    </div>

    <!-- 预览面板 -->
    <div class="state-preview">
      <div class="preview-panel active" data-preview="state-a">
        <div class="preview-header">
          <h4>状态 A — 全功能可用</h4>
          <span class="status-badge status-ok">正常</span>
        </div>
        <ul class="feature-list">
          <li class="feature-available">
            <span class="feature-icon">&#9989;</span>
            <span>数据同步实时推送</span>
            <span class="feature-status-tag ok">在线</span>
          </li>
          <li class="feature-available">
            <span class="feature-icon">&#9989;</span>
            <span>离线缓存已就绪</span>
            <span class="feature-status-tag ok">可用</span>
          </li>
          <li class="feature-available">
            <span class="feature-icon">&#9989;</span>
            <span>所有 API 端点可达</span>
            <span class="feature-status-tag ok">200ms</span>
          </li>
        </ul>
      </div>

      <div class="preview-panel" data-preview="state-b">
        <div class="preview-header">
          <h4>状态 B — 弱网络适配</h4>
          <span class="status-badge status-warn">降级中</span>
        </div>
        <ul class="feature-list">
          <li class="feature-available">
            <span class="feature-icon">&#9989;</span>
            <span>基础数据读写</span>
            <span class="feature-status-tag ok">可用</span>
          </li>
          <li class="feature-limited">
            <span class="feature-icon">&#9888;&#65039;</span>
            <span>实时同步 → 轮询模式</span>
            <span class="feature-status-tag warn">30s 间隔</span>
          </li>
          <li class="feature-unavailable">
            <span class="feature-icon">&#10060;</span>
            <span>大文件上传</span>
            <span class="feature-status-tag err">暂停</span>
          </li>
        </ul>
      </div>

      <div class="preview-panel" data-preview="state-c">
        <div class="preview-header">
          <h4>状态 C — 断网/离线</h4>
          <span class="status-badge status-err">离线</span>
        </div>
        <ul class="feature-list">
          <li class="feature-limited">
            <span class="feature-icon">&#9888;&#65039;</span>
            <span>本地缓存读取</span>
            <span class="feature-status-tag warn">仅缓存</span>
          </li>
          <li class="feature-unavailable">
            <span class="feature-icon">&#10060;</span>
            <span>远程数据请求</span>
            <span class="feature-status-tag err">不可达</span>
          </li>
          <li class="feature-unavailable">
            <span class="feature-icon">&#10060;</span>
            <span>推送通知接收</span>
            <span class="feature-status-tag err">断开</span>
          </li>
        </ul>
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

// ========== 状态切换 ==========
document.querySelectorAll('.state-switcher').forEach(function(switcher) {
  var cards = switcher.querySelectorAll('.state-card');
  var content = switcher.closest('.interactive-content');
  if (!content) return;
  var panels = content.querySelectorAll('.preview-panel');

  cards.forEach(function(card) {
    card.addEventListener('click', function() {
      var state = card.dataset.state;
      var direction = getSwitchDirection(cards, card);

      // 切换卡片的 active 态
      cards.forEach(function(c) { c.classList.remove('active'); });
      card.classList.add('active');

      // 预览面板内容切换
      panels.forEach(function(panel) {
        var isTarget = panel.dataset.preview === state;
        if (isTarget && !panel.classList.contains('active')) {
          /* 进入动画 */
          panel.classList.add('active');
          panel.style.animation = 'panelSlideIn ' + (direction === 'right' ? '0.35s' : '0.35s') + ' ease forwards';
        } else if (!isTarget && panel.classList.contains('active')) {
          /* 退出动画 */
          panel.style.animation = 'panelSlideOut 0.25s ease forwards';
          setTimeout(function() {
            panel.classList.remove('active'); panel.style.animation = '';
          }, 250);
        }
      });
    });
  });

  // 键盘左右箭头切换
  document.addEventListener('keydown', function(e) {
    if (!content || !content.classList.contains('active')) return;
    var currentIdx = Array.from(cards).findIndex(function(c) { return c.classList.contains('active'); });
    if (e.key === 'ArrowRight' && currentIdx < cards.length - 1) { e.preventDefault(); cards[currentIdx + 1].click(); }
    else if (e.key === 'ArrowLeft' && currentIdx > 0) { e.preventDefault(); cards[currentIdx - 1].click(); }
  });

  function getSwitchDirection(allCards, targetCard) {
    var currentIdx = Array.from(allCards).findIndex(function(c) { return c.classList.contains('active'); });
    var targetIdx = Array.from(allCards).indexOf(targetCard);
    return targetIdx > currentIdx ? 'left' : 'right'; /* 面板从左或右进入 */
  }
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
.interactive-content.active { max-height: 4000px; }

/* ========== 状态选择器 ========== */
.state-switcher {
  display: flex; align-items: stretch; gap: 16px; margin-bottom: 24px;
  position: relative; padding: 20px 16px;
}

/* 卡片间连接线 */
.state-connector {
  position: absolute; top: 50%; left: 40px; right: 40px; z-index: 0;
  height: 2px; background: var(--color-border, #e5e7eb);
}
/* 渐变连接效果 */
.state-connector::after {
  content: ''; position: absolute; top: -3px; left: 0; right: 0; bottom: -3px;
  background: linear-gradient(90deg,
    rgba(34,197,94,0.15), rgba(245,158,11,0.15), rgba(239,68,68,0.15));
  filter: blur(4px);
}

/* ========== 状态卡片 ========== */
.state-card {
  flex: 1; position: relative; z-index: 1;
  padding: 20px 14px 16px; text-align: center;
  background: var(--color-surface, #f9fafb);
  border: 2px solid transparent;
  border-radius: var(--radius-lg, 12px);
  cursor: pointer; transition: all 0.35s cubic-bezier(0.4,0,0.2,1);
}

/* 顶部指示条 — 激活时显示 */
.state-top-bar {
  position: absolute; top: 0; left: 20%; right: 20%; height: 3px;
  border-radius: 0 0 2px 2px;
  transition: all 0.35s ease;
}

/* 指示环 — 脉冲光环 */
.state-indicator-ring {
  position: absolute; inset: -3px;
  border-radius: calc(var(--radius-lg, 12px) + 3px);
  pointer-events: none; opacity: 0;
  transition: opacity 0.35s;
}

/* 悬停态 */
.state-card:hover {
  transform: translateY(-3px);
  border-color: var(--color-border, #d1d5db);
}

/* 激活态 */
.state-card.active {
  border-color: var(--color-primary, #38bdf8);
  background: linear-gradient(180deg, #fff, rgba(56,189,248,0.04));
}
.state-card.active .state-top-bar {
  background: var(--color-primary, #38bdf8);
  left: 10%; right: 10%;
}
.state-card.active .state-indicator-ring {
  opacity: 1;
  outline: 2px solid rgba(56,189,248,0.2);
  animation: stateRingPulse 2s ease-in-out infinite;
}
@keyframes stateRingPulse {
  0%, 100% { outline-offset: 0; outline-color: rgba(56,189,248,0.2); }
  50% { outline-offset: 4px; outline-color: rgba(56,189,248,0.05); }
}

/* 图标容器 */
.state-icon-wrap {
  width: 52px; height: 52px; margin: 0 auto 12px;
  border-radius: 14px; display: flex; align-items: center; justify-content: center;
  transition: transform 0.3s;
}
.state-icon-wrap.success { background: linear-gradient(135deg, #dcfce7, #bbf7d0); }
.state-icon-wrap.warning { background: linear-gradient(135deg, #fef3c7, #fde68a); }
.state-icon-wrap.danger { background: linear-gradient(135deg, #fee2e2, #fecaca); }

.state-card.active .state-icon-wrap { transform: scale(1.08); }

.state-label { font-weight: 700; font-size: 0.95rem; margin-bottom: 4px; color: var(--color-text-primary, #111827); }
.state-subtitle { font-size: 0.78rem; color: var(--color-text-secondary, #9ca3af); }

/* ========== 预览面板 ========== */
.state-preview {
  background: var(--color-surface, #f9fafb);
  border-radius: var(--radius-lg, 12px);
  padding: 24px; border: 1px solid var(--color-border, #e5e7eb);
  position: relative; min-height: 160px;
}

.preview-panel { display: none; }
.preview-panel.active { display: block; animation: panelSlideIn 0.35s ease-out; }

@keyframes panelSlideIn {
  from { opacity: 0; transform: translateX(12px); }
  to   { opacity: 1; transform: translateX(0); }
}
@keyframes panelSlideOut {
  from { opacity: 1; transform: translateX(0); }
  to   { opacity: 0; transform: translateX(-12px); }
}

.preview-header {
  display: flex; justify-content: space-between; align-items: center;
  margin-bottom: 16px; padding-bottom: 12px; border-bottom: 1px solid var(--color-border, #e5e7eb);
}
.preview-header h4 { margin: 0; font-size: 1rem; color: var(--color-text-primary, #111827); }

/* 状态徽章 */
.status-badge {
  font-size: 0.72rem; font-weight: 600; padding: 3px 10px; border-radius: 9999px; letter-spacing: 0.02em;
}
.status-badge.status-ok   { color: #166534; background: #dcfce7; }
.status-badge.status-warn  { color: #92400e; background: #fef3c7; }
.status-badge.status-err   { color: #991b1b; background: #fee2e2; }

/* ========== 功能列表 ========== */
.feature-list { list-style: none; padding: 0; margin: 0; }
.feature-list li {
  display: flex; align-items: center; gap: 10px;
  padding: 10px 0; border-bottom: 1px dashed var(--color-border, #e5e7eb);
  font-size: 0.88rem; transition: all 0.2s;
}
.feature-list li:last-child { border-bottom: none; }

.feature-icon { font-size: 1rem; flex-shrink: 0; width: 22px; text-align: center; }
.feature-list li span:nth-child(2) { flex: 1; color: var(--color-text-primary, #374151); }
.feature-available span:nth-child(2) { color: var(--color-text-primary, #111827); }
.feature-limited span:nth-child(2)     { color: #92400e; }
.feature-unavailable span:nth-child(2){ color: #991b1b; opacity: 0.65; }

/* 功能状态标签 */
.feature-status-tag {
  font-size: 0.68rem; font-weight: 600; padding: 2px 8px; border-radius: 9999px;
  white-space: nowrap;
}
.feature-status-tag.ok   { color: #15803d; background: #dcfce7; }
.feature-status-tag.warn { color: #a16207; background: #fef3c7; }
.feature-status-tag.err  { color: #b91c1c; background: #fee2e2; }

/* ========== 响应式 ========== */
@media (max-width: 768px) {
  .state-switcher { flex-direction: column; padding: 16px 12px; }
  .state-connector { display: none; } /* 移动端隐藏连接线 */
  .state-card { padding: 16px; }
  .state-preview { padding: 16px; }
}

/* 无障碍 */
@media (prefers-reduced-motion: reduce) {
  .state-card,.state-card.active,.preview-panel.active{animation:none!important;transition:none!important}
  .state-indicator-ring{display:none!important}
}
```
