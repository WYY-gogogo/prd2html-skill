#!/bin/bash
#
# PRD2HTML — 入口脚本
# 该技能主要由 AI 引擎根据 SKILL.md 指令执行。
# 此脚本作为 SkillHub 标准结构的入口占位。
#
# 用法: ./scripts/run.sh <prd_path> [style]
#
# 参数:
#   prd_path  PRD文档路径（.pdf/.md/.txt）
#   style     可选，指定视觉风格 (apple|linear|stripe|notion|figma|airbnb|wechat|vercel-dev|vercel-geist)

echo "🔄 PRD2HTML Skill — AI驱动执行中..."
echo "📄 PRD路径: ${1:-（未指定）}"
echo "🎨 风格: ${2:-（自动匹配）}"

if [ -z "$1" ]; then
  echo ""
  echo "⚠️  请指定PRD文档路径:"
  echo "   ./scripts/run.sh path/to/prd.pdf [style]"
  echo ""
  echo "   可用风格: apple, linear, stripe, notion, figma, airbnb, wechat, vercel-dev, vercel-geist"
  exit 1
fi

echo ""
echo "✅ 已在 WorkBuddy 环境中激活 PRD2HTML 技能。"
echo "   AI 引擎会自动读取 SKILL.md 执行完整工作流。"
