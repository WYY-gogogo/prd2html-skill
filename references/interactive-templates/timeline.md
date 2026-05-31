# 时间线型交互模板

> 适用概念：路线图、里程碑、版本迭代、发布计划、倒计时
> 交互模式：垂直时间线 + 左右交替节点 + 可点击展开详情 + 节点脉冲动画

## 核心交互

- 垂直时间线轴，左右交替排列节点
- 点击节点展开详情面板（平滑高度动画）
- 节点状态：已完成（绿）、进行中（蓝+脉冲）、待开始（灰）
- 入场时节点依次淡入（交错动画）
- 移动端自动切为左对齐单列
- 时间线轴在激活区域有渐变高亮

## HTML 结构

```html
<div class="interactive-module" data-module="MODULE_NAME">
  <div class="interactive-header">
    <div class="interactive-title">
      <span class="title-icon"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 8v4l3 3"/><circle cx="12" cy="12" r="9"/></svg></span>
      <span>交互式理解 → 时间线标题</span>
    </div>
    <div class="interactive-toggle">▼</div>
  </div>
  <div class="interactive-content">
    <div class="timeline-container">
      <div class="timeline-axis"><div class="axis-glow"></div></div>
      <div class="timeline-node completed" data-phase="1">
        <div class="timeline-dot-wrapper">
          <div class="timeline-dot"></div>
          <div class="dot-pulse"></div>
        </div>
        <div class="timeline-card">
          <div class="timeline-date-tag">
            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
            2026 Q1
          </div>
          <h4 class="timeline-title">阶段1标题</h4>
          <p class="timeline-summary">一句话概括该阶段核心产出</p>
          <div class="timeline-detail">
            <p>详细内容，支持多段落描述。说明该阶段的关键里程碑、交付物和验收标准。</p>
          </div>
        </div>
      </div>

      <div class="timeline-node active" data-phase="2">
        <div class="timeline-dot-wrapper">
          <div class="timeline-dot"></div>
          <div class="dot-pulse pulse-active"></div>
        </div>
        <div class="timeline-card">
          <div class="timeline-date-tag current">
            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
            2026 Q2
            <span class="current-badge">当前</span>
          </div>
          <h4 class="timeline-title">阶段2标题</h4>
          <p class="timeline-summary">正在推进中的阶段</p>
          <div class="timeline-detail">
            <p>当前阶段的详细进展说明...</p>
          </div>
        </div>
      </div>

      <!-- 更多节点... -->
    </div>
  </div>
</div>
```

## JS 代码

```javascript
// ========== 时间线展开/收起 ==========
document.querySelectorAll('.interactive-module').forEach(mod => {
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

// ========== 节点点击展开 ==========
document.querySelectorAll('.timeline-node').forEach(function(node, index) {
  // 交错入场延迟
  node.style.animationDelay = (index * 0.12) + 's';
  node.classList.add('tl-enter');

  node.addEventListener('click', function() {
    var wasActive = node.classList.contains('expanded');
    // 收起其他已展开的节点（手风琴模式）
    document.querySelectorAll('.timeline-node.expanded').forEach(function(n) { n.classList.remove('expanded'); });
    if (!wasActive) {
      node.classList.add('expanded');
      // 滚动到可见区域
      setTimeout(function() { node.scrollIntoView({ behavior: 'smooth', block: 'center' }); }, 100);
    }
  });
});
```

## CSS

