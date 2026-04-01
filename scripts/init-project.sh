#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE_FILE="$ROOT_DIR/templates/README_PORTFOLIO_TEMPLATE.md"
AGENTS_TEMPLATE="$ROOT_DIR/templates/PROJECT_AGENTS_TEMPLATE.md"
SCAFFOLD_DIR="$ROOT_DIR/scaffold"

DEFAULT_DEST_ROOT="/home/baiyuxi/workspace/workspace"
DEFAULT_OWNER="AgentSmithClaw"

usage() {
  cat <<'EOF'
Usage:
  init-project.sh <repo_name> [options]

Options:
  --title <title>             README 标题，默认使用 repo 名
  --tagline <text>            README 顶部一句话定位
  --summary <text>            README 顶部补充说明
  --runtime <text>            Runtime badge 和技术栈
  --stack <text>              Stack badge 和技术栈
  --type <text>               Type badge 和技术栈
  --made-for <text>           README 底部 Made for 文案
  --description <text>        GitHub 仓库描述
  --path <dir>                项目创建根目录，默认 /home/baiyuxi/workspace/workspace
  --owner <owner>             GitHub owner，默认 AgentSmithClaw
  --github                    创建 GitHub 仓库，默认 private
  --public                    创建并推送到公开 GitHub 仓库
  --private                   创建并推送到私有 GitHub 仓库
  --topic <topic>             GitHub topic，可多次传入
  --force                     允许目标目录已存在但为空
  --skip-initial-commit       不自动提交初始 commit
  -h, --help                  显示帮助

Examples:
  init-project.sh my-repo \
    --title "my-repo" \
    --tagline "一个面向某个场景的项目" \
    --summary "把核心问题、价值和输出方式说明清楚。" \
    --runtime "Python" \
    --stack "FastAPI + SQLite" \
    --type "Portfolio Project"

  init-project.sh my-repo \
    --title "my-repo" \
    --tagline "一个面向某个场景的项目" \
    --summary "把核心问题、价值和输出方式说明清楚。" \
    --runtime "Node.js" \
    --stack "Playwright" \
    --type "Browser Automation Lab" \
    --public
EOF
}

escape_sed() {
  printf '%s' "$1" | sed -e 's/[\/&]/\\&/g'
}

badge_escape() {
  local value="$1"
  value="${value// /%20}"
  value="${value//\//%2F}"
  value="${value//+/%2B}"
  value="${value//#/%23}"
  value="${value//:/%3A}"
  value="${value//&/%26}"
  value="${value//\?/%3F}"
  printf '%s' "$value"
}

render_template() {
  local source_file="$1"
  local target_file="$2"

  sed \
    -e "s/{{REPO_NAME}}/$(escape_sed "$REPO_NAME")/g" \
    -e "s/{{PROJECT_TITLE}}/$(escape_sed "$PROJECT_TITLE")/g" \
    -e "s/{{PROJECT_TAGLINE}}/$(escape_sed "$PROJECT_TAGLINE")/g" \
    -e "s/{{PROJECT_SUMMARY}}/$(escape_sed "$PROJECT_SUMMARY")/g" \
    -e "s/{{PROJECT_RUNTIME}}/$(escape_sed "$PROJECT_RUNTIME")/g" \
    -e "s/{{PROJECT_STACK}}/$(escape_sed "$PROJECT_STACK")/g" \
    -e "s/{{PROJECT_TYPE}}/$(escape_sed "$PROJECT_TYPE")/g" \
    -e "s/{{BADGE_RUNTIME}}/$(escape_sed "$(badge_escape "$PROJECT_RUNTIME")")/g" \
    -e "s/{{BADGE_STACK}}/$(escape_sed "$(badge_escape "$PROJECT_STACK")")/g" \
    -e "s/{{BADGE_TYPE}}/$(escape_sed "$(badge_escape "$PROJECT_TYPE")")/g" \
    -e "s/{{MADE_FOR}}/$(escape_sed "$MADE_FOR")/g" \
    "$source_file" > "$target_file"
}

ensure_empty_or_missing_dir() {
  local dir="$1"
  local allow_existing="$2"

  if [[ -d "$dir" ]]; then
    if [[ "$allow_existing" -eq 1 ]]; then
      if find "$dir" -mindepth 1 -maxdepth 1 | read -r _; then
        echo "❌ 目标目录已存在且非空: $dir" >&2
        exit 1
      fi
    else
      echo "❌ 目标目录已存在: $dir" >&2
      exit 1
    fi
  fi
}

