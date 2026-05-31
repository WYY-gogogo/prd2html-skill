# 数据处理型交互模板

> 适用概念：输入源→路由判断→分发到不同处理单元、Agent 路由、审批分流、数据管道
> 交互模式：多输入演示 + SVG 动画连接线 + 路由可视化 + 数据粒子流动效果

## 核心交互

- 左侧输入源，中间路由节点，右侧输出目标
- **SVG 连接线**（虚线箭头，带动画流动效果）
- 点击输入源 → 连接线高亮 → 路由判断显示 → 对应输出高亮
- **数据粒子动画**沿路径流动（CSS animation）
- 路由节点显示判断条件 + 状态指示
- 移动端自动切换为垂直布局

## HTML 结构

```html
<div class="interactive-module" data-module="MODULE_NAME">
  <div class="interactive-header">
    <div class="interactive-title">
      <span class="title-icon"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg></span>
      <span>交互式理解 → 数据流标题</span>
    </div>
    <div class="interactive-toggle">▼</div>
  </div>
  <div class="interactive-content">
    <div class="flow-container">
      <!-- SVG 连接线层 -->
      <svg class="flow-svg-overlay" preserveAspectRatio="none">
        <defs>
          <marker id="arrowhead-MODULE" markerWidth="10" markerHeight="7" refX="9" refY="3.5" orient="auto">
            <polygon points="0 0, 10 3.5, 0 7" fill="#94a3b8"/>
          </marker>
          <marker id="arrowhead-active-MODULE" markerWidth="10" markerHeight="7" refX="9" refY="3.5" orient="auto">
            <polygon points="0 0, 10 3.5, 0 7" fill="#38bdf8"/>
          </marker>
        </defs>
        <!-- 输入→路由 连接线（动态生成） -->
        <!-- 路由→输出 连接线（动态生成） -->
      </svg>

      <!-- 节点层 -->
      <div class="flow-column inputs">
        <div class="flow-label">输入源</div>
        <div class="flow-node input-node" data-target="route-a" data-index="0">
          <span class="node-icon">&#128228;</span> 输入A
        </div>
        <div class="flow-node input-node" data-target="route-b" data-index="1">
          <span class="node-icon">&#128228;</span> 输入B
        </div>
        <div class="flow-node input-node" data-target="route-c" data-index="2">
          <span class="node-icon">&#128228;</span> 输入C
        </div>
      </div>

      <div class="flow-column router-col">
        <div class="flow-label">路由判断</div>
        <div class="flow-node router-node" id="MODULE_NAME-router">
          <div class="router-icon"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 2.83-2.83l.06.06A1.65 1.65 0 0 0 9 4.68V3a2 2 0 0 1 4 0v.09a1.65 1.65 0 0 0 1.51 1H15a2 2 0 0 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"/></svg></div>
          <div class="router-condition">等待输入...</div>
          <div class="router-result"></div>
        </div>
      </div>

      <div class="flow-column outputs">
        <div class="flow-label">输出目标</div>
        <div class="flow-node output-node" id="MODULE_NAME-out-a" data-route-key="route-a">
          <span class="node-icon">&#128228;</span> 处理单元 A
        </div>
        <div class="flow-node output-node" id="MODULE_NAME-out-b" data-route-key="route-b">
          <span class="node-icon">&#128228;</span> 处理单元 B
        </div>
        <div class="flow-node output-node" id="MODULE_NAME-out-c" data-route-key="route-c">
          <span class="node-icon">&#128228;</span> 处理单元 C
        </div>
      </div>
    </div>

    <!-- 流程说明区 -->
    <div class="flow-info">
      <div class="info-prompt">
        <span class="prompt-icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><line x1="12" y1="16" x2="12" y2="12"/><line x1="12" y1="8" x2="12.01" y2="8"/></svg></span>
        <span class="flow-info-content">点击左侧输入源，观察数据流向与路由判断</span>
      </div>
    </div>
  </div>
</div>
```

## JS 代码

