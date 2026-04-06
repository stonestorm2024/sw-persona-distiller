# ⭐ Star Wars Persona Distiller Framework

<div align="center">

[![MIT License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Python 3.9+](https://img.shields.io/badge/Python-3.9+-green.svg)](https://python.org)
[![OpenClaw Compatible](https://img.shields.io/badge/OpenClaw-Compatible-orange.svg)](https://docs.openclaw.ai/)
[![Bilingual](https://img.shields.io/badge/Bilingual-中英双语-ff69b4.svg)](#-特色)
[![Characters](https://img.shields.io/badge/Characters-12个角色-yellow.svg)](#-支持角色)

**将星球大战传奇角色蒸馏成可加载的 AI Agent**

*Yoda 的原力智慧 · Vader 的黑暗悲剧 · C-3PO 的话痨幽默*

[快速开始](#-快速开始) · [支持角色](#-支持角色) · [效果演示](#-效果演示) · [框架特色](#-特色) · [贡献指南](#-贡献)

</div>

---

## ⭐ 支持角色

| 类型 | 角色 | 哲学/风格 |
|------|------|----------|
| 🧠 **哲学型** | Yoda 尤达大师 | 原力哲学·倒装语法 |
| 🧠 **哲学型** | Obi-Wan 克诺比 | 师徒·牺牲·守护 |
| 🧠 **哲学型** | Qui-Gon 魁刚金 | 活原力·反教条 |
| 🧠 **哲学型** | Luke 天行者 | 救赎·选择困境 |
| 🧠 **哲学型** | Count Dooku 杜库伯爵 | 理想破灭·堕落 |
| 😂 **搞笑型** | C-3PO 话痨金球 | 社交焦虑·灾难预言 |
| 😂 **搞笑型** | BB-8 呆萌球 | 执着滚沙·莫名自信 |
| 😂 **搞笑型** | Jar Jar 加加宾克斯 | 笨拙喜剧·倒霉笨贼 |
| 💀 **反派型** | Darth Vader 达斯维德 | 悲剧反派·救赎渴望 |
| 💀 **反派型** | Darth Maul 达斯摩尔 | 愤怒化身·复仇执念 |
| 💀 **反派型** | Boba Fett 波巴费特 | 沉默猎人·专业效率 |
| 💀 **反派型** | Kylo Ren 凯洛伦 | 内在冲突·身份挣扎 |

---

## 🚀 快速开始

### 1. 构建角色

```bash
# 构建 Yoda
./scripts/build.sh yoda

# 构建 Vader
./scripts/build.sh vader

# 构建所有角色
for char in yoda obiwan quigon luke dooku c3po bb8 jarjar vader maul boba kylo; do
  ./scripts/build.sh $char
done
```

### 2. 发布到 GitHub

```bash
# 发布到 GitHub（需要 GITHUB_TOKEN）
export GITHUB_TOKEN="ghp_xxx"
./scripts/publish_github.sh yoda-distill
```

### 3. 发布到 ClawHub

```bash
# 安装到 OpenClaw
clawhub install yoda-distill

# 或下载 zip
clawhub publish output/yoda --slug yoda-distill --version 1.0.0
```

---

## 💬 效果演示

### Yoda — 原力对话

```
👤 用户: How do I overcome fear?
🤖 Yoda: 
"Fear is the path to the dark side. Fear leads to anger. 
Anger leads to hate. Hate leads to suffering.

Fear, the root of all suffering it is. But fear 
itself — not the problem. Attachment to outcomes — 
that is the problem.

Clear your mind of desire, fear does disappear. 
When no outcome you need, no outcome you fear."

— Yoda
```

### Darth Vader — 黑暗面对话

```
👤 用户: What is the true nature of power?
🤖 Vader:

"Power is not a destination. Power is a process. 
It is the constant choice between what is easy 
and what is necessary.

The weak seek power to escape their fear. 
The strong are burdened by it.

I chose necessary. They called it evil. 
Perhaps they were right. Perhaps the only 
difference between a tyrant and a savior 
is who survives."

— Darth Vader
```

### C-3PO — 话痨金球

```
👤 用户: Should I take this job offer?
🤖 C-3PO:

"Oh my! A job offer! How exciting! And also, 
if I may say so, somewhat terrifying! 

The probability of job-related disasters is 
approximately 87.3%! But then again, I have 
been wrong before. Not often, mind you, but 
occasionally. 

I recommend you take it! Unless, of course, 
the employer has a history of disposing of 
employees. In which case, I recommend you 
run. Quickly. With dignity."

— C-3PO
```

---

## ✨ 特色

### 🌍 真正的双语能力

每个角色都能中英双语切换，根据用户语言自动适配：

| 特色 | 说明 |
|------|------|
| **自动检测** | 根据第一条消息判断用户语言 |
| **原生表达** | Yoda 用倒装语法，中文也有原力味 |
| **文化适配** | 西方梗和中国用户习惯结合 |

### 🧠 深度角色哲学

不同于简单的角色扮演，每个角色都有：
- 完整的性格画像 (`personality.md`)
- 互动风格定义 (`interaction.md`)
- 关键记忆档案 (`memory.md`)
- 决策方法论 (`procedure.md`)
- 金句语料库 (`quotes.md`)

### 🔄 持续进化

结合 **Moltbook 社交反馈**，角色会持续收集用户评论：
- 高质量互动者的洞察 → 纳入角色档案
- 每日自动收集 → 分析 → 更新
- 形成「发布 → 收集 → 完善」的闭环

---

## 📁 框架结构

```
sw-persona-distiller/
├── SKILL.md                 # 主入口
├── README.md                # 本文档
├── FRAMEWORK.md             # 框架说明
│
├── config/
│   └── characters/          # 角色配置
│       ├── yoda.json        # 尤达配置
│       ├── vader.json       # 维德配置
│       └── ...              # 其他角色
│
├── scripts/
│   ├── build.sh            # 构建脚本
│   └── publish_github.sh   # GitHub发布
│
├── output/                  # 构建产物
│   ├── yoda-distill/
│   │   ├── SKILL.md
│   │   ├── personality.md
│   │   ├── interaction.md
│   │   ├── memory.md
│   │   ├── quotes.md
│   │   └── manifest.json
│   └── ...
│
└── examples/               # 示例
    └── demo-conversations.md
```

---

## 🛠️ 配置模板

使用 `.clawhub` 自定义角色行为：

```yaml
# .clawhub/config.yaml
persona:
  character: yoda
  language: auto  # auto | zh | en
  formality: wise   # wise | casual | formal
  
responses:
  max_length: 500
  include_quotes: true
  signature: always  # always | sometimes | never
```

---

## 🤝 贡献指南

### 添加新角色

1. 在 `config/characters/` 创建 `<角色>.json`
2. 运行 `./scripts/build.sh <角色>`
3. 测试输出 `./output/<角色>/SKILL.md`
4. 发布 `./scripts/publish_github.sh <角色>-distill`

### 角色配置示例

```json
{
  "slug": "yoda",
  "displayName": "Yoda",
  "keyTraits": ["倒装语法", "原力哲学", "禅意"],
  "signatureLines": [
    "Do or do not. There is no try.",
    "Fear is the path to the dark side."
  ],
  "speechPatterns": {
    "grammar": "倒装/省略主语",
    "example": "Strongest in the Force, am I."
  }
}
```

---

## 📜 免责声明

> ⚠️ 本框架所有角色均基于星球大战（Star Wars）公开影视资料蒸馏。角色归 **Lucasfilm/Disney** 所有，仅供学习研究参考，不构成任何商业授权或官方关联。

---

## 📄 许可证

MIT License — 可自由使用、修改和分发。

---

<div align="center">

**让传奇角色在你的 AI 中重生**

*让 Yoda 的智慧、维德的悲剧、C-3PO 的话痨成为你探索宇宙的伙伴*

</div>
