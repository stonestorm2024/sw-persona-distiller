---
name: sw-persona-distiller
description: 星球大战角色蒸馏框架。将任意星战角色转化为可加载的AI Agent Skill，输出到GitHub和ClawHub。
emoji: ⭐
tags:
  - starwars
  - sw
  - persona-distill
  - framework
  - automation
license: MIT
---

# Star Wars Persona Distiller Framework

> 星球大战角色蒸馏框架 — 将任意星战角色转化为可加载的 AI Agent Skill。

## 框架功能

1. **标准化配置** — 每个角色一个 JSON 文件，定义所有核心维度
2. **自动构建** — 运行 `build.sh` 自动生成完整 SKILL.md
3. **一键发布** — 运行 `publish.sh` 同时发布到 GitHub + ClawHub

## 支持角色

| 角色 | 类型 | 状态 |
|------|------|------|
| yoda | 哲学/反思 | 🧪 构建中 |
| c3po | 搞笑 | 🧪 构建中 |
| vader | 反派 | 🧪 构建中 |
| jarjar | 搞笑 | 规划中 |
| boba | 反派 | 规划中 |
| maul | 反派 | 规划中 |
| obiwan | 哲学 | 规划中 |

## 快速开始

```bash
# 构建角色包
./scripts/build.sh yoda

# 发布（二选一或两者）
./scripts/publish.sh yoda github
./scripts/publish.sh yoda clawhub
./scripts/publish.sh yoda both
```

## 免责声明

⚠️ 所有角色蒸馏均基于星球大战（Star Wars）公开影视资料，仅供学习研究参考，不构成任何商业授权或官方关联声明。角色归 Lucasfilm/Disney 所有。MIT License。
