# 流程型交互模板

> 适用概念：多步骤流程、审批流、数据处理链路、创作路径
> 交互模式：逐步推进 + 步骤指示器 + 进度连线 + 每步独立 SVG/说明

## 使用方式

1. 将下方 HTML/JS/CSS 复制到生成的 HTML 中
2. 修改 `MODULE_NAME` 为实际模块名（如 `creation`、`approval`）
3. 修改步骤数量和每步内容
4. 每步可放 SVG 动画或说明文字

## HTML 结构

```html
<div class="interactive-module" data-module="MODULE_NAME">
  <div class="interactive-header">
    <div class="interactive-title">
      <span class="title-icon"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12,6 12,12 16,14"/></svg></span>
      <span>交互式理解 → 模块标题</span>
    </div>
    <div class="interactive-toggle">▼</div>
  </div>
  <div class="interactive-content">
    <div class="interactive-body">
      <!-- 步骤指示器 + 进度线 -->
      <div class="step-tracker">
        <div class="step-progress"><div class="step-progress-fill"></div></div>
        <div class="step-dots"></div>
      </div>

      <!-- 步骤内容区 -->
      <div class="step-contents">
        <div class="step-content active" id="MODULE_NAME-step-1" data-step="1">
          <div class="step-number-badge">01</div>
          <div class="step-svg"><!-- SVG 动画 --></div>
          <h4 class="step-heading">步骤1标题</h4>
          <p class="step-description">步骤1说明文字，解释该步骤的核心作用和关键产出。</p>
        </div>
        <div class="step-content" id="MODULE_NAME-step-2" data-step="2">
          <div class="step-number-badge">02</div>
          <div class="step-svg"></div>
          <h4 class="step-heading">步骤2标题</h4>
          <p class="step-description">步骤2说明文字</p>
        </div>
        <!-- 更多步骤... -->
      </div>

      <!-- 导航 -->
      <div class="step-navigation">
        <button class="step-btn prev-btn" data-module="MODULE_NAME" disabled>
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="15,18 9,12 15,6"/></svg>
          上一步
        </button>
        <div class="step-nav-center">
          <span class="step-counter"><span class="step-current">1</span><span class="step-separator">/</span><span class="step-total">N</span></span>
        </div>
        <button class="step-btn next-btn" data-module="MODULE_NAME">
          下一步
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="9,6 15,12 9,18"/></svg>
        </button>
      </div>
    </div>
  </div>
</div>
```

## JS 代码

```javascript
const interactiveModules = {};

document.querySelectorAll('.interactive-module').forEach(module => {
  const name = module.dataset.module;
  const steps = module.querySelectorAll('.step-content');
  interactiveModules[name] = { current: 1, total: steps.length };

  const dotsContainer = module.querySelector('.step-dots');
  steps.forEach((_, i) => {
    const dot = document.createElement('button');
    dot.className = 'step-dot' + (i === 0 ? ' active' : '');
    dot.dataset.step = i + 1; dot.dataset.module = name;
    dot.setAttribute('aria-label', '\u6B65\u9AA4 ' + (i + 1));
    dot.innerHTML = '<span class="dot-inner">' + (i + 1) + '</span>';
    dotsContainer.appendChild(dot);
  });

  updateProgress(name);

  module.querySelector('.interactive-header').addEventListener('click', () => {
    const content = module.querySelector('.interactive-content');
    const toggle = module.querySelector('.interactive-toggle');
    content.classList.toggle('active');
    toggle.textContent = content.classList.contains('active') ? '\u25B2' : '\u25BC';
  });

  module.querySelector('.prev-btn').addEventListener('click', () => {
    const state = interactiveModules[name];
    if (state.current > 1) { state.current--; updateStepDisplay(name, module); }
  });
  module.querySelector('.next-btn').addEventListener('click', () => {
    const state = interactiveModules[name];
    if (state.current < state.total) { state.current++; updateStepDisplay(name, module); }
  });

  dotsContainer.addEventListener('click', (e) => {
    const dot = e.target.closest('.step-dot');
    if (dot) { interactiveModules[name].current = parseInt(dot.dataset.step); updateStepDisplay(name, module); }
  });
});

function updateStepDisplay(name, module) {
  const state = interactiveModules[name];
  const activeEl = module.querySelector('.step-content.active');
  const nextEl = module.querySelector('#' + name + '-step-' + state.current);

  if (activeEl && nextEl && activeEl !== nextEl) {
    var direction = state.current > parseInt(activeEl.dataset.step) ? 'forward' : 'backward';
    activeEl.classList.remove('active');
    activeEl.style.animation = direction === 'forward'
      ? 'slideOutLeft 0.3s ease forwards' : 'slideOutRight 0.3s ease forwards';
    setTimeout(function() {
      activeEl.style.animation = '';
      nextEl.classList.add('active');
      nextEl.style.animation = direction === 'forward'
        ? 'slideInRight 0.4s ease' : 'slideInLeft 0.4s ease';
    }, 150);
  } else if (nextEl) { nextEl.classList.add('active'); }

  module.querySelectorAll('.step-dot').forEach((dot, i) => {
    dot.classList.remove('active', 'completed');
    if (i + 1 === state.current) dot.classList.add('active');
    else if (i + 1 < state.current) dot.classList.add('completed');
  });
  var prevBtn = module.querySelector('.prev-btn');
  var nextBtn = module.querySelector('.next-btn');
  if (prevBtn) prevBtn.disabled = state.current === 1;
  if (nextBtn) nextBtn.disabled = state.current === state.total;
  var counter = module.querySelector('.step-current');
  if (counter) counter.textContent = state.current;
  updateProgress(name);
}

function updateProgress(name) {
  var state = interactiveModules[name];
  document.querySelectorAll('[data-module="' + name + '"]').forEach(function(mod) {
    var fill = mod.querySelector('.step-progress-fill');
    if (fill) {
      var pct = ((state.current - 1) / Math.max(1, state.total - 1)) * 100;
      fill.style.width = pct + '%';
    }
  });
}
```

