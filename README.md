# beamer-lzu

Version 0.2.1 (2026-11-28). A LaTeX3 Beamer theme for Lanzhou University
presentations, inspired by Oscar Tuo's Touying-LZU theme. Maintained by
zibuyu at https://github.com/LUX-ETVERITAS/beamer-lzu.

Compile with LuaLaTeX. The theme requires Beamer, TikZ, expl3, ctex,
LuaTeX-ja, and Fandol. Run `l3build doc` to produce the PDF manual and
examples, or compile `template.tex` three times with `lualatex` to start
a presentation. Read `beamer-lzu-doc.pdf` for the commands and theme options.
The source distribution includes the corresponding `.tex` files.

Run `l3build check` to verify navigation and frame numbering. Run
`l3build ctan` to build the upload archive `beamer-lzu-ctan.zip`.

The code is licensed under the MIT License. See `LICENSE` for the full
copyright and attribution notices. The supplied university logos are official
visual identity assets from Touying-LZU. The building background also comes
from that project. Their redistribution rights should be confirmed before
submitting this distribution to CTAN.

## Continuous integration

GitHub Actions runs `l3build check` and `l3build doc` on Linux, macOS,
and Windows. Linux also builds the CTAN ZIP and uploads the PDFs and ZIP as
workflow artifacts. A `v*` tag publishes those artifacts in a GitHub release
once all three platforms pass. CTAN submission is a separate step after
confirming the redistribution rights of the university visual assets.

## 中文说明

兰州大学 Beamer 幻灯片主题，使用 LaTeX3 实现，借鉴了 Oscar Tuo 的
Touying-LZU。使用 LuaLaTeX 编译，完整命令说明见 `beamer-lzu-doc.pdf`。

## 开始写报告

打开 `template.tex`，修改标题、作者、单位和日期，然后在 `frame` 环境中填写正文。`main.tex` 是完整示例，包含逐步显示、公式推导、TikZ 状态图、双栏和自动跨页。在项目根目录用以下命令构建。

```sh
l3build doc
```

l3build 读取 `build.lua`，自动调用三遍 LuaLaTeX，将手册、`main.pdf` 和 `template.pdf` 输出到项目根目录。只编译自己的起步模板可用 `l3build doc template`。中间文件和日志位于 `build/doc/`。

修改主题后可运行 `l3build check`。回归测试覆盖动画叠加、跨页正文、章节页和附录的导航与计数。使用 TeX Live 时需要 l3build、LuaLaTeX、Beamer、ctex、LuaTeX-ja、Fandol、PGF/TikZ 和 extsizes。示例使用 TeX Live 自带的 Fandol 中文字体。

放映时用方向键控制每一步。示例中的逐项说明和公式会保留前一步，采样均值在同一位置更新。生成讲义时，在文档类选项中加入 `handout`。每组动画会合并为一页，保留完整推导、最终均值和完整状态图。

## 页面与导航

| 写法 | 效果 |
| --- | --- |
| `\maketitle` | 用文档元信息生成封面 |
| `\lzuoutline` 或 `\lzuoutline[报告提纲]` | 生成带跳转链接与帧号的双栏目录 |
| `\section{研究方法}` | 插入章节过渡页，显示各章及其小节 |
| `\subsection{数据来源}` | 在目录和章节过渡页中加入小节 |
| `\begin{frame}{数据来源}` … `\end{frame}` | 插入正文帧，在页眉生成可点击的圆点 |
| `\lzufocus{主要结论}` | 插入蓝底白字的强调页 |
| `\appendix` | 开始附录，页脚总数以正文末帧为准 |
| `\lzuend{感谢聆听}` | 插入带竖式校标的结束页 |

默认的 `\usetheme{LZU}` 使用顶部圆点导航，实心圆表示当前正文帧。可改为 `\usetheme[navigation=sidebar]{LZU}` 使用右侧栏，或改为 `\usetheme[navigation=none]{LZU}` 隐藏导航。封面、目录、强调页和结束页均不递增帧号。

## 素材与许可

本 Beamer 主题由 zibuyu 编写，借鉴了 Oscar Tuo（nftuoa）的 Touying-LZU。项目沿用上游 MIT 许可，版权声明见 [LICENSE](LICENSE)。校标和积石堂背景取自上游发布包，其中竖式校标从 SVG 转成了矢量 PDF。上游将校标标注为兰州大学视觉识别素材，将背景标注为 AI 生成的积石堂线稿。[上游项目与素材说明](https://github.com/nftuoa/touying-lzu)
