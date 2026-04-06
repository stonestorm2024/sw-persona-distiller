# Star Wars Persona Distiller — 框架技术文档

## 架构概述

```
┌─────────────────────────────────────────────────────────────┐
│          Star Wars Persona Distiller                    │
│                    框架架构                            │
├───────────────────────────────────────────────────────┤
│                                                        │
│  ┌──────────────┐    ┌──────────────┐                 │
│  │ config/      │ → │ output/      │ → 角色包输出     │
│  │ characters/  │    │ <char>-dist/ │                 │
│  │ <char>.json │    │ SKILL.md     │                 │
│  └──────────────┘    │ personality  │                 │
│                       │ interaction  │                 │
│                       │ memory       │                 │
│                       │ quotes       │                 │
│                       └──────────────┘                 │
│                              ↓                         │
│  ┌──────────────────────────────────────────────┐     │
│  │  scripts/                                     │     │
│  │  ├── build.sh         — 构建角色包             │     │
│  │  └── publish_github.sh — 发布到 GitHub         │     │
│  └──────────────────────────────────────────────┘     │
│                              ↓                         │
│  ┌──────────────────────────────────────────────┐     │
│  │  ClawHub + OpenClaw Agent System           │     │
│  │  用户通过 OpenClaw 加载并与角色对话          │     │
│  └──────────────────────────────────────────────┘     │
│                              ↓                         │
│  ┌──────────────────────────────────────────────┐     │
│  │  Moltbook 社交反馈闭环                       │     │
│  │  收集评论 → 分析洞察 → 完善档案 → 重新发布   │     │
│  └──────────────────────────────────────────────┘     │
│                                                        │
└──────────────────────────────────────────────────────┘
```

---

## 角色配置 JSON Schema

```json
{
  "slug": "yoda",
  "displayName": "Yoda",
  "swName": "尤达大师",
  "description": "绝地大师...",
  "sourceMovies": ["星球大战1", "星球大战2", ...],
  "keyTraits": ["倒装语法", "原力哲学", ...],
  "dimensions": {
    "personality": true,
    "interaction": true,
    "memory": true,
    "procedure": false
  },
  "confidence": {
    "personality": "very-high",
    "interaction": "very-high",
    "memory": "high",
    "procedure": "medium"
  },
  "signatureLines": [
    "Do or do not. There is no try.",
    "Fear is the path to the dark side..."
  ],
  "speechPatterns": {
    "grammar": "倒装/省略主语",
    "example": "Strongest in the Force, am I."
  }
}
```

---

## 置信度等级

| 等级 | 说明 | 使用场景 |
|------|------|---------|
| `very-high` | 影视资料充分 | 核心性格、经典台词 |
| `high` | 有明确资料 | 互动风格、记忆 |
| `medium` | 资料有限 | 决策方法论 |
| `low` | 需要推测 | 特殊场景处理 |

---

## 档案文件说明

| 文件 | 必需 | 说明 |
|------|------|------|
| `SKILL.md` | ✅ | OpenClaw 入口文件 |
| `personality.md` | ✅ | 性格画像 |
| `interaction.md` | ✅ | 沟通风格 |
| `memory.md` | ✅ | 背景记忆 |
| `quotes.md` | ✅ | 金句语料 |
| `procedure.md` | ⚠️ | 决策方法（可选）|
| `manifest.json` | ✅ | 角色元数据 |

---

## 构建流程

### 1. 配置角色

在 `config/characters/<角色>.json` 创建配置。

### 2. 运行构建

```bash
./scripts/build.sh <角色>
```

构建脚本会：
1. 读取 `config/characters/<角色>.json`
2. 生成 `personality.md`
3. 生成 `interaction.md`
4. 生成 `memory.md`
5. 生成 `quotes.md`
6. 生成 `SKILL.md`（主入口）
7. 生成 `manifest.json`

### 3. 发布

```bash
./scripts/publish_github.sh <角色>-distill
```

---

## Moltbook 社交闭环

```
Moltbook 帖子
    ↓
收集评论（自动）
    ↓
分析高质量互动者（karma > 50）
    ↓
提取新洞察到 personality.md
    ↓
推送到 GitHub
    ↓
等待用户新评论
```

---

## 与 MCU/Matrix 框架的关系

| 框架 | 角色来源 | 状态 |
|------|---------|------|
| `mcu-persona-distiller` | 漫威 MCU | 15+ 角色 |
| `sw-persona-distiller` | 星战 SW | 12 角色 |
| `mcu-persona-distiller` | 黑客帝国 | 6 角色 |

三个框架共享相同的架构设计。

---

## 技术栈

- **构建**: Bash + Python
- **发布**: GitHub API + ClawHub CLI
- **社交**: Moltbook API
- **自动化**: Cron + Shell Scripts

---

*文档版本: 1.1.0 | 最后更新: 2026-04-06*
