#!/usr/bin/env zsh
# 一键开题 + 自动联动生成/追加 Obsidian 题解笔记（内嵌实时源码，免复制粘贴）
# 用法：
#   ./new.sh cf 2050A                    -> 建三语言代码 + 在 notes/algo/待分类/ 自动建好带源码引用的笔记
#   ./new.sh lc 0015_3sum cpp go -t 双指针 -> 建 cpp+go 代码 + 直接归入 notes/algo/双指针/ 并打上标签
#   ./new.sh lg P1001 ts                 -> 若该题笔记已存在（哪怕已移入某题型目录），自动在笔记末尾追加 TS 源码嵌入块

set -e
ROOT_DIR="${0:A:h}"
NOTES_ALGO_DIR="/Users/6icko6oy/Developer/notes/algo"

if [[ $# -lt 2 ]]; then
  echo "用法: ./new.sh <平台: cf|nk|lc|lg> <题号/名称> [语言: cpp go ts py] [-t 题型目录]"
  echo "示例:"
  echo "  ./new.sh cf 2050A                     # 四语言齐开，笔记先进 algo/待分类/，做完再按题型归档"
  echo "  ./new.sh lc 0015_3sum cpp go -t 双指针 # 指定题型，笔记直接进 algo/双指针/ 并自动打上 双指针 标签"
  echo "  ./new.sh lc p0001_2sum py             # 后续补写新语言，自动找到已有笔记并追加 Python 代码引用"
  echo "  ./new.sh lg P1001 go                  # 后续补写新语言，自动找到已有笔记并追加 Go 代码引用"
  exit 1
fi

RAW_PLAT="${1:l}"
PROB="$2"
shift 2

TOPIC=""
LANGS=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    -t|--topic)
      TOPIC="$2"
      shift 2
      ;;
    *)
      LANGS+=("$1")
      shift
      ;;
  esac
done

case "$RAW_PLAT" in
  cf|codeforces)      PLAT="cf";       PLAT_LABEL="Codeforces" ;;
  nk|nc|nowcoder|牛客) PLAT="nowcoder"; PLAT_LABEL="NowCoder" ;;
  lc|leetcode|力扣)    PLAT="leetcode"; PLAT_LABEL="LeetCode" ;;
  lg|luogu|洛谷)       PLAT="luogu";    PLAT_LABEL="Luogu" ;;
  *)                  PLAT="$RAW_PLAT"; PLAT_LABEL="$RAW_PLAT" ;;
esac

if [[ ${#LANGS[@]} -eq 0 ]]; then
  LANGS=(cpp go ts py)
fi

CREATED_FILES=()
EMBED_BLOCKS=""

append_embed_block() {
  local lang_title="$1"
  local embed_lang="$2"
  local rel_code_path="$3"
  local abs_code_path="$ROOT_DIR/$rel_code_path"
  local block=""
  block+="### ${lang_title}（[在 VS Code 打开](vscode://file${abs_code_path})）"$'\n'
  block+='```'"${embed_lang}"$'\n'
  block+="PATH: \"vault://code/${rel_code_path}\""$'\n'
  block+='```'$'\n\n'
  EMBED_BLOCKS+="$block"
}

for L in "${LANGS[@]}"; do
  case "${L:l}" in
    cpp|c++)
      REL="cpp/$PLAT/${PROB}.cpp"
      TARGET="$ROOT_DIR/$REL"
      mkdir -p "${TARGET:h}"
      if [[ ! -f "$TARGET" ]]; then
        if [[ "$PLAT" == "leetcode" ]]; then
          cat << 'EOF' > "$TARGET"
#include <bits/stdc++.h>
using namespace std;

class Solution {
public:
    
};

int main() {
    Solution sol;
    return 0;
}
EOF
        else
          cat << 'EOF' > "$TARGET"
#include <bits/stdc++.h>
using namespace std;
using i64 = long long;

void solve() {
    
}

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    int t = 1;
    // cin >> t;
    while (t--) solve();
    return 0;
}
EOF
        fi
        echo "✅ 已创建 C++: $REL"
      else
        echo "⏭️ 已存在(未覆盖): $REL"
      fi
      CREATED_FILES+=("$TARGET")
      append_embed_block "C++" "embed-cpp" "$REL"
      ;;

    go|golang)
      REL="go/$PLAT/${PROB}/main.go"
      TARGET="$ROOT_DIR/$REL"
      mkdir -p "${TARGET:h}"
      if [[ ! -f "$TARGET" ]]; then
        if [[ "$PLAT" == "leetcode" ]]; then
          cat << 'EOF' > "$TARGET"
package main

import "fmt"



func main() {
	fmt.Println("ready")
}
EOF
        else
          cat << 'EOF' > "$TARGET"
package main

import (
	"bufio"
	"fmt"
	"os"
)

func solve(in *bufio.Reader, out *bufio.Writer) {
	_ = fmt.Fscan
}

func main() {
	in := bufio.NewReaderSize(os.Stdin, 1<<20)
	out := bufio.NewWriterSize(os.Stdout, 1<<20)
	defer out.Flush()

	t := 1
	// fmt.Fscan(in, &t)
	for ; t > 0; t-- {
		solve(in, out)
	}
}
EOF
        fi
        echo "✅ 已创建 Go : $REL"
      else
        echo "⏭️ 已存在(未覆盖): $REL"
      fi
      CREATED_FILES+=("$TARGET")
      append_embed_block "Go" "embed-go" "$REL"
      ;;

    ts|typescript)
      REL="ts/$PLAT/${PROB}.ts"
      TARGET="$ROOT_DIR/$REL"
      mkdir -p "${TARGET:h}"
      if [[ ! -f "$TARGET" ]]; then
        if [[ "$PLAT" == "leetcode" ]]; then
          cat << 'EOF' > "$TARGET"


