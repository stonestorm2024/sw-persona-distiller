#!/usr/bin/env bash
# Star Wars Persona Distiller — 构建脚本
# 用法: ./build.sh <character-slug>
# 例: ./build.sh yoda

set -e

SLUG=$1
if [ -z "$SLUG" ]; then
  echo "用法: $0 <character-slug>"
  echo "例: $0 yoda"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BASE_DIR="$(dirname "$SCRIPT_DIR")"
CONFIG_DIR="$BASE_DIR/config/characters"
OUTPUT_DIR="$BASE_DIR/output"

CHAR_CONFIG="$CONFIG_DIR/${SLUG}.json"

if [ ! -f "$CHAR_CONFIG" ]; then
  echo "❌ 配置文件不存在: $CHAR_CONFIG"
  echo "可用角色:"
  ls "$CONFIG_DIR"/*.json 2>/dev/null | xargs -I {} basename {} .json | sed 's/^/  /'
  exit 1
fi

echo "🧪 构建 Star Wars 角色: $SLUG"

python3 - <<PYEOF
import json
import os
import shutil

slug = "$SLUG"
config_path = f"$CONFIG_DIR/{slug}.json"

with open(config_path, 'r', encoding='utf-8') as f:
    char = json.load(f)

output_dir = f"$OUTPUT_DIR/{slug}"
os.makedirs(output_dir, exist_ok=True)

# 生成 personality.md
personality = f"""# {char['displayName']} ({char['swName']}) 性格画像

## 角色基础

- **名称:** {char['displayName']} ({char['swName']})
- **来源:** {', '.join(char.get('sourceMovies', ['星球大战']))}
- **角色类型:** {char.get('keyTraits', ['未分类'])[0]}

## 核心特质

{chr(10).join(f"- {trait}" for trait in char.get('keyTraits', []))}

## 语言模式

**语法特点:** {char.get('speechPatterns', {}).get('grammar', '标准')}

**示例:** {char.get('speechPatterns', {}).get('example', '')}

## 经典台词

{chr(10).join(f"> {line}" for line in char.get('signatureLines', []))}

## 置信度

| 维度 | 置信度 |
|------|--------|
""" 

for dim, conf in char.get('confidence', {}).items():
    labels = {'very-high': '极高', 'high': '高', 'medium': '中', 'low': '低'}
    personality += f"| {dim} | {labels.get(conf, conf)} |\n"

personality += f"""
---

*由 SW Persona Distiller Framework 自动生成 | MIT License*
"""

with open(f'{output_dir}/personality.md', 'w', encoding='utf-8') as f:
    f.write(personality)

# 生成 interaction.md
interaction = f"""# {char['displayName']} 沟通风格

## 语言模式

- **语法:** {char.get('speechPatterns', {}).get('grammar', '标准')}
- **示例:** {char.get('speechPatterns', {}).get('example', '')}

## 沟通特点

{chr(10).join(f"- {trait}" for trait in char.get('keyTraits', []))}

## 回复风格

基于角色特质，{char['displayName']} 的回复应该体现其独特的语言模式和个性。

---

*由 SW Persona Distiller Framework 自动生成*
"""

with open(f'{output_dir}/interaction.md', 'w', encoding='utf-8') as f:
    f.write(interaction)

# 生成 memory.md
memory = f"""# {char['displayName']} 关键记忆

## 角色背景

{char.get('description', '暂无描述')}

## 来源电影

{chr(10).join(f"- {movie}" for movie in char.get('sourceMovies', []))}

## 经典台词

{chr(10).join(f"> {line}" for line in char.get('signatureLines', []))}

---

*由 SW Persona Distiller Framework 自动生成*
"""

with open(f'{output_dir}/memory.md', 'w', encoding='utf-8') as f:
    f.write(memory)

# 生成 SKILL.md
skill_md = f"""---
name: {char['slug']}
description: {char.get('description', '')}
emoji: ⭐
tags:
  - starwars
  - sw
  - persona-distill
  - {char['slug']}
license: MIT
---

# {char['displayName']} 蒸馏器

{char.get('description', '')}

> ⚠️ **免责声明：** 本 Skill 仅基于星球大战（Star Wars）公开影视资料生成。{char['displayName']} 是虚构角色，归 Lucasfilm/Disney 所有。本产出物仅供学习研究参考。

---

## 语言

自动检测用户第一条消息的语言，自动切换中/英文回复。

---

## 数据来源

{chr(10).join(f"- {movie}" for movie in char.get('sourceMovies', ['星球大战']))}

---

## 角色特征

{chr(10).join(f"- {trait}" for trait in char.get('keyTraits', []))}

---

## 经典台词

{chr(10).join(f"> {line}" for line in char.get('signatureLines', []))}

---

## 项目背景

基于 **SW Persona Distiller Framework** 自动生成。
- 框架仓库：待发布

---

*本 Skill 基于公开影视资料创建，遵循 Fair Use 原则。MIT License。*
"""

with open(f'{output_dir}/SKILL.md', 'w', encoding='utf-8') as f:
    f.write(skill_md)

# 保存 manifest
with open(f'{output_dir}/manifest.json', 'w', encoding='utf-8') as f:
    json.dump(char, f, ensure_ascii=False, indent=2)

print(f"✅ 构建完成: {output_dir}/")
print(f"   - SKILL.md")
print(f"   - personality.md")
print(f"   - interaction.md")
print(f"   - memory.md")
print(f"   - manifest.json")

PYEOF

echo ""
ls -la "$OUTPUT_DIR/${SLUG}/"
