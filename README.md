# 🧩 portfolio-project-template

<div align="center">

[![Runtime](https://img.shields.io/badge/runtime-Bash%20Tooling-4eaa25.svg)](#)
[![Template](https://img.shields.io/badge/template-GitHub%20Starter-111827.svg)](#)
[![Type](https://img.shields.io/badge/type-Portfolio%20Scaffold-2ea44f.svg)](#)

**一个用于固定 GitHub 项目 README 风格和初始化流程的模板仓库**

把 README 母版、项目脚手架、AI 规则和新仓库创建脚本收敛到一个统一入口里。

</div>

---

## 📖 项目简介

`portfolio-project-template` 是你未来新建 GitHub 项目时的 **统一模板源**。

它解决的问题不是“README 不会写”，而是：

- 每个新项目 README 风格不统一
- 项目一多之后，仓库首页呈现不成体系
- AI 每次都要重新猜 README 结构
- 新项目初始化流程重复劳动太多
- 本地创建和 GitHub 创建之间没有统一入口

这个模板仓库的目标，就是把 **README 结构**、**项目初始化脚本**、**默认骨架** 和 **AI 规则** 固定下来，确保你以后新项目默认都走同一套格式。

---

## ✨ 功能特性

- 🧱 **统一 README 母版** - 固定头部、章节顺序、语气和结尾格式
- 🤖 **仓库级 AGENTS 规则** - 让后续 AI 编辑 README 时保持同一结构
- ⚙️ **一键初始化脚本** - 用 `new-portfolio-project` 直接创建本地 / GitHub 新项目
- 📁 **默认项目骨架** - 预置 `docs/`、`src/`、`scripts/`、`assets/` 等基础目录
- 🪪 **基础仓库文件** - 预置 `.gitignore`、`LICENSE`
- ☁️ **GitHub 模板仓库支持** - 可作为 GitHub template repository 复用

---

## 🚀 快速开始

### 1）本地直接创建一个新项目

```bash
new-portfolio-project my-new-repo \
  --title "my-new-repo" \
  --tagline "一个面向某个场景的项目" \
  --summary "把核心问题、价值和输出方式说明清楚。" \
  --runtime "Node.js" \
  --stack "Playwright" \
  --type "Browser Automation Lab"
```

### 2）创建并直接推到 GitHub

```bash
new-portfolio-project my-new-repo \
  --title "my-new-repo" \
  --tagline "一个面向某个场景的项目" \
  --summary "把核心问题、价值和输出方式说明清楚。" \
  --runtime "Python" \
  --stack "FastAPI + SQLite" \
  --type "Portfolio Project" \
  --public
```

### 3）如果想从 GitHub Template 手动创建

也可以直接使用这个仓库作为 GitHub template repository，之后再运行仓库里的初始化脚本或手动补变量。

---

## 📁 目录结构

```bash
portfolio-project-template/
├── README.md
├── scaffold/                    # 新项目默认骨架
│   ├── .gitignore
│   ├── LICENSE
│   ├── assets/
│   ├── docs/
│   ├── scripts/
│   └── src/
├── templates/
│   ├── PROJECT_AGENTS_TEMPLATE.md
│   └── README_PORTFOLIO_TEMPLATE.md
└── scripts/
    └── init-project.sh
```

---

## 🛠️ 技术栈

| 模块 | 技术 |
|------|------|
| 初始化脚本 | Bash |
| README 模板 | Markdown |
| 仓库创建 | Git + GitHub CLI |
| AI 规则 | AGENTS.md |

---

## 📌 使用原则

- 以后所有新仓库的 README 默认从 `templates/README_PORTFOLIO_TEMPLATE.md` 生成
- 以后所有新仓库默认带上 `AGENTS.md`，约束 README 结构不漂移
- 如果没有特殊理由，不要更换 README 的一级章节顺序
- 新项目优先使用 `new-portfolio-project` 创建，而不是手工复制旧仓库

---

<div align="center">

Made for consistent GitHub presentation, reusable project setup, and stable README conventions.

</div>