// 本地测试区（提交 LeetCode 时只复制上方函数即可）
console.log("ready");
EOF
        else
          cat << 'EOF' > "$TARGET"
import { readFileSync } from "node:fs";

const buf = readFileSync(0, "utf8");
let pos = 0;
function next(): string {
  while (pos < buf.length && buf.charCodeAt(pos) <= 32) pos++;
  const start = pos;
  while (pos < buf.length && buf.charCodeAt(pos) > 32) pos++;
  return buf.slice(start, pos);
}
const nextInt = (): number => Number(next());
const nextBig = (): bigint => BigInt(next());

const out: string[] = [];
function solve(): void {
  
}

let t = 1;
// t = nextInt();
while (t--) solve();
if (out.length) process.stdout.write(out.join("\n") + "\n");
EOF
        fi
        echo "✅ 已创建 TS : $REL"
      else
        echo "⏭️ 已存在(未覆盖): $REL"
      fi
      CREATED_FILES+=("$TARGET")
      append_embed_block "TypeScript" "embed-typescript" "$REL"
      ;;

    py|python|py3)
      REL="py/$PLAT/${PROB}.py"
      TARGET="$ROOT_DIR/$REL"
      mkdir -p "${TARGET:h}"
      if [[ ! -f "$TARGET" ]]; then
        if [[ "$PLAT" == "leetcode" ]]; then
          cat << 'EOF' > "$TARGET"
from collections import Counter, defaultdict, deque
from functools import cache
import bisect
import heapq
import math
from typing import Dict, List, Optional, Set, Tuple


class Solution:
    pass


if __name__ == "__main__":
    sol = Solution()
    print("ready")
EOF
        else
          cat << 'EOF' > "$TARGET"
import sys

sys.setrecursionlimit(200000)


def solve(it) -> None:
    pass


def main() -> None:
    data = sys.stdin.read().split()
    if not data:
        return
    it = iter(data)
    t = 1
    # t = int(next(it))
    for _ in range(t):
        solve(it)


if __name__ == "__main__":
    main()
EOF
        fi
        echo "✅ 已创建 Py : $REL"
      else
        echo "⏭️ 已存在(未覆盖): $REL"
      fi
      CREATED_FILES+=("$TARGET")
      append_embed_block "Python" "embed-python" "$REL"
      ;;

    *)
      echo "⚠️ 未知语言: $L (支持: cpp / go / ts / py)"
      ;;
  esac
done

# 自动联动 Obsidian 笔记库（即使笔记已被移动到任意题型文件夹也能精准找到！）
if [[ -d "$NOTES_ALGO_DIR" ]]; then
  NOTE_STEM="${PLAT}-${PROB}"
  EXISTING_NOTE="$(find "$NOTES_ALGO_DIR" -type f -name "${NOTE_STEM}*.md" 2>/dev/null | head -n 1)"

  if [[ -n "$EXISTING_NOTE" ]]; then
    # 逐个检查是否已包含该代码路径，未包含才追加
    for L in "${LANGS[@]}"; do
      case "${L:l}" in
        cpp|c++)       REL="cpp/$PLAT/${PROB}.cpp";       TITLE="C++";        EL="embed-cpp" ;;
        go|golang)     REL="go/$PLAT/${PROB}/main.go";    TITLE="Go";         EL="embed-go" ;;
        ts|typescript) REL="ts/$PLAT/${PROB}.ts";         TITLE="TypeScript"; EL="embed-typescript" ;;
        py|python|py3) REL="py/$PLAT/${PROB}.py";         TITLE="Python";     EL="embed-python" ;;
        *) continue ;;
      esac
      if ! grep -q "vault://code/${REL}" "$EXISTING_NOTE"; then
        {
          echo ""
          echo "### ${TITLE}（[在 VS Code 打开](vscode://file${ROOT_DIR}/${REL})）"
          echo '```'"${EL}"
          echo "PATH: \"vault://code/${REL}\""
          echo '```'
        } >> "$EXISTING_NOTE"
        echo "📝 已向已有 Obsidian 笔记追加 ${TITLE} 引用: ${EXISTING_NOTE#$NOTES_ALGO_DIR/}"
      fi
    done
  else
    SUBDIR="${TOPIC:-待分类}"
    TARGET_NOTE="$NOTES_ALGO_DIR/$SUBDIR/${NOTE_STEM}.md"
    mkdir -p "${TARGET_NOTE:h}"
    TODAY="$(date +%Y-%m-%d)"
    {
      echo "---"
      echo "date: \"${TODAY}\""
      echo "platform: \"${PLAT_LABEL}\""
      echo "review: false"
      if [[ -n "$TOPIC" ]]; then
        echo "tags:"
        echo "  - ${TOPIC}"
      else
        echo "tags: []"
      fi
      echo "---"
      echo ""
      echo "## 思路"
      echo "- "
      echo ""
      echo "## 坑点"
      echo "- "
      echo ""
      echo "## 代码"
      echo ""
      printf "%s" "$EMBED_BLOCKS"
    } > "$TARGET_NOTE"
    echo "📝 已自动生成 Obsidian 题解笔记: algo/${TARGET_NOTE#$NOTES_ALGO_DIR/}"
  fi
fi

if command -v code >/dev/null 2>&1 && [[ ${#CREATED_FILES[@]} -gt 0 ]]; then
  code "${CREATED_FILES[@]}"
fi
