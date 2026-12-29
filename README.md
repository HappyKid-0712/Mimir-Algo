# Algorithms · 多平台 × 多语言（C++ / Go / TS / Python）统一刷题仓

专为 **Codeforces (`cf`) / 牛客 (`nowcoder`) / LeetCode (`leetcode`) / 洛谷 (`luogu`)** 设计，支持**同一道题用多种语言实现**且互不触发编译器冲突。

---

## 1. 目录结构

> Go 编译器规定：**同目录不能有两个 `func main()`，也不能把 `.cpp` 和 `.go` 混在同一文件夹**（会触发 cgo 报错）。按 `语言/平台/题号` 对齐镜像，既保证四语言智能提示零报错，又能用完全统一的题号一一对应：

```text
algorithms/
├── new.sh                    # 一键开题脚本（自动生成四语言或指定语言模板）
├── pyproject.toml            # Ruff 配置（保留刷题预导入 & 允许 l/r 单字母变量）
├── cpp/                      # C++20（已内置 macOS 版 <bits/stdc++.h> 万能头）
│   └── {cf,nowcoder,leetcode,luogu}/<题号>.cpp
├── go/                       # Go 1.24（独立 go.mod，每题独立子目录防 main 冲突）
│   └── {cf,nowcoder,leetcode,luogu}/<题号>/main.go
├── ts/                       # TypeScript（Node 26 原生直跑，同目录零变量重名冲突）
│   └── {cf,nowcoder,leetcode,luogu}/<题号>.ts
└── py/                       # Python 3.13（内置高速读写与 LeetCode 常用导入）
    └── {cf,nowcoder,leetcode,luogu}/<题号>.py
```

---

## 2. 日常刷题最快工作流

### 第一步：开题

```zsh
# 1. 还不知道题型时直接开题（笔记自动建在 Obsidian 的 algo/待分类/，做完按 Shift+Cmd+M 归入任意题型目录不断链）：
./new.sh cf 2050A

# 2. 按专题题单刷题时，直接加 -t 指定题型目录和标签：
./new.sh lc 0015_3sum cpp go -t 双指针

# 3. 先只写 C++，以后补写 Go / Python（哪怕笔记已经被移入某题型目录或加上了中文后缀，也会自动找到并追加对应代码块！）：
./new.sh lg P1001 cpp
./new.sh lg P1001 go
./new.sh lc p0001_2sum py
```

_(或者你手动新建任意 `.cpp` / `.go` / `.ts` / `.py` 文件，输入 **`acm` 回车** 展开竞赛高速读写模板，输入 **`lc` 回车** 展开 LeetCode 本地调试模板。)_

### 第二步：一键运行与断点调试

- **`Cmd + R`**：一键编译/运行当前打开的代码文件（底部终端直接粘贴样例输入回车，跑完按 `Ctrl + D` 结束 EOF）。
- **`F5`**：对当前打开的 C++ / Go / TS / Python 文件直接启动断点单步调试（`F9` 打断点）。
- **浏览器抓题（CPH 插件）**：在 CF / 洛谷 / 牛客网页点 Competitive Companion 插件图标，选择保存到对应的 `cpp/cf/` 等目录，左侧 CPH 面板自动跑全部样例对比。