```css
/* ========== 容器 & Header（与 flow-steps 共享） ========== */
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

/* ========== 时间线容器 ========== */
.timeline-container { position: relative; padding: 32px 0; }

/* 时间轴 — 带渐变高亮 */
.timeline-axis {
  position: absolute; left: 50%; top: 0; bottom: 0;
  width: 2px; background: var(--color-border, #e5e7eb);
  transform: translateX(-50%); z-index: 0;
}
.axis-glow {
  position: absolute; left: -6px; width: 14px; height: 100%;
  background: linear-gradient(180deg,
    transparent 0%,
    rgba(56,189,248,0.15) 20%,
    rgba(56,189,248,0.20) 50%,
    rgba(34,197,94,0.15) 80%,
    transparent 100%
  );
  filter: blur(6px); opacity: 0.6; pointer-events: none;
}

/* ========== 时间线节点 ========== */
.timeline-node {
  position: relative; width: 50%; padding: 12px 24px;
  cursor: pointer; transition: all 0.35s cubic-bezier(0.4,0,0.2,1);
  opacity: 0; transform: translateY(20px);
}
/* 交错入场动画 */
.timeline-node.tl-enter { animation: tlSlideIn 0.5s ease forwards; }
@keyframes tlSlideIn { to { opacity: 1; transform: translateY(0); } }

/* 左右交替布局 */
.timeline-node:nth-child(odd) { left: 0; text-align: right; padding-right: 40px; }
.timeline-node:nth-child(even) { left: 50%; text-align: left; padding-left: 40px; }

/* 圆点 + 脉冲环 */
.timeline-dot-wrapper { position: absolute; top: 24px; z-index: 2; }
.timeline-node:nth-child(odd) .timeline-dot-wrapper { right: -12px; }
.timeline-node:nth-child(even) .timeline-dot-wrapper { left: -12px; }

.timeline-dot {
  width: 16px; height: 16px; border-radius: 50%;
  background: var(--color-border, #d1d5db);
  border: 3px solid var(--color-bg, #fff);
  transition: all 0.35s ease;
}
.dot-pulse {
  position: absolute; top: 50%; left: 50%; width: 32px; height: 32px;
  margin-top: -16px; margin-left: -16px;
  border-radius: 50%; background: transparent;
  transition: all 0.35s ease;
}

/* 已完成态 — 绿色实心圆 */
.timeline-node.completed .timeline-dot { background: var(--color-success, #22c55e); }

/* 进行中态 — 蓝色 + 脉冲光环 */
.timeline-node.active .timeline-dot {
  background: var(--color-primary, #38bdf8);
  animation: dotPulse 2s ease-in-out infinite;
}
.timeline-node.active .dot-pulse.pulse-active {
  border: 2px solid rgba(56,189,248,0.35);
  animation: ringExpand 2s ease-in-out infinite;
}
@keyframes dotPulse {
  0%, 100% { box-shadow: 0 0 0 0 rgba(56,189,248,0.4); }
  50% { box-shadow: 0 0 0 6px rgba(56,189,248,0); }
}
@keyframes ringExpand {
  0%, 100% { transform: scale(0.8); opacity: 0.6; }
  50% { transform: scale(1.3); opacity: 0; }
}

/* ========== 卡片样式 ========== */
.timeline-card {
  background: var(--color-surface, #f9fafb);
  border-radius: var(--radius-lg, 12px);
  padding: 20px;
  border: 1px solid var(--color-border, #e5e7eb);
  transition: all 0.35s cubic-bezier(0.4,0,0.2,1);
  position: relative; overflow: hidden;
}
.timeline-card::before {
  content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px;
  background: transparent; transition: background 0.3s;
}
.timeline-node:hover .timeline-card {
  border-color: var(--color-primary, #38bdf8);
  transform: translateY(-3px);
  box-shadow: 0 8px 25px rgba(0,0,0,0.08);
}
.timeline-node.completed:hover .timeline-card::before { background: var(--color-success, #22c55e); }
.timeline-node.active:hover .timeline-card::before { background: var(--color-primary, #38bdf8); }
.timeline-node.expanded .timeline-card::before { background: var(--color-primary, #38bdf8); }

/* 日期标签 */
.timeline-date-tag {
  font-size: 0.78rem; color: var(--color-text-secondary, #6b7280);
  display: inline-flex; align-items: center; gap: 4px;
  margin-bottom: 8px; letter-spacing: 0.02em;
}
.timeline-date-tag.current { color: var(--color-primary, #38bdf8); font-weight: 600; }
.current-badge {
  margin-left: 6px; padding: 1px 8px; border-radius: 9999px;
  background: rgba(56,189,248,0.12); font-size: 0.68rem; font-weight: 600;
}

/* 标题 & 摘要 */
.timeline-title { font-weight: 700; margin-bottom: 4px; color: var(--color-text-primary, #111827); font-size: 1rem; }
.timeline-summary { font-size: 0.88rem; color: var(--color-text-secondary, #6b7280); line-height: 1.5; }

/* 详情区 — 折叠/展开 */
.timeline-detail {
  max-height: 0; overflow: hidden;
  transition: max-height 0.45s cubic-bezier(0.4,0,0.2,1), margin 0.35s ease;
  font-size: 0.88rem; color: var(--color-text-secondary, #6b7280); line-height: 1.7;
  text-align: left;
}
.timeline-node:nth-child(odd) .timeline-detail { text-align: right; }
.timeline-node.expanded .timeline-detail { max-height: 400px; margin-top: 12px; padding-top: 12px; border-top: 1px dashed var(--color-border, #e5e7eb); }

/* ========== 响应式 ========== */
@media (max-width: 768px) {
  .timeline-axis { left: 20px; }
  .timeline-node { width: 100%; left: 0 !important; text-align: left !important; padding-left: 52px !important; padding-right: 0 !important; }
  .timeline-dot-wrapper { left: 12px !important; right: auto !important; }
  .timeline-detail { text-align: left !important; }
}

/* 无障碍 */
@media (prefers-reduced-motion: reduce) {
  .timeline-node.tl-enter,.timeline-node.active .timeline-dot,
  .timeline-node.active .dot-pulse.pulse-active{animation:none!important;opacity:1;transform:none}
  .timeline-node,.timeline-card,.timeline-dot{transition:none!important}
}
```