```javascript
// ========== 路由规则配置 ==========
var flowRoutes = {
  'route-a': { condition: '\u7C7B\u578B = \u7D27\u6025', target: 'out-a', color: '#ef4444', label: '\u7D27\u6025' },
  'route-b': { condition: '\u7C7B\u578B = \u666E\u901A', target: 'out-b', color: '#38bdf8', label: '\u666E\u901A' },
  'route-c': { condition: '\u7C7B\u578B = \u4F4E\u4F18\u5148', target: 'out-c', color: '#22c55e', label: '\u4F4E\u4F18\u5148' },
};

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

// ========== 绘制 SVG 连接线 ==========
function drawFlowLines(module) {
  var svg = module.querySelector('.flow-svg-overlay');
  if (!svg) return;
  // 清除旧路径（保留 defs）
  var oldPaths = svg.querySelectorAll('path, line');
  oldPaths.forEach(function(p) { p.remove(); });

  var inputs = module.querySelectorAll('.input-node');
  var router = module.querySelector('.router-node');
  var outputs = module.querySelectorAll('.output-node');

  var modId = module.dataset.module || '';

  // 输入 → 路由
  inputs.forEach(function(input) {
    var path = createPath(input, router, svg, 'arrowhead-' + modId);
    path.classList.add('flow-line', 'input-to-router');
    path.dataset.fromInput = input.dataset.index || '0';
  });

  // 路由 → 输出
  outputs.forEach(function(output) {
    var path = createPath(router, output, svg, 'arrowhead-' + modId);
    path.classList.add('flow-line', 'router-to-output');
    path.dataset.toRoute = output.dataset.routeKey || '';
  });
}

function createPath(fromEl, toEl, svg, markerRef) {
  var fromRect = fromEl.getBoundingClientRect();
  var toRect = toEl.getBoundingClientRect();
  var containerRect = svg.getBoundingClientRect();

  var x1 = fromRect.right - containerRect.left;
  var y1 = fromRect.top + fromRect.height / 2 - containerRect.top;
  var x2 = toRect.left - containerRect.left;
  var y2 = toRect.top + toRect.height / 2 - containerRect.top;

  var midX = (x1 + x2) / 2;

  var path = document.createElementNS('http://www.w3.org/2000/svg', 'path');
  path.setAttribute('d', 'M' + x1 + ',' + y1 + ' C' + midX + ',' + y1 + ' ' + midX + ',' + y2 + ' ' + x2 + ',' + y2);
  path.setAttribute('stroke', '#cbd5e1');
  path.setAttribute('stroke-width', '2');
  path.setAttribute('fill', 'none');
  path.setAttribute('marker-end', 'url(#' + markerRef + ')');
  path.setAttribute('stroke-dasharray', '6,4');
  svg.appendChild(path);

  return path;
}

// ========== 初始化连接线 ==========
document.querySelectorAll('.flow-container').forEach(function(container) {
  var mod = container.closest('.interactive-module');
  if (mod) drawFlowLines(mod);
});

// 重绘（窗口 resize 时）
window.addEventListener('resize', function() {
  document.querySelectorAll('.flow-container').forEach(function(container) {
    var mod = container.closest('.interactive-module');
    if (mod && mod.querySelector('.interactive-content.active')) drawFlowLines(mod);
  });
});

// ========== 输入点击 — 触发数据流动画 ==========
document.querySelectorAll('.input-node').forEach(function(node) {
  node.addEventListener('click', function() {
    var routeKey = node.dataset.target;
    var route = flowRoutes[routeKey];
    if (!route) return;

    var module = node.closest('.interactive-module');
    var router = module.querySelector('.router-node');
    var routerCond = module.querySelector('.router-condition');
    var routerResult = module.querySelector('.router-result');
    var infoContent = module.querySelector('.flow-info-content');

    // 高亮当前输入
    module.querySelectorAll('.input-node').forEach(function(n) { n.classList.remove('active'); });
    node.classList.add('active');

    // 激活对应路径线
    activatePath(module, routeKey, route.color);

    // 路由节点状态更新
    router.style.borderColor = route.color;
    router.style.setProperty('--router-accent', route.color);
    if (routerCond) routerCond.textContent = '\u6B63\u5728\u5224\u65AD...';
    if (routerResult) { routerResult.textContent = ''; routerResult.style.color = route.color; }

    // 延迟显示结果（模拟判断过程）
    setTimeout(function() {
      if (routerCond) routerCond.textContent = route.condition;
      if (routerResult) routerResult.textContent = '\u2192 ' + route.label;
    }, 400);

    // 高亮输出目标
    module.querySelectorAll('.output-node').forEach(function(n) {
      n.classList.remove('active'); n.style.borderColor = '';
    });
    var targetOutput = module.querySelector('#' + module.dataset.module + '-' + route.target);
    if (targetOutput) {
      setTimeout(function() {
        targetOutput.classList.add('active');
        targetOutput.style.borderColor = route.color;
      }, 600);
    }

    // 更新说明文字
    if (infoContent) {
      infoContent.innerHTML =
        '<strong>' + node.textContent.trim() + '</strong> ' +
        '<span style="color:' + route.color + '">' +
        '\u2014\u2192 ' + route.condition + ' \u2014\u2192 ' +
        '</span><strong>' + (targetOutput ? targetOutput.textContent.trim() : route.target) + '</strong>';
    }
  });
});

// ========== 激活路径线动画 ==========
function activatePath(module, routeKey, color) {
  var lines = module.querySelectorAll('.flow-line');

  // 先重置所有线
  lines.forEach(function(line) {
    line.setAttribute('stroke', '#cbd5e1');
    line.setAttribute('stroke-dasharray', '6,4');
    line.setAttribute('stroke-dashoffset', '0');
    line.classList.remove('line-active');
    var newMarker = line.getAttribute('id') ? '' : '';
    line.setAttribute('marker-end', '');
  });

  // 激活输入→路由线（匹配 fromInput）
  var inputIdx = module.querySelector('.input-node.active');
  if (inputIdx) {
    var inLine = module.querySelector('.input-to-router[data-from-input="' + (inputIdx.dataset.index || '0') + '"]');
    if (inLine) animateLine(inLine, color);
  }

  // 激活路由→输出线（匹配 toRoute）
  setTimeout(function() {
    var outLine = module.querySelector('.router-to-output[data-to-route="' + routeKey + '"]');
    if (outLine) animateLine(outLine, color);
  }, 350);
}

function animateLine(path, color) {
  path.setAttribute('stroke', color);
  path.setAttribute('stroke-width', '2.5');
  path.setAttribute('stroke-dasharray', '8,6');
  var length = path.getTotalLength ? path.getTotalLength() : 300;
  path.setAttribute('stroke-dashoffset', String(length));
  path.classList.add('line-active');
  // 流动动画
  path.style.transition = 'stroke-dashoffset 0.8s linear';
  requestAnimationFrame(function() {
    requestAnimationFrame(function() { path.setAttribute('stroke-dashoffset', '0'); });
  });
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

/* ========== 流程容器 ========== */
.flow-container {
  position: relative; display: flex;
  justify-content: space-between; align-items: stretch;
  gap: 32px; padding: 32px 24px; min-height: 280px;
}

/* SVG 连接线覆盖层 */
.flow-svg-overlay {
  position: absolute; top: 0; left: 0;
  width: 100%; height: 100%; z-index: 1; pointer-events: none;
}
.flow-line { transition: stroke 0.35s, stroke-width 0.25s; }
.flow-line.line-active { animation: flowDash 0.8s linear forwards; }
@keyframes flowDash { to { stroke-dashoffset: 0; } }

/* ========== 列 & 节点 ========== */
.flow-column { display: flex; flex-direction: column; gap: 14px; align-items: center; justify-content: center; z-index: 2; position: relative; min-width: 130px; }
.router-col { min-width: 180px; }

.flow-label {
  font-size: 0.75rem; color: var(--color-text-secondary, #6b7280);
  margin-bottom: 6px; font-weight: 700; text-transform: uppercase;
  letter-spacing: 0.08em; white-space: nowrap;
}

/* 通用节点样式 */
.flow-node {
  padding: 14px 18px; background: var(--color-surface, #f9fafb);
  border: 2px solid var(--color-border, #e5e7eb);
  border-radius: var(--radius-lg, 12px);
  cursor: pointer; text-align: center; width: 100%;
  transition: all 0.35s cubic-bezier(0.4,0,0.2,1);
  position: relative; font-size: 0.88rem; font-weight: 500; color: var(--color-text-primary, #111827);
}
.node-icon { margin-right: 4px; }
.flow-node:hover {
  border-color: var(--color-primary, #38bdf8);
  transform: scale(1.04);
  box-shadow: 0 4px 16px rgba(56,189,248,0.15);
}

/* 输入节点激活态 */
.flow-node.input-node.active {
  border-color: var(--color-primary, #38bdf8);
  background: rgba(56,189,248,0.06);
  box-shadow: 0 0 20px rgba(56,189,248,0.18);
  animation: nodeGlow 1.5s ease-in-out infinite alternate;
}
@keyframes nodeGlow {
  from { box-shadow: 0 0 12px rgba(56,189,248,0.15); }
  to { box-shadow: 0 0 24px rgba(56,189,248,0.28); }
}

/* 输出节点激活态 */
.flow-node.output-node.active {
  border-color: var(--color-primary, #38bdf8);
  background: rgba(34,197,94,0.05);
  animation: outputPulse 0.6s ease;
}

/* 路由节点 — 特殊样式 */
.flow-node.router-node {
  padding: 20px; border-radius: 16px;
  border: 2px dashed var(--color-border, #d1d5db);
  background: linear-gradient(135deg, #fafbfc, #f1f5f9);
  min-height: 100px; display: flex; flex-direction: column;
  align-items: center; justify-content: center; gap: 6px;
}
.router-icon { color: var(--color-text-secondary, #94a3b8); margin-bottom: 4px; transition: color 0.3s; }
.router-node[style*="border-color"] .router-icon,
.router-node[style*="borderColor"] .router-icon { color: var(--router-accent, #38bdf8); }
.router-condition { font-size: 0.82rem; color: var(--color-text-secondary, #6b7280); transition: all 0.3s; }
.router-result { font-weight: 700; font-size: 0.95rem; min-height: 1.3em; transition: all 0.3s; }

/* ========== 信息面板 ========== */
.flow-info { margin-top: 24px; text-align: center; }
.info-prompt {
  display: inline-flex; align-items: center; gap: 8px;
  padding: 12px 24px; background: linear-gradient(135deg, #f8fafc, #f1f5f9);
  border-radius: 9999px; font-size: 0.88rem; color: var(--color-text-secondary, #64748b);
  border: 1px solid var(--color-border, #e5e7eb);
}
.prompt-icon { color: var(--color-primary, #38bdf8); flex-shrink: 0; }
.flow-info-content strong { color: var(--color-text-primary, #111827); }

/* ========== 响应式 ========== */
@media (max-width: 768px) {
  .flow-container { flex-direction: column; gap: 20px; min-height: auto; padding: 20px 16px; }
  .flow-column { flex-direction: row; flex-wrap: wrap; justify-content: center; min-width: auto; }
  .flow-node { max-width: 160px; }
  .router-col { order: -1; } /* 路由放最上面 */
  .flow-svg-overlay { display: none; } /* 移动端隐藏连接线 */
  .flow-node.router-node { flex-direction: row; gap: 12px; padding: 16px 20px; }
}

/* 无障碍 */
@media (prefers-reduced-motion: reduce) {
  .flow-node,.flow-line,.flow-node.input-node.active{animation:none!important;transition:none!important}
}
```
