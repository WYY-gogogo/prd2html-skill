# JS 健壮性约束

> 加载时机：Phase 2.7
> 原则：交互模块的 JS 代码必须经过健壮性审查，不允许因一个 TypeError 导致整个模块瘫痪。

---

## 5 条强制规则

| 规则 | ❌ 错误写法 | ✅ 正确写法 | 原因 |
|------|----------|----------|------|
| querySelectorAll 不返回单元素 | `querySelectorAll('#x').closest(...)` | `querySelector('#x').closest(...)` | NodeList 没有 `.closest()` 方法 |
| getElementById 需 null check | `getElementById('x').classList.add(...)` | `const el = getElementById('x'); if(el) el.classList.add(...)` | ID 不存在时返回 null |
| 事件委托优于内联 onclick | `onclick="fn()"` | `addEventListener('click', fn)` | 内联 onclick 在 CSP 环境下被禁用 |
| 步骤状态需边界检查 | `state.currentStep++` | `if(state.currentStep < state.totalSteps) state.currentStep++` | 防止越界 |
| disabled 按钮需阻止点击 | 仅 `disabled` 属性 | `if(btn.disabled) return;` | 某些浏览器 disabled 按钮仍触发事件 |

---

## 交互模块自检清单

生成后必须逐项检查：

```
□ 每个交互模块的展开/收起按钮点击后内容可见
□ 上一步/下一步按钮在首步/末步正确禁用
□ 步骤指示器（圆点）状态随步骤切换正确更新
□ 所有 getElementById 调用有 null check
□ querySelectorAll 返回值未直接调用 Element 专属方法
□ 无 TypeError / ReferenceError（浏览器控制台无报错）
```

---

## 交互模块模板（按需加载）

> 模板存储在 `references/interactive-templates/`。根据 PRD 概念类型选择对应模板 Read 后复制。

| 概念类型 | 模板文件 | 交互模式 | 适用场景 |
|---------|---------|---------|---------|
| 流程型 | `flow-steps.md` | 逐步推进 + 步骤指示器 | 多步骤流程、审批流 |
| 对比型 | `comparison.md` | 双列并排 + 差异高亮 | A vs B 竞品对比 |
| 分类型 | `card-filter.md` | 卡片网格 + 动态筛选 | 多类别展示、用户画像 |
| 时间驱动型 | `timeline.md` | 可点击时间线 + 详情解锁 | 路线图、里程碑 |
| 状态切换型 | `state-switch.md` | 状态枚举 + 实时预览 | 模式切换、网络适配 |
| 数据处理型 | `data-flow.md` | 输入→路由→分发可视化 | Agent 路由、数据分发 |
| 架构/层级型 | `layer-arch.md` | 分层高亮 + 层间标注 | 系统架构、技术栈分层 |

**选择流程**：
1. Phase 0 识别 PRD 中的可交互概念
2. 判断概念类型（上表第一列）
3. Read 对应的 `references/interactive-templates/<file>.md`
4. 复制模板代码，修改模块名和内容

**交互设计终极目标**：降低理解门槛。每个交互模块必须让用户在 3 秒内看懂该概念的核心机制。
