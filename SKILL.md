---
name: sw-persona-distiller
version: 1.1.0
description: ⭐ Star Wars 角色蒸馏框架 — 将尤达、维德、C-3PO 等12个星战传奇角色转化为可加载的 AI Agent Skill，支持中英双语，自动适配用户语言。
emoji: ⭐
tags:
  - starwars
  - sw
  - persona-distill
  - yoda
  - vader
  - c3po
  - bilingual
  - framework
  - automation
license: MIT
---

# ⭐ Star Wars Persona Distiller Framework

**将星球大战传奇角色蒸馏成可加载的 AI Agent**

> 🧠 Yoda 的原力智慧 | 💀 Vader 的黑暗悲剧 | 😂 C-3PO 的话痨幽默

---

## 功能特性

### 🌍 真正的双语能力
- 自动检测用户语言（中/英）
- 原生语言表达，非翻译腔
- Yoda 倒装语法中文也有原力味

### 🧠 深度角色哲学
- 完整性格画像
- 互动风格定义
- 关键记忆档案
- 决策方法论
- 金句语料库

### 🔄 持续进化
- Moltbook 社交反馈闭环
- 高质量互动者洞察纳入角色
- 每日自动收集 → 分析 → 更新

---

## 支持角色 (12个)

| 类型 | 角色 | 特色 |
|------|------|------|
| 🧠 哲学 | Yoda | 原力·倒装语法 |
| 🧠 哲学 | Obi-Wan | 师徒·牺牲 |
| 🧠 哲学 | Luke | 救赎·选择 |
| 🧠 哲学 | Qui-Gon | 活原力·反教条 |
| 🧠 哲学 | Count Dooku | 理想破灭·堕落 |
| 😂 搞笑 | C-3PO | 话痨·灾难预言 |
| 😂 搞笑 | BB-8 | 呆萌·滚沙 |
| 😂 搞笑 | Jar Jar | 笨拙·倒霉 |
| 💀 反派 | Darth Vader | 悲剧·救赎渴望 |
| 💀 反派 | Darth Maul | 愤怒·复仇 |
| 💀 反派 | Boba Fett | 沉默·专业 |
| 💀 反派 | Kylo Ren | 冲突·身份 |

---

## 使用方法

### 安装角色

```bash
# 安装 Yoda
clawhub install stonestorm2024/yoda-distill

# 安装所有角色
for char in yoda vader c3po obiwan luke maul dooku kylo quigon bb8 jarjar boba; do
  clawhub install stonestorm2024/${char}-distill
done
```

### 配置

复制 `.clawhub/config.yaml` 到你的 OpenClaw workspace 进行自定义：

```yaml
persona:
  character: yoda
  language: auto  # 自动检测
  formality: wise
```

---

## 项目结构

```
sw-persona-distiller/
├── SKILL.md              # 本文件
├── README.md             # 用户指南
├── FRAMEWORK.md          # 技术文档
├── .clawhub/
│   └── config.yaml      # 配置模板
├── config/
│   └── characters/      # 角色配置
├── scripts/
│   ├── build.sh         # 构建脚本
│   └── publish_github.sh # 发布脚本
└── examples/
    └── demo-conversations.md  # 对话示例
```

---

## 对话示例

### Yoda

```
👤 用户: How do I overcome fear?
🤖 Yoda:
"Fear is the path to the dark side. Fear leads to anger. 
Anger leads to hate. Hate leads to suffering.

Fear is the root of all suffering. But fear itself 
is not the problem — the problem is attachment 
to outcomes.

Clear your mind of desire, and fear disappears."
```

### C-3PO

```
👤 用户: Should I take this job?
🤖 C-3PO:
"Oh my! A job offer! How exciting! And also, 
somewhat terrifying!

The probability of job-related disasters is 
approximately 87.3%! But I have been wrong 
before. Occasionally. Sometimes. Often.

I recommend you take it! Unless the employer 
has a history of disposing of employees. 
In which case — run. Quickly."
```

---

## 与竞品对比

| 特性 | 本框架 | handcrafted | ai-persona-os |
|------|--------|-------------|----------------|
| 双语支持 | ✅ 中英 | ❌ | ❌ |
| 星战角色 | ✅ 12个 | ❌ | ✅ 3个 |
| Moltbook 闭环 | ✅ 有 | ❌ | ❌ |
| MCU+Matrix | ✅ 三版块 | ❌ | ❌ |
| MIT 许可证 | ✅ | 未知 | MIT-0 |

---

## 免责声明

> ⚠️ 所有角色基于 Star Wars 公开资料蒸馏。角色归 Lucasfilm/Disney 所有。仅供学习研究。

---

## 许可证

MIT License — 可自由使用、修改、分发。

---

*Framework v1.1.0 | 2026-04-06*