REPO_NAME=""
PROJECT_TITLE=""
PROJECT_TAGLINE="一个面向某个场景的项目"
PROJECT_SUMMARY="把核心问题、价值和输出方式说明清楚。"
PROJECT_RUNTIME="Your Runtime"
PROJECT_STACK="Your Stack"
PROJECT_TYPE="Portfolio Project"
MADE_FOR="portfolio, product thinking, and execution"
GITHUB_DESCRIPTION=""
DEST_ROOT="$DEFAULT_DEST_ROOT"
OWNER="$DEFAULT_OWNER"
CREATE_GITHUB=0
VISIBILITY=""
FORCE=0
SKIP_INITIAL_COMMIT=0
TOPICS=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --title)
      PROJECT_TITLE="$2"
      shift 2
      ;;
    --tagline)
      PROJECT_TAGLINE="$2"
      shift 2
      ;;
    --summary)
      PROJECT_SUMMARY="$2"
      shift 2
      ;;
    --runtime)
      PROJECT_RUNTIME="$2"
      shift 2
      ;;
    --stack)
      PROJECT_STACK="$2"
      shift 2
      ;;
    --type)
      PROJECT_TYPE="$2"
      shift 2
      ;;
    --made-for)
      MADE_FOR="$2"
      shift 2
      ;;
    --description)
      GITHUB_DESCRIPTION="$2"
      shift 2
      ;;
    --path)
      DEST_ROOT="$2"
      shift 2
      ;;
    --owner)
      OWNER="$2"
      shift 2
      ;;
    --github)
      CREATE_GITHUB=1
      shift
      ;;
    --public)
      CREATE_GITHUB=1
      VISIBILITY="public"
      shift
      ;;
    --private)
      CREATE_GITHUB=1
      VISIBILITY="private"
      shift
      ;;
    --topic)
      TOPICS+=("$2")
      shift 2
      ;;
    --force)
      FORCE=1
      shift
      ;;
    --skip-initial-commit)
      SKIP_INITIAL_COMMIT=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo "❌ 未知参数: $1" >&2
      usage
      exit 1
      ;;
    *)
      if [[ -z "$REPO_NAME" ]]; then
        REPO_NAME="$1"
      else
        echo "❌ 多余参数: $1" >&2
        usage
        exit 1
      fi
      shift
      ;;
  esac
done

if [[ -z "$REPO_NAME" ]]; then
  usage
  exit 1
fi

if [[ -z "$PROJECT_TITLE" ]]; then
  PROJECT_TITLE="$REPO_NAME"
fi

if [[ -z "$VISIBILITY" && "$CREATE_GITHUB" -eq 1 ]]; then
  VISIBILITY="private"
fi

DEST_DIR="$DEST_ROOT/$REPO_NAME"
ensure_empty_or_missing_dir "$DEST_DIR" "$FORCE"

mkdir -p "$DEST_DIR"
cp -R "$SCAFFOLD_DIR"/. "$DEST_DIR"/
render_template "$TEMPLATE_FILE" "$DEST_DIR/README.md"
render_template "$AGENTS_TEMPLATE" "$DEST_DIR/AGENTS.md"

if [[ ! -d "$DEST_DIR/.git" ]]; then
  git -C "$DEST_DIR" init -b main >/dev/null
fi

if [[ "$SKIP_INITIAL_COMMIT" -eq 0 ]]; then
  git -C "$DEST_DIR" add .
  git -C "$DEST_DIR" commit -m "chore: bootstrap project from portfolio template" >/dev/null
fi

if [[ "$CREATE_GITHUB" -eq 1 ]]; then
  if [[ -z "$GITHUB_DESCRIPTION" ]]; then
    GITHUB_DESCRIPTION="$PROJECT_TAGLINE"
  fi

  gh repo create "$OWNER/$REPO_NAME" \
    "--$VISIBILITY" \
    --source "$DEST_DIR" \
    --remote origin \
    --push \
    --description "$GITHUB_DESCRIPTION"

  if [[ "${#TOPICS[@]}" -gt 0 ]]; then
    topic_args=()
    for topic in "${TOPICS[@]}"; do
      topic_args+=(--add-topic "$topic")
    done
    gh repo edit "$OWNER/$REPO_NAME" "${topic_args[@]}"
  fi
fi

echo "✅ 项目已创建: $DEST_DIR"
if [[ "$CREATE_GITHUB" -eq 1 ]]; then
  echo "✅ GitHub 仓库已创建: https://github.com/$OWNER/$REPO_NAME"
fi
