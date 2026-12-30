# 山东大学本科毕业论文（设计）LaTeX 模板

一个符合 **《山东大学本科毕业论文（设计）撰写规范》** 的 LaTeX 论文模板，
开箱即用，配套一份**使用说明书 Demo**（正文第 1\~3 章就是新手教程）。

**修订维护**：[GYLZ0319](https://github.com/GYLZ0319)（基于 [cnDelbert](https://github.com/cnDelbert/SDU_thesis_template_for_postgraduate) 与 [MonsterXia](https://github.com/MonsterXia/Shandong-University-Undergraduate-Thesis-Design-Template) 的开源模板修订；署名与致谢要求见 [许可说明](#许可说明)）

[![License: CC BY-NC 4.0](https://img.shields.io/badge/License-CC%20BY--NC%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by-nc/4.0/)

**许可协议**：[**CC BY-NC 4.0**](./LICENSE)（署名-非商业性使用 4.0，**禁止商用**；使用或再分发请保留三处署名，详见 [许可说明](#许可说明)）。
> GitHub 的 “Add license” 下拉列表只列开源/自由软件协议，**不含 CC BY-NC**，所以本仓库直接把协议文本放在根目录 `LICENSE`（GitHub 侧栏会显示为 `Other`，属正常现象）。

> 模板默认封面采用**黑白校徽**（便于打印/盲审），支持一键切换**彩色校徽**；
> 参考文献支持 **GB/T 7714-2015 / 2025** 一键切换；
> 代码块支持**彩色（屏幕阅读）/ 单色（打印）**切换。

> 📌 **两点须知**：① 本模板的修订使用了 **AI 技术**辅助完成（详见文末
> [关于 AI 辅助修订](#关于-ai-辅助修订)）；② 跨平台字体回退只在 **Windows 实机 + Linux 虚拟机**
> 上验证过，**未在 macOS 实机与 Overleaf 网页版实机验证**（原因见
> [在 Overleaf 上编译](#在-overleaf-上编译) 的验证范围说明）。

***

## 目录

* [特性一览](#特性一览)

* [环境要求](#环境要求)

* [快速开始](#快速开始)

* [编译方式（重要）](#编译方式重要)

* [在 Overleaf 上编译](#在-overleaf-上编译)

* [文件结构](#文件结构)

* [功能与用法](#功能与用法)

* [参考文献国标版本切换](#参考文献国标版本切换)

* [封面校徽黑白/彩色切换](#封面校徽黑白彩色切换)

* [常见问题 FAQ](#常见问题-faq)

* [参考项目](#参考项目)

* [许可说明](#许可说明)

***

## 特性一览

* **完整论文结构**：封面、原创性声明、中英文摘要、目录、正文、参考文献、致谢、附录、外文译文

* **图题/表题**：宋体五号加粗居中；**长表格**自动跨页、续页自动"续表 ××"并重复表头

* **公式**：居中编号、长公式等号/符号处转行、连分数，符合排版规范

* **算法环境**：`算法 3.1 标题` + 分割线 + 输入/输出 + 伪代码（等宽、行号、无边框）

* **代码块**：等宽字体 + 行号，可一键切换彩色/单色（纯黑打印）

* **封面**：楷体个人信息区（院系封面样式），"毕 业 论 文（设 计）"66% 横向缩放 + 字间空格 + 加粗

* **参考文献**：GB/T 7714-2015 / 2025 顺序编码制、著者-出版年制，一键切换；
  模板**自带国标样式宏包**（`texmf/`），未预装最新宏包的电脑也能直接编译

* **查重友好**：可开启 `ccmap` 干扰码开关

***

## 环境要求

| 软件                                      | 说明                                                                                      |
| --------------------------------------- | --------------------------------------------------------------------------------------- |
| **Windows**                             | 推荐（CTEX 套件为 Windows 生态）                                                                 |
| **Overleaf / Linux / macOS**            | 可直接使用：没有 Windows 字体时模板自动改用 TeX Live 自带的 Fandol 开源字体，见 [在 Overleaf 上编译](#在-overleaf-上编译) |
| **CTEX 套件**（MiKTeX 24.1+）或 **TeX Live** | 必须包含 **XeLaTeX** 与 **biber**                                                            |
| 中文字体                                    | 三级自动回退：`fonts/` 本地字体 → 系统宋体 SimSun / 黑体 SimHei / 楷体 SimKai → TeX Live 自带 Fandol 开源字体    |

> ⚠️ **关于字体（重要）**：宋体（SimSun）、黑体（SimHei）、楷体（SimKai）为
> **微软/中易版权字体**，本仓库**不随包分发** `fonts/` 目录。模板会按
> “`fonts/` 本地字体 → 系统字体 → TeX Live 自带开源字体 **Fandol**”的顺序**自动**查找：
> Windows 自带这三款字体时零配置可用；在**没有 Windows 字体的 Overleaf / Linux 上会自动改用
> 开源 Fandol 字体，同样不会报字体缺失**（字形与宋体略有差别，版式字号完全一致）。
> 若系统因精简等原因缺字体且想用宋体，请按 [常见问题 Q4](#常见问题-faq) 手动安装字体。

> 模板必须用 **XeLaTeX** 编译（不是 pdflatex），参考文献用 **biber**（不是老式 bibtex）。

***

## 快速开始

1. 打开 **`contents/titlepageinfo.tex`**，把封面信息改成你自己的
   （学号、姓名、学院、专业、年级、导师、论文标题）；
2. 打开 **`contents/ch1.tex`** **/** **`ch2.tex`** **/** **`ch3.tex`**，替换成你的正文各章
   （模板自带的使用说明书 Demo 就写在这三章里，照着抄即可上手）；
3. 在 **`contents/reference.bib`** 里添加参考文献，正文用 `\cite{键名}` 引用；
4. 按下面的步骤编译，得到 PDF。

***

## 编译方式（重要）

**完整流程共四步，顺序不可乱**：

```bash
xelatex SDUthesistemplate    # 第 1 遍：生成辅助文件
biber  SDUthesistemplate    # 参考文献：生成文献表
xelatex SDUthesistemplate    # 第 2 遍：写入引用、目录
xelatex SDUthesistemplate    # 第 3 遍：稳定目录页码
```

**编辑器配置**：

* **TeXstudio**：工具 → 命令 → 配置为 `xelatex` 为主编译器、`biber` 为参考文献工具；

* **VS Code（LaTeX Workshop）**：recipes 中设 `xelatex → biber → xelatex → xelatex`；

* 也可以手动在命令行按四步执行。

> 所有源文件请保持 **UTF-8 编码**。若编译报错，先删除 `.aux/.bbl/.toc/.out` 等
> 中间文件再重新编译（见 FAQ）。

***

## 在 Overleaf 上编译

模板支持直接上传到 Overleaf 编译，**不需要安装任何字体、也不需要改代码**。

1. 把本模板目录打包成 zip（包含 `SDUthesistemplate.tex`、`sduthesis.cls`、`sduthesis-*.def`、
   `contents/`、`figures/`、`texmf/`），Overleaf 里 **New Project → Upload Project** 上传；
2. 打开编辑界面**左下角的设置按钮**（齿轮图标，Overleaf 新版把原来的 Menu 放到了左下角）
   → **Compiler** 选 **XeLaTeX**；
3. 同一处设置里 **TeX Live version** 选 **2023 或更新版本**（自带 Fandol 字体与较新的 biblatex，
   本模板的 2025 版国标样式也能直接用）；
4. **Main document** 选 `SDUthesistemplate.tex`（在文件树上右键该文件 → **Set as Main File**）；
   目录结构保持原样（`contents/`、`figures/`、`texmf/` 与主文件同级，不要只上传主文件）；
5. 点 **Recompile**。参考文献由 **biber** 处理，Overleaf 默认的 `latexmk` 会自动调用；
   若参考文献显示成 `[?]`，先确认编译方式是 `latexmk`（默认），再点一次 Recompile。

**关于字体**：Overleaf 是 Linux 环境，没有 Windows 的宋体/黑体/楷体，模板会自动回退到
TeX Live 自带的**开源字体 Fandol**（FandolSong / FandolHei / FandolKai），
版式、字号、图表标题加粗、算法伪代码等效果与 Windows 下一致，只是字形略有差别。

若希望 Overleaf 上也用宋体，把 `simsun.ttc`（或 `SimSun.ttf`）、`simhei.ttf`、`simkai.ttf`
上传到项目的 `fonts/` 目录后重新编译即可（模板优先使用 `fonts/` 中的字体；
注意 Overleaf 文件名**区分大小写**，模板已兼容 `SimSun.ttc` / `simsun.ttc` 等常见写法）。
字体为版权字体，上传到自己的私有项目自用即可，请勿公开分发。

> ⚠️ **验证范围说明（请知悉）**：本模板的跨平台字体回退方案已在
> **Windows 实机** + **Linux 虚拟机** 上验证通过（Linux 虚拟机模拟“无 Windows 字体”环境，
> 全程 0 错误、页数与版式正常）。作者**没有 macOS 机器**，
> 且 **Overleaf 免费版编译时间超时**，因此**未在 Overleaf 网页版与 macOS 实机上做过实机验证**。
> Overleaf 的操作路径（左下角设置按钮、Compiler、TeX Live 版本）与 Linux 虚拟机验证的原理一致，
> 但界面位置、套餐的编译时长/资源限制可能随 Overleaf 改版变化，请以你看到的界面为准。

***

## 文件结构

```
├── SDUthesistemplate.tex      主文件（装配整篇论文；顶部有编译方式与选项说明）
├── sduthesis.cls              样式类（页面、字体、章节、图表、算法等全部格式）
├── sduthesis-front-cover.def  封面排版（校徽、标题、楷体信息区）
├── sduthesis-statement.def    原创性声明页
├── ccmap.sty / dtklogos.sty   模板依赖的本地宏包
├── contents/
│   ├── titlepageinfo.tex      封面信息（每个人必改）
│   ├── usersettings.tex       用户设置（代码块配色开关、定理环境等）
│   ├── abstract.tex           中英文摘要 + 关键词
│   ├── ch1.tex ~ ch3.tex      正文各章（Demo 即使用说明书）
│   ├── conclusions.tex        总结与展望
│   ├── acknowledgement.tex    致谢
│   ├── appendix.tex           附录（含学校撰写规范）
│   ├── translation.tex        外文原文及译文（可选，默认注释）
│   └── reference.bib          参考文献数据库
├── figures/                   图片目录（含彩色/黑白校徽）
├── documents/                 学校规范与参考文献国标 PDF 参考
├── texmf/                     随附的国标参考文献样式宏包（缺宏包时自动兜底）
└── fonts/                     可选字体目录（**版权字体，不进仓库**；放上 TTF/TTC 文件后自动优先使用，详见 FAQ Q4）
```

***

## 功能与用法

### 图片

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.6\textwidth]{figures/你的图片.pdf} % 或 png/jpg
  \figcaption{图片标题}   % 自动显示“图 2-1”
  \label{fig:demo}
\end{figure}
```

### 短表格 / 长表格（跨页自动续表）

```latex
% 短表格：table + tabular + 三线表（booktabs）
\begin{table}[ht]
  \tabcaption{成绩统计}
  \centering
  \begin{tabular}{lccc}
    \toprule 姓名 & 平时 & 期末 & 总评 \\ \midrule
    张三 & 90 & 85 & 87 \\ \bottomrule
  \end{tabular}
\end{table}
```

```latex
% 长表格：longtable，跨页自动“续表 ××”+ 重复表头
% 注意：\endfoot（每页底部）与 \endlastfoot（最后一页底部）都要写 \bottomrule，
%       否则跨页时上一页底部会缺表格底线。
\begin{longtable}{ccccc}
  \caption{长表格标题}\\
  \toprule 列A & 列B & 列C & 列D & 列E \\ \midrule
  \endfirsthead
  \multicolumn{5}{r}{\songb 续表\ \thetable}\\
  \toprule 列A & 列B & 列C & 列D & 列E \\ \midrule
  \endhead
  \bottomrule
  \endfoot
  \bottomrule
  \endlastfoot
  1 & 数据 & 数据 & 数据 & 数据 \\
  ...（几十行自动跨页）
\end{longtable}
```

### 公式

```latex
\begin{equation}          % 单行：居中 + 编号靠右
  a + b = c \label{eq:x}
\end{equation}

\begin{align}             % 长公式：等号处转行
  F(x) &= ax^2 + bx + c \nonumber\\
       &= a'x^2 + b'x + c' \label{eq:long}
\end{align}
```

### 算法环境

```latex
\begin{algorenv}{求最大公约数的欧几里得算法}
  \label{alg:demo}
  输入：两个正整数 $a$、$b$\\
  输出：$a$ 与 $b$ 的最大公约数\\
  \begin{lstlisting}[language=Python]
while b != 0:
    r = a % b
    a = b
    b = r
return a
  \end{lstlisting}
\end{algorenv}
```

标题自动显示为"算法 3.1 标题"（上方、左对齐、五号加粗），标题与主体间有分割线，
伪代码为等宽字体 + 左侧行号、无边框。正文可用 `算法~\ref{alg:demo}` 交叉引用。

### 代码块（彩色/单色切换）

打开 `contents/usersettings.tex`，顶部有一个开关：

```latex
\newif\ifSDUlstcolor
\SDUlstcolortrue    % 彩色模式（默认，屏幕阅读）
% \SDUlstcolorfalse % 单色模式（纯黑，打印/盲审）
```

```latex
\begin{lstlisting}[language=Python]
def hello():
    print("Hello, 山东大学!")
\end{lstlisting}
```

***

## 参考文献国标版本切换

在**主文件** `SDUthesistemplate.tex` 的 `\documentclass` 一行加 `bibstyle=`：

```latex
\documentclass[single,print,bibstyle=gb7714-2025]{sduthesis}   % 2025 版（默认）
\documentclass[single,print,bibstyle=gb7714-2015]{sduthesis}   % 2015 版
```

| bibstyle 值      | 含义                       |
| --------------- | ------------------------ |
| `gb7714-2025`   | GB/T 7714-2025 顺序编码制（默认） |
| `gb7714-2025ay` | GB/T 7714-2025 著者-出版年制   |
| `gb7714-2015`   | GB/T 7714-2015 顺序编码制     |
| `gb7714-2015ay` | GB/T 7714-2015 著者-出版年制   |

文献条目写在 `contents/reference.bib`，正文用 `\cite{键名}` 引用。
若电脑未安装最新国标宏包，模板自带 `texmf/` 会自动兜底，无需额外配置。

***

## 封面校徽黑白/彩色切换

打开 `contents/titlepageinfo.tex` 顶部：

```latex
\newif\ifSDUcovercolor
\SDUcovercolorfalse   % 黑白校徽（默认，便于打印/盲审）
% \SDUcovercolortrue  % 彩色校徽（屏幕阅读）
```

* 黑白校徽：`figures/SDUWords_black.pdf`

* 彩色校徽：`figures/SDUWords.pdf`

***

## 常见问题 FAQ

**Q1：编译报** **`Undefined control sequence`** **或** **`File ended while scanning`？**
先删除 `.aux/.bbl/.toc/.out/.bcf/.synctex` 等中间文件再重新编译（多为上次编译中断残留的坏 aux）。

**Q2：代码里出现** **`␣`** **方块符号？**
新版 listings 宏包默认把字符串内空格显示为 `␣`。模板已关闭（`showstringspaces=false`），
若你更新宏包后复现，在 `contents/usersettings.tex` 的 `\lstset` 中确认该选项仍在。

**Q3：中文没加粗？**
模板中加粗中文请使用 `\songb`（AutoFakeBold 粗宋体），且必须与 `\bfseries` 同用，
如 `{\zihao{3}\songb\bfseries 文字}`。`\songti\bfseries` 在宋体下不会真加粗。

**Q4：字体找不到（编译报字体缺失错误）？**

模板按 **`fonts/`** **本地字体 → 系统字体 → TeX Live 自带开源字体 Fandol** 三级**自动**回退：
Windows 系统自带宋体/黑体/楷体时零配置可用；**Overleaf / Linux 上没有 Windows 字体时，
会自动改用 Fandol 开源字体，不会报字体缺失**（见 [在 Overleaf 上编译](#在-overleaf-上编译)）。

先说明：宋体、黑体、楷体是**版权字体**，本仓库不随包分发 `fonts/` 目录。

如果因精简系统等原因系统字体缺失导致编译失败（报类似
`The font "SimSun" cannot be found` 的错误），请**手动把字体文件复制到模板的** **`fonts/`** **目录**：

1. 打开 Windows 字体目录：`C:\Windows\Fonts`（或在资源管理器地址栏输入）；
2. 找到并复制以下三个字体文件（如系统字体已删除则需自行从原版 Windows 镜像或正版渠道获取）：

   | 字体文件（TTF/TTC）               | 作用          | 放进 `fonts/` 时的可用文件名                                 |
   | --------------------------- | ----------- | --------------------------------------------------- |
   | `simsun.ttc` / `SimSun.ttf` | 宋体（正文、图题表题） | `SimSun.ttc`、`simsun.ttc`、`SimSun.ttf`、`simsun.ttf` |
   | `simhei.ttf` / `simhei.ttc` | 黑体（标题）      | `SimHei.ttf`、`simhei.ttf`、`SimHei.ttc`、`simhei.ttc` |
   | `simkai.ttf`                | 楷体（封面个人信息区） | `simkai.ttf`、`SimKai.ttf`                           |

   > 也就是说**文件名大小写无所谓、`.ttf`/`.ttc`** **都可以**（模板已兼容这些写法，
   > 在大小写敏感的 Linux / Overleaf 上同样能被找到）。
3. 在模板根目录**新建** **`fonts/`** **文件夹**（若已存在则跳过）；
4. 把上面三个文件**复制/粘贴进** **`fonts/`** **文件夹**（同一字体只放一个文件即可）；
5. 重新编译：模板检测到 `fonts/` 下存在字体文件后会自动优先使用。

> 上述字体文件仅限你个人在论文排版中使用，**请勿**随公开仓库再次分发。

**Q5：查重重复率高？**
打开 `contents/usersettings.tex`，取消 `\usepackage{ccmap}` 的注释
（为英文和数字增加干扰码，可降低重复率；注意会改变英文数字显示）。

**Q6：如何写算法伪代码？**
见上方"算法环境"；伪代码语言可改 `[language=Python]` 为 `[language=C]` 等。

***

## 参考项目

本模板在设计与增强过程中参考了以下两个开源项目，特此致谢：

1. **[cnDelbert/SDU\_thesis\_template\_for\_postgraduate](https://github.com/cnDelbert/SDU_thesis_template_for_postgraduate)**
   —— 山东大学研究生学位论文 LaTeX 模板（封面、摘要、参考文献、英文目录等设计来源）
2. **[MonsterXia/Shandong-University-Undergraduate-Thesis-Design-Template](https://github.com/MonsterXia/Shandong-University-Undergraduate-Thesis-Design-Template)**
   —— 山东大学本科毕业论文（设计）LaTeX 模板（本模板的基底）

> 本修订版的修订与维护：[GYLZ0319](https://github.com/GYLZ0319)。
> 使用时需保留的三处署名（两位上游作者 + 本模板修订者）与致谢样例，见下方
> [许可说明](#许可说明)。

***

## 许可说明

### 协议：CC BY-NC 4.0（署名-非商业性使用）

本模板采用 **[知识共享 署名-非商业性使用 4.0 国际许可协议 (CC BY-NC 4.0)](https://creativecommons.org/licenses/by-nc/4.0/deed.zh-hans)** 发布，
详见仓库根目录的 [LICENSE](./LICENSE)。

| 你可以                | 你必须                |
| ------------------ | ------------------ |
| 自由复制、分发本模板         | **署名**：保留/注明原作者与来源 |
| 修改版式、增删功能、制作派生作品   | **非商业**：不得用于商业目的   |
| 发给同学、课题组、学院使用（非商业） | 保留本 LICENSE 文件     |

### 为什么是 CC BY-NC 4.0（上游协议传递）

本模板基于两个开源项目修改增强，上游协议决定了本模板的协议选择：

| 层级    | 项目                                                                                                                                                            | 该项目的协议                                                     |
| ----- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| ① 上游  | [cnDelbert/SDU\_thesis\_template\_for\_postgraduate](https://github.com/cnDelbert/SDU_thesis_template_for_postgraduate)                                       | **CC BY-NC 3.0 中国**（署名-非商业性使用）                             |
| ② 中间  | [MonsterXia/Shandong-University-Undergraduate-Thesis-Design-Template](https://github.com/MonsterXia/Shandong-University-Undergraduate-Thesis-Design-Template) | 声明 MIT，但其条款描述沿用了上游 CC BY-NC 的"非商业性使用"要求，且自述基于 cnDelbert 修改 |
| ③ 本模板 | 本项目                                                                                                                                                           | **CC BY-NC 4.0**（继承上游 NC 约束）                               |

> 说明：CC BY-NC 的"非商业性使用"要求随派生作品传递——下游无论声明什么协议，
> 上游的 NC 与署名约束依然有效。因此本模板**不能**选择 MIT 等允许商用的宽松协议，
> 而是采用与上游一致、条款更清晰的 CC BY-NC 4.0。

**使用时请务必保留以下署名**（三处 GitHub 链接），不要将其删除或替换为其他来源：

| 角色       | 署名                                          | 贡献                                                         |
| -------- | ------------------------------------------- | ---------------------------------------------------------- |
| ① 上游原作者  | [cnDelbert](https://github.com/cnDelbert)   | 研究生学位论文模板（封面、摘要、参考文献、英文目录等设计来源）                            |
| ② 中间模板作者 | [MonsterXia](https://github.com/MonsterXia) | 本科毕业论文（设计）模板（本模板的基底）                                       |
| ③ 本模板修订者 | [GYLZ0319](https://github.com/GYLZ0319)     | v2.6 修订版：图表标题真加粗、长表格跨页续表、公式与算法环境、院系封面、国标版本切换、跨平台字体回退及使用说明书 |

**致谢样例**（可直接粘贴进你的致谢页 `contents/acknowledgement.tex`，按需增删）：

> 本文的排版使用了山东大学本科毕业论文（设计）LaTeX 模板。该模板由 GYLZ0319 在
> cnDelbert（研究生学位论文模板）与 MonsterXia（本科毕业论文模板）两位作者的开源模板
> 基础上修订完善，谨向上述作者表示感谢。

若想直接粘到 `.tex` 里，可以用下面这段（把 `\url{...}` 换成你自己的表述也可以）：

```latex
本文的排版使用了山东大学本科毕业论文（设计）\LaTeX{} 模板。该模板由 GYLZ0319 在
cnDelbert 与 MonsterXia 两位作者的开源模板基础上修订完善，谨向上述作者表示感谢。\\
研究生模板：\url{https://github.com/cnDelbert/SDU_thesis_template_for_postgraduate}；
本科模板：\url{https://github.com/MonsterXia/Shandong-University-Undergraduate-Thesis-Design-Template}。
```

> 只是用它写自己的论文的话，上面三处署名请不要删（CC BY-NC 协议的署名要求）；
> 二次修改后再分发，也请保留本仓库的 [LICENSE](./LICENSE) 与上述署名。

### 关于 AI 辅助修订

本模板在 v2.6 基础上的修订与增强——包括图题表题真加粗、长表格跨页续表、
公式与算法环境、代码块样式、院系封面样式、参考文献国标版本切换、
跨平台字体回退，以及本 README 与使用说明书（Demo）正文——**使用了人工智能（AI）技术辅助完成**。

请注意：

* 模板版式仍以 **《山东大学本科毕业论文（设计）撰写规范》** 与学校/学院当年下发的
  要求为准，AI 只参与模板代码与说明文档的编写，**不参与你的论文内容**；

* 提交前请自行通读编译生成的 PDF，核对封面、目录、图表编号、参考文献等格式；

* 若学院对使用 AI 工具有报备或声明要求，请按学院规定执行。

### 第三方内容

* 随附的 `texmf/` 国标样式宏包来自 [biblatex-gb7714-2015](https://ctan.org/pkg/biblatex-gb7714-2015)
  （CTAN 开源宏包，**LPPL 1.3c 许可**，版权归原作者）；

* `fonts/` 目录中的字体为微软/中易版权，**请勿随公开仓库分发**（详见 FAQ Q4）；

* `documents/` 中的学校规范文件为公开文件，著作权归原发布方，仅供学习参考。

### 免责声明

本模板按"现状"提供，不附带任何担保；请自行核对论文格式是否符合当年学校最新规范要求。

***

*祝你论文顺利！*