## CSS

```css
/* ========== 容器 & Header ========== */
.interactive-module {
  border: 1px solid var(--color-border, #e5e7eb);
  border-radius: var(--radius-lg, 12px);
  margin: var(--space-lg, 24px) 0;
  background: var(--color-bg, #ffffff);
  overflow: hidden;
}
.interactive-header {
  display: flex; justify-content: space-between; align-items: center;
  padding: var(--space-md, 16px) var(--space-lg, 24px);
  cursor: pointer;
  background: linear-gradient(135deg, var(--color-surface, #f9fafb), #fff);
  transition: all 0.25s ease;
  border-bottom: 1px solid transparent;
}
.interactive-header:hover {
  background: linear-gradient(135deg, #f3f4f6, #fff);
  border-bottom-color: var(--color-border, #e5e7eb);
}
.interactive-title { display: flex; align-items: center; gap: 8px; font-weight: 600; color: var(--color-text-primary, #111827); }
.title-icon { color: var(--color-primary, #38bdf8); display: flex; }
.interactive-toggle { transition: transform 0.35s cubic-bezier(0.4,0,0.2,1); color: var(--color-text-secondary, #6b7280); font-size: 0.75rem; }
.interactive-content { max-height: 0; overflow: hidden; transition: max-height 0.5s cubic-bezier(0.4,0,0.2,1); }
.interactive-content.active { max-height: 3000px; }
.interactive-body { padding: 32px 24px; }

/* ========== 步骤追踪器 ========== */
.step-tracker { position: relative; margin-bottom: 32px; padding: 0 4px; }
.step-progress {
  position: absolute; top: 11px; left: 16px; right: 16px; height: 3px;
  background: var(--color-border, #e5e7eb); border-radius: 2px; z-index: 0;
}
.step-progress-fill {
  height: 100%; width: 0%;
  background: linear-gradient(90deg, var(--color-primary, #38bdf8), var(--color-primary-dark, #0ea5e9));
  border-radius: 2px; transition: width 0.5s cubic-bezier(0.4,0,0.2,1);
}
.step-dots { display: flex; justify-content: space-between; position: relative; z-index: 1; }

/* 步骤圆点 */
.step-dot {
  width: 24px; height: 24px; border-radius: 50%; border: 2px solid var(--color-border, #e5e7eb);
  background: var(--color-bg, #fff); cursor: pointer;
  transition: all 0.35s cubic-bezier(0.4,0,0.2,1);
  display: flex; align-items: center; justify-content: center; position: relative;
  font-size: 0.7rem; font-weight: 600; color: transparent; padding: 0; outline: none;
}
.step-dot .dot-inner { line-height: 1; }
.step-dot:hover { border-color: var(--color-primary, #38bdf8); transform: scale(1.15); box-shadow: 0 0 0 4px rgba(56,189,248,0.12); }

/* 已完成态 */
.step-dot.completed {
  border-color: var(--color-success, #22c55e); background: var(--color-success, #22c55e);
  color: #fff; transform: scale(1.05);
}

/* 激活态 — 脉冲光环 */
.step-dot.active {
  border-color: var(--color-primary, #38bdf8); background: var(--color-primary, #38bdf8);
  color: #fff; transform: scale(1.15);
  animation: pulse-ring 2s ease-in-out infinite;
}
@keyframes pulse-ring {
  0%, 100% { box-shadow: 0 0 0 0 rgba(56,189,248,0.35); }
  50% { box-shadow: 0 0 0 8px rgba(56,189,248,0); }
}

/* ========== 步骤内容 ========== */
.step-contents { position: relative; min-height: 200px; overflow: hidden; }
.step-content { display: none; opacity: 0; text-align: center; padding: 24px; }
.step-content.active { display: block; opacity: 1; animation: stepFadeIn 0.45s ease-out; }
.step-content .step-svg { margin: 24px auto; max-height: 180px; }
.step-content .step-heading { font-size: 1.2rem; font-weight: 700; margin-bottom: 8px; color: var(--color-text-primary, #111827); }
.step-content .step-description { max-width: 520px; margin: 0 auto; color: var(--color-text-secondary, #6b7280); line-height: 1.7; font-size: 0.95rem; }
.step-number-badge {
  display: inline-flex; width: 40px; height: 40px; border-radius: 50%;
  background: linear-gradient(135deg, var(--color-primary, #38bdf8), var(--color-primary-dark, #0ea5e9));
  color: #fff; font-weight: 700; font-size: 0.95rem; margin-bottom: 16px;
  box-shadow: 0 4px 14px rgba(56,189,248,0.3);
}

/* ========== 导航按钮 ========== */
.step-navigation {
  display: flex; justify-content: space-between; align-items: center;
  margin-top: 32px; padding-top: 24px; border-top: 1px solid var(--color-border, #e5e7eb);
}
.step-btn {
  display: inline-flex; align-items: center; gap: 6px;
  padding: 10px 20px; border: 1.5px solid var(--color-border, #e5e7eb);
  border-radius: 9999px; background: var(--color-bg, #fff);
  color: var(--color-text-secondary, #6b7280); cursor: pointer;
  font-size: 0.875rem; font-weight: 500; transition: all 0.25s ease; outline: none;
}
.step-btn:hover:not(:disabled) {
  background: var(--color-primary, #38bdf8); color: #fff;
  border-color: var(--color-primary, #38bdf8);
  transform: translateY(-1px); box-shadow: 0 4px 14px rgba(56,189,248,0.25);
}
.step-btn:disabled { opacity: 0.35; cursor: not-allowed; transform: none; }
.step-nav-center { text-align: center; }
.step-counter { font-size: 0.85rem; color: var(--color-text-secondary, #6b7280); }
.step-current { font-weight: 700; color: var(--color-primary, #38bdf8); font-size: 1.05rem; }
.step-separator { margin: 0 2px; }

/* ========== 关键帧动画 ========== */
@keyframes fadeIn { from{opacity:0;transform:translateY(10px)} to{opacity:1;transform:translateY(0)} }
@keyframes stepFadeIn { from{opacity:0;transform:translateY(16px)scale(.98)} to{opacity:1;transform:translateY(0)scale(1)} }
@keyframes slideOutLeft { from{opacity:1;transform:translateX(0)} to{opacity:0;transform:translateX(-30px)} }
@keyframes slideOutRight { from{opacity:1;transform:translateX(0)} to{opacity:0;transform:translateX(30px)} }
@keyframes slideInLeft { from{opacity:0;transform:translateX(30px)} to{opacity:1;transform:translateX(0)} }
@keyframes slideInRight { from{opacity:0;transform:translateX(-30px)} to{opacity:1;transform:translateX(0)} }

/* 无障碍 */
@media (prefers-reduced-motion: reduce) {
  .step-dot,.step-progress-fill,.step-content.active,.step-btn,.interactive-header,.step-dot.active{animation:none!important;transition:none!important}
  .step-content.active{opacity:1;transform:none}
}
```
