# My NeoVim Config
## dependency
1. nerd-font
2. clangd
3. ripgrep
4. fzf
5. keyd
    - source compile
        ```shell
        git clone https://github.com/rvaiya/keyd
        cd keyd
        make && sudo make install
        sudo systemctl enable --now keyd
        ```
    - config
        ```shell
        cp ./extras/keyd/default.conf /etc/keyd/default.conf
        sudo keyd reload
        ```
6. xclip: nvim 和系统的剪切板互通
7. xxd: 查看文件字节布局

## 配置结构

- `init.lua` 控制加载顺序，`lua/config/` 管理选项、自动命令、快捷键和 LSP 公共行为。
- `lua/plugins/init.lua` 用原生 `vim.pack` 注册插件。FZF 在首次调用时加载。
- `lsp/clangd.lua` 定义服务器参数，`after/ftplugin/` 设置 C/C++ 四空格和 Lua 两空格缩进。
- `extras/keyd/default.conf` 是独立的系统键盘配置示例。

使用 Neovim 0.12+ 的原生 `vim.pack` 和 `vim.lsp`。首次安装需要 Git。请将
`nvim-pack-lock.json` 与配置一起保存。已有插件目录中的额外插件可能被
`vim.pack` 自动补回锁文件，更新时请检查差异。

## Tree-sitter 高亮与折叠

原生 `vim.pack` 管理 [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)。
[treesitter.lua](lua/plugins/treesitter.lua) 使用 Neovim 内置 API 高亮 C、C++、Lua、CMake、Make、Bash、JSON 和 YAML。
只有 C/C++ 使用语法树折叠，默认展开。缩进规则和 `Space cf` 的 clangd 格式化保持不变。

### 安装与更新

