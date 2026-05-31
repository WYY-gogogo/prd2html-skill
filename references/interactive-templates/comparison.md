# 对比型交互模板

> 适用概念：A vs B 竞品对比、方案对比、新旧对比、优劣分析
> 交互模式：双列并排 + 差异高亮 + 渐变进度条 + VS 视觉标识

## 核心交互

- 左右两列并排展示，中间 **VS 徽章分隔**
- 每个维度用**渐变进度条**表达强弱（带光泽动画）
- 点击行**高亮整行**（outline + 背景着色）
- 差异处用语义色自动标注（绿=优势，红=劣势，黄=中等）
- 进度条入场有**填充动画**（从左向右展开）
- 底部图例 + 分数汇总区

## HTML 结构

```html
<div class="interactive-module" data-module="MODULE_NAME">
  <div class="interactive-header">
    <div class="interactive-title">
      <span class="title-icon"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg></span>
      <span>交互式理解 → 对比标题</span>
    </div>
    <div class="interactive-toggle">▼</div>
  </div>
  <div class="interactive-content">
    <div class="comparison-wrapper">

      <!-- 表头 -->
      <div class="comparison-header">
        <div class="comparison-label">对比维度</div>
        <div class="comparison-side left">
          <span class="side-name">方案 A</span>
        </div>
        <div class="vs-badge">VS</div>
        <div class="comparison-side right">
          <span class="side-name">方案 B</span>
        </div>
      </div>

      <!-- 数据行 -->
      <div class="comparison-body">
        <div class="comparison-row" data-dimension="dim1" data-diff="a-win">
          <div class="comparison-label">性能</div>
          <div class="comparison-cell left">
            <div class="bar-track">
              <div class="bar-fill" style="--bar-width: 90%; --bar-color: #22c55e;" data-width="90">
                <span class="bar-label">优秀</span>
              </div>
            </div>
          </div>
          <div class="vs-cell"></div>
          <div class="comparison-cell right">
            <div class="bar-track">
              <div class="bar-fill" style="--bar-width: 65%; --bar-color: #f59e0b;" data-width="65">
                <span class="bar-label">一般</span>
              </div>
            </div>
          </div>
          <span class="diff-indicator a-win">A 更优</span>
        </div>

        <div class="comparison-row" data-dimension="dim2" data-diff="b-win">
          <div class="comparison-label">成本</div>
          <div class="comparison-cell left">
            <div class="bar-track">
              <div class="bar-fill" style="--bar-width: 40%; --bar-color: #ef4444;" data-width="40">
                <span class="bar-label">较高</span>
              </div>
            </div>
          </div>
          <div class="vs-cell"></div>
          <div class="comparison-cell right">
            <div class="bar-track">
              <div class="bar-fill" style="--bar-width: 80%; --bar-color: #22c55e;" data-width="80">
                <span class="bar-label">低廉</span>
              </div>
            </div>
          </div>
          <span class="diff-indicator b-win">B 更优</span>
        </div>

        <div class="comparison-row" data-dimension="dim3" data-diff="tie">
          <div class="comparison-label">易用性</div>
          <div class="comparison-cell left">
            <div class="bar-track">
              <div class="bar-fill" style="--bar-width: 75%; --bar-color: #38bdf8;" data-width="75">
                <span class="bar-label">良好</span>
              </div>
            </div>
          </div>
          <div class="vs-cell"></div>
          <div class="comparison-cell right">
            <div class="bar-track">
              <div class="bar-fill" style="--bar-width: 72%; --bar-color: #38bdf8;" data-width="72">
                <span class="bar-label">良好</span>
              </div>
            </div>
          </div>
          <span class="diff-indicator tie">持平</span>
        </div>

        <!-- 更多行... -->
      </div>
    </div>

    <!-- 图例 -->
    <div class="comparison-legend">
      <span class="legend-item"><span class="legend-dot" style="background:#22c55e"></span> 优势 (≥80%)</span>
      <span class="legend-item"><span class="legend-dot" style="background:#38bdf8"></span> 良好 (60-79%)</span>
      <span class="legend-item"><span class="legend-dot" style="background:#f59e0b"></span> 一般 (40-59%)</span>
      <span class="legend-item"><span class="legend-dot" style="background:#ef4444"></span> 劣势 (&lt;40%)</span>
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

// ========== 行高亮 + 进度条入场动画 ==========
var observer = new IntersectionObserver(function(entries) {
  entries.forEach(function(entry) {
    if (entry.isIntersecting) {
      entry.target.classList.add('row-visible');
      // 触发进度条填充动画
      entry.target.querySelectorAll('.bar-fill').forEach(function(bar, idx) {
        setTimeout(function() { bar.classList.add('filled'); }, idx * 120);
      });
      observer.unobserve(entry.target);
    }
  });
}, { threshold: 0.15 });

document.querySelectorAll('.comparison-row').forEach(function(row) {
  observer.observe(row);

  // 点击高亮
  row.addEventListener('click', function() { row.classList.toggle('highlighted'); });

  // 悬停效果
  row.addEventListener('mouseenter', function() {
    if (!row.classList.contains('highlighted')) {
      row.style.background = 'rgba(56,189,248,0.04)';
    }
  });
  row.addEventListener('mouseleave', function() {
    if (!row.classList.contains('highlighted')) row.style.background = '';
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
.interactive-content.active { max-height: 4000px; }

.comparison-wrapper { margin: 20px 0; }

/* ========== 表头 ========== */
.comparison-header {
  display: grid; grid-template-columns: 110px 1fr 36px 1fr 70px;
  gap: 1px; background: var(--color-border, #e5e7eb);
  border-radius: 12px 12px 0 0; overflow: hidden;
}
.comparison-header .comparison-label,
.comparison-header .comparison-side {
  background: linear-gradient(180deg, #f8fafc, #f1f5f9);
  padding: 14px 16px; font-weight: 700; text-align: center;
  color: var(--color-text-primary, #111827); font-size: 0.88rem;
}
.side-name { position: relative; }
.comparison-header .vs-cell {
  display: flex; align-items: center; justify-content: center;
  background: linear-gradient(180deg, #f8fafc, #f1f5f9);
}

/* VS 徽章 */
.vs-badge {
  display: inline-flex; width: 32px; height: 32px;
  align-items: center; justify-content: center;
  background: linear-gradient(135deg, #111827, #374151);
  color: #fff; font-size: 0.68rem; font-weight: 800;
  letter-spacing: 0.05em; border-radius: 50%;
  box-shadow: 0 2px 10px rgba(0,0,0,0.2), inset 0 1px 0 rgba(255,255,255,0.1);
}

/* ========== 数据行 ========== */
.comparison-body { border-left: 1px solid var(--color-border, #e5e7eb); border-right: 1px solid var(--color-border, #e5e7eb); }

.comparison-row {
  display: grid; grid-template-columns: 110px 1fr 36px 1fr 70px;
  gap: 1px; background: var(--color-border, #e5e7eb);
  cursor: pointer; transition: all 0.25s ease;
  opacity: 0; transform: translateX(-8px);
}
.comparison-row.row-visible { animation: rowSlideIn 0.4s ease forwards; }
@keyframes rowSlideIn { to { opacity: 1; transform: translateX(0); } }

.comparison-row:last-child { border-radius: 0 0 12px 12px; }

/* 单元格 */
.comparison-row .comparison-label {
  background: var(--color-bg, #fff); padding: 14px 14px;
  font-weight: 600; display: flex; align-items: center;
  font-size: 0.88rem; color: var(--color-text-primary, #374151);
}
.comparison-row .comparison-cell {
  background: var(--color-bg, #fff); padding: 12px 14px; display: flex; align-items: center;
}
.comparison-row .vs-cell { background: var(--color-bg, #fff); display: flex; align-items: center; justify-content: center; }

/* ========== 渐变进度条（核心升级） ==========
   使用 CSS 自定义属性控制宽度和颜色
   带光泽覆盖层模拟玻璃质感 */
.bar-track {
  width: 100%; height: 26px; border-radius: 6px;
  background: var(--color-surface, #f3f4f6); overflow: hidden;
  position: relative;
}
.bar-fill {
  height: 100%; width: 0;
  border-radius: 6px;
  background: linear-gradient(90deg, var(--bar-color, #38bdf8), var(--bar-color-light, #60a5fa));
  display: flex; align-items: center; justify-content: flex-end;
  padding-right: 8px;
  transition: width 0.8s cubic-bezier(0.25,0.46,0.45,0.94);
  position: relative;
}
.bar-fill.filled { width: var(--bar-width, 0%); }

/* 光泽层 — 玻璃质感 */
.bar-fill::after {
  content: ''; position: absolute; top: 0; left: 0; right: 0; bottom: 0;
  background: linear-gradient(
    135deg,
    rgba(255,255,255,0.35) 0%,
    rgba(255,255,255,0.08) 45%,
    transparent 55%,
    rgba(255,255,255,0.02) 100%
  );
  pointer-events: none;
}

.bar-label {
  font-size: 0.7rem; font-weight: 600; color: #fff;
  white-space: nowrap; z-index: 1; line-height: 1;
}

/* ========== 差异指示器 ========== */
.diff-indicator {
  display: inline-flex; align-items: center; justify-content: center;
  font-size: 0.66rem; font-weight: 700; padding: 2px 8px;
  border-radius: 9999px; background: var(--color-bg, #fff);
  align-self: center; letter-spacing: 0.02em;
  transition: all 0.25s;
}
.diff-indicator.a-win { color: #16a34a; border: 1px solid #bbf7d0; background: #f0fdf4; }
.diff-indicator.b-win { color: #2563eb; border: 1px solid #bfdbfe; background: #eff6ff; }
.diff-indicator.tie { color: #64748b; border: 1px solid #e2e8f0; background: #f8fafc; }

/* 高亮态 */
.comparison-row.highlighted {
  outline: 2px solid var(--color-primary, #38bdf8);
  outline-offset: -2px; background: rgba(56,189,248,0.03);
}
.comparison-row.highlighted .diff-indicator { transform: scale(1.05); box-shadow: 0 2px 8px rgba(0,0,0,0.06); }

/* ========== 图例 ========== */
.comparison-legend {
  display: flex; flex-wrap: wrap; gap: 20px; margin-top: 16px; padding: 12px 16px;
  background: var(--color-surface, #f9fafb); border-radius: 8px;
  font-size: 0.78rem; color: var(--color-text-secondary, #6b7280);
}
.legend-item { display: flex; align-items: center; gap: 6px; }
.legend-dot { width: 10px; height: 10px; border-radius: 3px; flex-shrink: 0; }

/* ========== 响应式 ========== */
@media (max-width: 768px) {
  .comparison-header,.comparison-row { grid-template-columns: 80px 1fr 28px 1fr 56px; }
  .bar-label { font-size: 0.62rem; }
  .diff-indicator { font-size: 0.58rem; padding: 1px 5px; }
}
@media (max-width: 520px) {
  .vs-badge { width: 26px; height: 26px; font-size: 0.58rem; }
}

/* 无障碍 */
@media (prefers-reduced-motion: reduce) {
  .comparison-row,.comparison-row.row-visible,.bar-fill{animation:none!important;transition:none!important}
  .comparison-row{opacity:1;transform:none}
  .bar-fill.filled{width:var(--bar-width)}
}
```
