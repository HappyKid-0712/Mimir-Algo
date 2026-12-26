#!/usr/bin/env zsh
# 一键开题脚本：支持同一道题同时或分批创建 C++ / Go / TypeScript 代码文件
# 用法：
#   ./new.sh cf 2050A             -> 在 cf 下同时生成 2050A 的 cpp + go + ts 三个文件
#   ./new.sh lg P1001 cpp go      -> 在 luogu 下只生成 P1001 的 cpp 和 go 文件
#   ./new.sh nk BM1 ts            -> 在 nowcoder 下追加/生成 BM1 的 ts 文件
#   ./new.sh lc 0001_two_sum      -> 在 leetcode 下生成三语言的 LeetCode 核心代码模板

set -e
ROOT_DIR="${0:A:h}"

if [[ $# -lt 2 ]]; then
  echo "用法: ./new.sh <平台: cf|nk|lc|lg> <题号/名称> [语言: cpp go ts (默认三语言全建)]"
  echo "示例:"
  echo "  ./new.sh cf 2050A           # Codeforces 2050A (同时建 cpp + go + ts)"
  echo "  ./new.sh lg P1001 cpp       # 洛谷 P1001 (先只建 cpp，以后想用 go 再跑 ./new.sh lg P1001 go)"
  echo "  ./new.sh nk NC1 go ts       # 牛客 NC1 (建 go + ts)"
  echo "  ./new.sh lc 0001_two_sum    # LeetCode 第1题 (自动套用 LeetCode 函数模板)"
  exit 1
fi

RAW_PLAT="${1:l}"
PROB="$2"
shift 2

case "$RAW_PLAT" in
  cf|codeforces)      PLAT="cf" ;;
  nk|nc|nowcoder|牛客) PLAT="nowcoder" ;;
  lc|leetcode|力扣)    PLAT="leetcode" ;;
  lg|luogu|洛谷)       PLAT="luogu" ;;
  *)                  PLAT="$RAW_PLAT" ;;
esac

if [[ $# -eq 0 ]]; then
  LANGS=(cpp go ts)
else
  LANGS=("$@")
fi

CREATED_FILES=()

for L in "${LANGS[@]}"; do
  case "${L:l}" in
    cpp|c++)
      TARGET="$ROOT_DIR/cpp/$PLAT/${PROB}.cpp"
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
        echo "✅ 已创建 C++: ${TARGET#$ROOT_DIR/}"
      else
        echo "⏭️ 已存在(未覆盖): ${TARGET#$ROOT_DIR/}"
      fi
      CREATED_FILES+=("$TARGET")
      ;;

    go|golang)
      TARGET="$ROOT_DIR/go/$PLAT/${PROB}/main.go"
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
        echo "✅ 已创建 Go : ${TARGET#$ROOT_DIR/}"
      else
        echo "⏭️ 已存在(未覆盖): ${TARGET#$ROOT_DIR/}"
      fi
      CREATED_FILES+=("$TARGET")
      ;;

    ts|typescript)
      TARGET="$ROOT_DIR/ts/$PLAT/${PROB}.ts"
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
        echo "✅ 已创建 TS : ${TARGET#$ROOT_DIR/}"
      else
        echo "⏭️ 已存在(未覆盖): ${TARGET#$ROOT_DIR/}"
      fi
      CREATED_FILES+=("$TARGET")
      ;;

    *)
      echo "⚠️ 未知语言: $L (支持: cpp / go / ts)"
      ;;
  esac
done

if command -v code >/dev/null 2>&1 && [[ ${#CREATED_FILES[@]} -gt 0 ]]; then
  code "${CREATED_FILES[@]}"
fi