1. 安装 C 编译器、`curl`、`tar` 和 [Tree-sitter CLI](https://github.com/tree-sitter/tree-sitter/releases) 0.26.1 或更高版本。用 `tree-sitter --version` 确认命令可用。
2. 首次启动需要联网。配置异步安装缺少的 `cpp`、`cmake`、`make`、`bash`、`json`、`yaml`，并自动处理 C++ 对 C 的依赖。Lua 使用内置解析器。安装完成后重新打开文件即可生效。
3. 通过 `vim.pack` 更新插件后执行 `:TSUpdate`，同步解析器版本。缺少 CLI 时跳过自动安装，已有解析器仍可使用。

### 折叠与检查

| 普通模式按键 | 操作 |
| --- | --- |
| `za` | 切换当前代码块的折叠状态 |
| `zc` / `zo` | 折叠或展开当前代码块 |
| `zM` / `zR` | 折叠或展开全部代码块 |

打开 C++ 文件后，用 `:InspectTree` 查看语法树，`:Inspect` 查看光标处的高亮来源。
用 `:setlocal foldmethod? foldexpr?` 确认折叠方式为 `expr`，表达式调用 `vim.treesitter.foldexpr()`。
如未生效，运行 `:checkhealth vim.treesitter`，并用 `:messages` 查看安装日志。

## C/C++ 四空格格式化

[.clang-format](extras/clang-format/.clang-format) 基于 LLVM 风格，使用四个空格缩进，不使用制表符。
要让家目录下的项目默认使用这份配置，在仓库根目录（含 `init.lua` 的目录）执行以下命令。

```sh
ln -s "$PWD/extras/clang-format/.clang-format" "$HOME/.clang-format"
readlink "$HOME/.clang-format"
```

如果 `~/.clang-format` 已存在，请先检查并备份原配置。上面的命令不会覆盖已有文件。
软链接指向仓库中的文件，移动仓库后需要重新创建链接。

打开 C/C++ 文件，等 clangd 挂载后按 `Space cf` 格式化。clangd 从源文件所在目录向上查找格式配置。
如果项目内有更近的 `.clang-format` 或 `_clang-format`，会优先使用项目配置。

## 快捷键速查

**Leader 是空格键。** `Space ff` 表示依次按空格、f、f，`Ctrl+w h` 表示先按 Ctrl+w，松开后再按 h。字母区分大小写。按 `Space fk` 可搜索当前映射。

[窗口管理](#窗口管理) · [终端](#终端) · [编辑与替换](#编辑与替换) · [缓冲区](#缓冲区) · [文件树](#文件树) · [模糊搜索](#模糊搜索) · [Git](#git) · [语言服务器](#语言服务器) · [诊断](#诊断) · [十六进制编辑](#十六进制编辑)

以下列出本配置定义的快捷键。分区顺序与 [keymap.lua](lua/config/keymap.lua) 一致。修改绑定时，请同步更新该文件的注释索引和本表。

### 窗口管理

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `Ctrl+Left` | 普通 | 窗口宽度减少 2 列 |
| `Ctrl+Right` | 普通 | 窗口宽度增加 2 列 |
| `Ctrl+Up` | 普通 | 窗口高度减少 2 行 |
| `Ctrl+Down` | 普通 | 窗口高度增加 2 行 |

### 终端

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `Space tt` | 普通、ToggleTerm 终端 | 打开或隐藏终端，默认底部分屏，保留会话 |
| `Space ts` | 普通 | 列出已有终端，选择后打开或聚焦 |
| `Space tT` | 普通 | 切换独立的浮动终端，保留同一会话 |
| `Esc` | 终端 | 退出终端输入模式，保留终端进程 |
| `Ctrl+w h` | 终端 | 切换到左侧窗口 |
| `Ctrl+w j` | 终端 | 切换到下方窗口 |
| `Ctrl+w k` | 终端 | 切换到上方窗口 |
| `Ctrl+w l` | 终端 | 切换到右侧窗口 |

在普通模式下按 `1 Space tt`、`2 Space tt` 可分别打开编号终端，再用 `Space ts` 切换。
在终端输入模式下，先按 `Esc` 再使用普通模式快捷键。浮动终端用大写 `T`，默认终端用小写 `t`。

分屏每次打开时按编辑器尺寸计算。底部终端占高度的 30%，垂直终端（`:ToggleTerm direction=vertical`）占宽度的 40%。
圆角浮窗占宽度的 80%、高度的 70%。ToggleTerm 已关闭背景着色，实际透明效果取决于配色和终端模拟器。

### 编辑与替换

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `Space r` | 普通 | 在当前行替换所有匹配项 |
| `Space r` | 可视 | 在选区覆盖的整行内替换，包括选区外的列 |
| `Space R` | 普通 | 在整个文件中替换光标下的单词，逐项确认 |

### 缓冲区

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `Alt+h` | 普通 | 切换到上一个缓冲区 |
| `Alt+l` | 普通 | 切换到下一个缓冲区 |
| `Alt+k` | 普通 | 将当前缓冲区在 Bufferline 中前移一位 |
| `Alt+j` | 普通 | 将当前缓冲区在 Bufferline 中后移一位 |
| `Alt+q` | 普通 | 关闭当前缓冲区 |

### 文件树

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `Space to` | 普通 | 打开或关闭 NvimTree |
| `Space tf` | 普通 | 在文件树中定位当前文件 |

### 模糊搜索

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `Space ff` | 普通 | 按文件名查找文件 |
| `Space fg` | 普通 | 实时搜索文件内容 |
| `Space fb` | 普通 | 搜索并切换缓冲区 |
| `Space fh` | 普通 | 搜索 Neovim 帮助标签 |
| `Space fw` | 普通 | 搜索光标下的单词 |
| `Space fw` | 可视、选择 | 搜索选中的文本 |
| `Space fk` | 普通 | 搜索快捷键及其描述 |

### Git

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `Space gb` | 普通 | 查看最后修改当前行的作者和提交信息 |

### 语言服务器

前十项由 [LspAttach](lua/config/lsp.lua) 在语言服务器挂载后为当前缓冲区注册。最后两项由 [FZF](lua/plugins/fzf.lua) 提供，需要语言服务器支持符号查询。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `Space gd` | 普通 | 跳转到定义 |
| `Space gD` | 普通 | 跳转到声明 |
| `Space gr` | 普通 | 查找所有引用 |
| `Space gi` | 普通 | 跳转到实现 |
| `Space gk` | 普通 | 显示光标处符号的悬浮文档 |
| `Space gK` | 普通 | 显示函数签名和参数帮助 |
| `Space rn` | 普通 | 重命名符号并更新相关引用 |
| `Space ca` | 普通 | 查看可用的代码修复或重构操作 |
| `Space cf` | 普通 | 异步格式化当前文件 |
| `Space ch` | 普通 | 在头文件与源文件之间切换，仅限 clangd |
| `Space ds` | 普通 | 搜索当前文件中的符号 |
| `Space ws` | 普通 | 实时搜索工作区中的符号 |

### 诊断

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `Space e` | 普通 | 在浮窗中查看当前行的诊断信息 |
| `Space ld` | 普通 | 用 FZF 搜索工作区诊断信息 |

### 十六进制编辑

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `Space hv` | 普通 | 在垂直分屏中打开当前文件的十六进制视图 |
| `Space hn` | 普通 | 查看下一页 |
| `Space hp` | 普通 | 查看上一页 |

### 常用原生按键

插入模式下，`Ctrl+w` 删除前一个单词。普通模式下，`ge` 跳到上一个单词末尾。
在 `keymap.lua` 中，按 `za` 切换当前分区的折叠状态，`zR` 展开全部，`zM` 折叠全部。
