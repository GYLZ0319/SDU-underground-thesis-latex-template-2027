% !Mode:: "TeX:UTF-8"
\NeedsTeXFormat{LaTeX2e}[1999/12/01]
\ProvidesClass{sduthesis}[2025/04/08 v2.6 Shandong University Thesis Template for Postgraduate]
%------模板自带宏包搜索路径（优先于系统宏包）------
% 使 biblatex 的国标样式（gb7714-2025 等）能加载 texmf/ 目录下随模板分发的文件，
% 这样未预装最新宏包的用户也能直接用 2025 版国标
\makeatletter
\ifdefined\input@path
  \expandafter\g@addto@macro\expandafter\input@path\expandafter{\expandafter{texmf/tex/latex/biblatex-gb7714-2015/}}
\else
  \def\input@path{{texmf/tex/latex/biblatex-gb7714-2015/}}
\fi
\makeatother
%------解决表格换行问题-------
\newcommand{\tabincell}[2]{\begin{tabular}{@{}#1@{}}#2\end{tabular}} 
%------解决表格换行问题-------

% ----- KVoptions Packages -----
\RequirePackage{kvoptions}
\RequirePackage{etoolbox}
\SetupKeyvalOptions{family=SDU, prefix=SDU@opt@, setkeys=\kvsetkeys}
\newcommand{\ekv}[1]{\kvsetkeys{SDU}{#1}}

% ----- Declare Options -----
\DeclareBoolOption[true]{chsstyle}
\DeclareComplementaryOption{nochsstyle}{chsstyle}
\DeclareBoolOption[false]{print}
\DeclareComplementaryOption{noprint}{print}
\DeclareBoolOption[true]{double}
\DeclareComplementaryOption{single}{double}
% 参考文献国标版本开关（在 \documentclass 里用 bibstyle= 切换）：
%   bibstyle=gb7714-2025    GB/T 7714-2025 顺序编码制（默认）
%   bibstyle=gb7714-2025ay  GB/T 7714-2025 著者-出版年制
%   bibstyle=gb7714-2015    GB/T 7714-2015 顺序编码制
%   bibstyle=gb7714-2015ay  GB/T 7714-2015 著者-出版年制
% 例：\documentclass[single,print,bibstyle=gb7714-2015]{sduthesis}
\DeclareStringOption[gb7714-2025]{bibstyle}
\DeclareDefaultOption{\PassOptionsToPackage{\CurrentOption}{ctex}}

\LoadClass[a4paper, 12pt]{book}
\ProcessKeyvalOptions*\relax

\ifbool{SDU@opt@double}{%
  \relax
}{%
  \PassOptionsToClass{openany}{book}
  \let\cleardoublepage\clearpage
}

%------中文支持------
\RequirePackage[noindent, scheme=plain, UTF8, heading]{ctex}

%------字体设置（三级回退：本地 fonts/ → 系统字体 → 开源 Fandol 字体）------
% 正文用宋体、标题用黑体、封面信息区用楷体。字体来源按下列顺序自动查找：
%   1) 模板自带的 fonts/ 目录（自己放进去的字体文件，优先级最高）；
%   2) 系统已安装的中文字体（Windows / macOS 一般都有宋体 SimSun、黑体 SimHei）；
%   3) TeX Live 自带的开源字体 Fandol（FandolSong / FandolHei / FandolKai）。
% 第 3 级是给 Overleaf、Linux 等没有 Windows 字体的环境兜底用的，
% 有了它模板在任何平台都能一次编译通过（字形与宋体略有差异，属正常现象）。
\RequirePackage{fontspec}

% 探测系统里有没有这些中文字体（探测不到就走 Fandol 分支）
\newif\ifSDUWinSong
\IfFontExistsTF{SimSun}{\SDUWinSongtrue}{\SDUWinSongfalse}
\newif\ifSDUWinHei
\IfFontExistsTF{SimHei}{\SDUWinHeitrue}{\SDUWinHeifalse}
\newif\ifSDUWinKai
\IfFontExistsTF{simkai.ttf}{\SDUWinKaitrue}{\SDUWinKaifalse}

% 在 fonts/ 目录里按候选文件名查找字体文件，结果存进第 1 个参数（找不到则宏为空）。
% 之所以给一串候选名：Linux / Overleaf 的文件名区分大小写，
% 用户手上的字体文件可能叫 simsun.ttc，也可能叫 SimSun.ttc 或 SimSun.ttf。
\def\SDUnone{}
\makeatletter
\newcommand{\SDUnamedfont}[2]{%
  \def#1{}%
  \@for\SDU@tmp:=#2\do{%
    \ifx#1\SDUnone
      \IfFileExists{fonts/\SDU@tmp}{\edef#1{\SDU@tmp}}{}%
    \fi
  }%
}
\makeatother
\SDUnamedfont{\SDUsongfile}{SimSun.ttc,simsun.ttc,SimSun.ttf,simsun.ttf}
\SDUnamedfont{\SDUheifile}{SimHei.ttf,simhei.ttf,SimHei.ttc,simhei.ttc}
\SDUnamedfont{\SDUkaifile}{simkai.ttf,SimKai.ttf,simkai.TTF,SimKai.TTF}

% 宋体常规（正文）
% 系统字体取 simsun.ttc 的 FontIndex=0（SimSun face，含完整字符集）
\ifx\SDUsongfile\SDUnone
  \ifSDUWinSong
    \setCJKfamilyfont{zhsong}{SimSun.ttc}[FontIndex=0]
  \else
    \setCJKfamilyfont{zhsong}{FandolSong-Regular.otf}[BoldFont=FandolSong-Bold.otf]
  \fi
\else
  \setCJKfamilyfont{zhsong}{\SDUsongfile}[Path=fonts/]
\fi

% 宋体加粗（图表标题专用）。
% 与封面同款写法：\newCJKfontfamily + AutoFakeBold 才是本环境下有效的宋体加粗方式
% （宋体没有独立粗体字面，只能靠 AutoFakeBold 假粗，且必须配合 \bfseries 才生效）
\ifx\SDUsongfile\SDUnone
  \ifSDUWinSong
    \newCJKfontfamily{\songb}[AutoFakeBold={3.5}]{SimSun.ttc}
  \else
    \newCJKfontfamily{\songb}[AutoFakeBold={3.5}]{FandolSong-Regular.otf}
  \fi
\else
  \newCJKfontfamily{\songb}[Path=fonts/, AutoFakeBold={3.5}]{\SDUsongfile}
\fi

% 黑体（标题用）
\ifx\SDUheifile\SDUnone
  \ifSDUWinHei
    \setCJKfamilyfont{heiti}{SimHei}[AutoFakeBold=2.5]
  \else
    \setCJKfamilyfont{heiti}{FandolHei-Regular.otf}[AutoFakeBold=2.5]
  \fi
\else
  \setCJKfamilyfont{heiti}{\SDUheifile}[Path=fonts/, AutoFakeBold=2.5]
\fi

% 三种来源都没有时（极少见的精简版 TeX 发行版），在日志里给出明确提示
\ifSDUWinSong\else
  \IfFontExistsTF{FandolSong-Regular.otf}{}{%
    \ClassWarningNoLine{sduthesis}{%
      No Chinese font found (fonts/SimSun.ttc, system SimSun/SimHei/simkai and Fandol are all
      missing). Please copy SimSun.ttc, SimHei.ttf, simkai.ttf into the fonts/ folder and
      recompile. See README -> FAQ.}%
  }%
\fi

% 重定义标准命令
\renewcommand{\songti}{\CJKfamily{zhsong}}
\renewcommand{\heiti}{\CJKfamily{heiti}}
% \songb 已由上方 \newCJKfontfamily{\songb}[AutoFakeBold={3.5}]{SimSun.ttc} 定义

% 兼容旧代码
\RequirePackage{ifpdf,ifxetex}
\ifpdf
  \newcommand{\fzbHei}{\heiti}
\else
  \newcommand{\fzbHei}{\heiti}
\fi

%------全局行距与垂直间距------
\linespread{1.5}
\raggedbottom
\setlength{\parskip}{0pt}
\setlength{\parindent}{2\ccwd}
\setlength{\intextsep}{0pt}
\setlength{\textfloatsep}{10pt plus 0pt minus 0pt}
\setlength{\abovecaptionskip}{5pt plus 0pt minus 0pt}
\setlength{\belowcaptionskip}{0pt plus 0pt minus 0pt}

%------页面设置------
\ifbool{SDU@opt@double}{%
  \newcommand{\GeoOptions}{left=3cm, right=3cm, top=2.5cm, bottom=2.5cm}
}{%
  \newcommand{\GeoOptions}{left=3cm, right=3cm, top=2.5cm, bottom=2.5cm}
}
\RequirePackage[\GeoOptions]{geometry}

%------页眉页脚------
\RequirePackage{fancyhdr}
\pagestyle{fancyplain}
\fancyhf{}

% 修改页眉划线为单细线
\newcommand{\makeheadrule}{%
  \rule[0.85\baselineskip]{\headwidth}{0.5pt}% 仅一条细横线
}

\makeatletter
\renewcommand{\headrule}{%
  {\if@fancyplain\let\headrulewidth\plainheadrulewidth\fi
  \makeheadrule}}
\makeatother

\fancyhf{}
\makeatletter
\ifSDU@opt@chsstyle
\chead{\zihao{-5}\songti 山东大学本科毕业论文（设计）}
\makeatother
\cfoot{\zihao{-5}--{~\thepage~}--}
\renewcommand{\footrulewidth}{0pt}
\renewcommand{\plainheadrulewidth}{0.5pt}   % 添加这一行，使章节首页也有横线
\pagestyle{fancy}


%------数学支持------
\RequirePackage{amsmath,amsfonts,amsthm,amssymb,amsbsy,bm,mathrsfs}
\newcommand*{\me}{\ensuremath{\mathrm{e}}}
\newcommand*{\mi}{\ensuremath{\mathrm{i}}}
\newcommand*{\dif}{\ensuremath{\,\mathrm{d}}}
\DeclareMathAlphabet{\mathsfsl}{OT1}{cmss}{m}{sl}
\newcommand*{\VEC}[1]{\ensuremath{\boldsymbol{#1}}}
\newcommand*{\MATRIX}[1]{\ensuremath{\mathsfsl{#1}}}
\newcommand*{\TENSOR}[1]{\ensuremath{\mathsfsl{#1}}}
\newcommand*{\HUA}[1]{\ensuremath{\mathscr{{#1}}}}
\newcommand*{\SHUANG}[1]{\ensuremath{\mathbb{{#1}}}}
\numberwithin{equation}{chapter}

%------图表支持与 caption 设置------
\RequirePackage{graphicx}
\graphicspath{{figures/}{figure/}{pictures/}{picture/}{pic/}{pics/}{image/}{images/}}
\RequirePackage{booktabs}
\RequirePackage{longtable}% 长表格跨页支持（表头重复、续表标注、表题仅在首页）
\RequirePackage{float}% 算法等自定义浮动体支持
\RequirePackage{amsmath}
\numberwithin{figure}{chapter}
\numberwithin{table}{chapter}

\RequirePackage[justification=centering]{caption}
% 直接使用加粗宋体族，避免间接调用失效
% 加 \bfseries 让 Latin 数字（2.1 等）也加粗（数字走 LMRoman，\bfseries 触发 LMRoman-Bold）
\DeclareCaptionFont{sdufigtabfont}{\zihao{5}\songb\bfseries}
\captionsetup[figure]{
  font = sdufigtabfont,
  labelsep = space,
  justification = centering
}
\captionsetup[table]{
  font = sdufigtabfont,
  labelsep = space,
  justification = centering
}

%------算法环境（伪代码排版）------
% 用法（见 ch3 示例）：
%   \begin{algorenv}{算法标题}          或  \begin{myalgorithm}[htbp]
%     \label{alg:xxx}                       \caption{算法标题}\label{alg:xxx}
%     输入：xxx\\ 输出：xxx\\                \hrule\vspace{4pt}
%     \begin{lstlisting}[language=...]       输入：xxx\\ 输出：xxx\\
%      伪代码（自动等宽、行号、缩进）         \begin{lstlisting}...\end{lstlisting}
%     \end{lstlisting}                    \end{myalgorithm}
%   \end{algorenv}
% 说明：标题“算法 2.1 标题”显示在算法上方、靠左对齐、宋体五号；
%       algorenv 会自动在标题与主体之间画分割线（\hrule）。
\newfloat{myalgorithm}{htbp}{loa}[chapter]
\floatname{myalgorithm}{算法}
\captionsetup[myalgorithm]{%
  font = sdufigtabfont,        % 宋体五号加粗（与图题表题一致）
  labelsep = quad,             % “算法 2.1”与标题文字间空一格
  justification = raggedright, % 靠左对齐
  singlelinecheck = false,     % 单行也保持左对齐
  position = top               % 标题显示在算法上方（float 宏包默认放底部）
}
% 便捷环境：\begin{algorenv}{标题} ... \end{algorenv}，自动加标题与分割线
% 标题“算法 3.1 标题”手动排版在算法上方（靠左、宋体五号加粗），
% 绕开 float 宏包 \caption 默认把标题收集到浮动体底部的问题。
% 排版细节：标题与分割线之间不加空行（\\[-2pt] 上移贴近）；
%           算法内伪代码无边框、与输入输出之间无空行（frame=none, aboveskip/belowskip=0），
%           但仍保留行号（全局 numbers=left）。
\newenvironment{algorenv}[1]{%
  \begin{myalgorithm}
  \refstepcounter{myalgorithm}% 手动递增算法编号（未用 \caption，故需手动 step，\label 才能引用）
  % 标题“算法 3.1 标题”在算法上方，靠左、宋体五号加粗；
  % \par 后 \nointerlineskip 抑制段落行距，使 \hrule 分割线紧贴标题文字（无空行）。
  {\zihao{5}\songb\bfseries 算法~\themyalgorithm\quad #1}\par
  \nointerlineskip
  \vspace{1.5mm}% 标题文字与分割线之间留 1.5mm 间距（约 1-2mm 之间）
  \hrule\vspace{4pt}
  % 算法主体：统一为五号字、五号行距（15.75pt，1.5 倍）
  \zihao{5}\setlength{\baselineskip}{15.75pt}
  % 伪代码：五号等宽、无边框；aboveskip 用负行距抵消 lstlisting 前的段落行距，
  % 使伪代码与输入/输出之间无空行（行号保留，来自全局 numbers=left）
  \lstset{frame=none, aboveskip=-\baselineskip, belowskip=0pt, basicstyle=\zihao{5}\ttfamily}
}{%
  \end{myalgorithm}
}

% 强制表格内文字为宋体五号
% 注意：不要对 table 环境用 \AtBeginEnvironment 强制 \songti，
% 否则会覆盖 caption 的 sdufigtabfont（\songb AutoFakeBold），导致表题无法加粗
% 也不要用 \BeforeBeginEnvironment{table}：它在环境组之外执行，\zihao{5} 会泄漏
% 到整个后续正文（正文从表格之后全变五号）。表格内部字号由 \AtBeginEnvironment{tabular} 控制。
\AtBeginEnvironment{tabular}{\zihao{5}\songti\selectfont}

\makeatletter
\newcommand{\figcaption}{\def\@captype{figure}\captionsetup{labelsep=space}\caption}
\newcommand{\tabcaption}{\def\@captype{table}\captionsetup{labelsep=space}\caption}
\makeatother

%------交叉引用------
\RequirePackage{hyperref}
% 链接统一黑色：linkcolor 控制 \ref/目录、citecolor 控制 \cite 角标、
% urlcolor 控制网址。必须显式设 citecolor，否则 hyperref 默认绿色角标。
\hypersetup{unicode,colorlinks=true,linkcolor=black,citecolor=black,urlcolor=black}
\ifbool{SDU@opt@print}{%
  \hypersetup{allcolors=black}
}{}

%--------目录-------------
\makeatletter
\def\@bfdottedtocline#1#2#3#4#5{%
\ifnum #1>\c@tocdepth \else
  \vskip \z@ \@plus.2\p@
  {\leftskip #2\relax \rightskip \@tocrmarg \parfillskip -\rightskip
   \parindent #2\relax\@afterindenttrue
   \interlinepenalty\@M
   \leavevmode \bfseries
   \@tempdima #3\relax
   \advance\leftskip \@tempdima \null\nobreak\hskip -\leftskip
   {#4}\normalfont\nobreak
   \leaders\hbox{$\m@th
      \mkern \@dotsep mu\hbox{.}\mkern \@dotsep
      mu$}\hfill
   \nobreak
   \hb@xt@\@pnumwidth{\hfil\normalfont \normalcolor #5}%
   \par}%
\fi}
\renewcommand*\l@chapter{\@bfdottedtocline{0}{0em}{1.5em}}
\makeatother

\ctexset{
  contentsname = {\centering\zihao{-2}\heiti\bfseries 目\hspace{2\ccwd}录},
}
\AtBeginDocument{%
  \addtocontents{toc}{\zihao{-4}\songti}%
}

%------摘要环境（中文）------
\newcommand\cnabstractname{摘\hspace{2\ccwd}要}
\newcommand\cnkeywordsname{关键词}
\newcommand\cnkeywords[1]{%
  \vspace{1cm}\noindent
  {\songb\zihao{-4}\cnkeywordsname:}% 使用加粗宋体 \songb
  {\songti\zihao{-4} #1}%
}
\newenvironment{cnabstract}{%
    \newpage
    \thispagestyle{empty}
    \phantomsection
    \vspace*{0.8\baselineskip}
    \centerline{\zihao{-2}\heiti\bfseries\cnabstractname}
    \vspace*{0.5\baselineskip}
    \setlength{\parindent}{2\ccwd}%
    \zihao{-4}\songti
}{%
    \clearpage
}

%------摘要环境（英文）------
\newcommand\enabstractname{ABSTRACT}
\newcommand\enkeywordsname{Key Words}
\newcommand\enkeywords[1]{%
  \vspace{1cm}\noindent
  {\bfseries\zihao{-4}\enkeywordsname:}%
  {\zihao{-4} #1}%
}
\newenvironment{enabstract}{%
    \newpage
    \thispagestyle{empty}
    \phantomsection
    \vspace*{0.8\baselineskip}
    \centerline{\zihao{-2}\bfseries\enabstractname}
    \vspace*{0.5\baselineskip}
    \setlength{\parindent}{2\ccwd}%
    \zihao{-4}
}{%
    \clearpage
}

%------参考文献设置------
% 国标版本由 \documentclass 的 bibstyle= 选项控制（见文件顶部声明），默认 gb7714-2025
% 需 biblatex-gb7714-2015 宏包 v1.1u+（2025-05 之后），MiKTeX 24.1 已自带 v1.1x；
% 模板自带宏包时请先看 SDUthesistemplate.tex 顶部的附带宏包说明
\makeatletter
\usepackage[backend=biber, style=\SDU@opt@bibstyle, gbpub=false, doi=false]{biblatex}
\makeatother
\addbibresource[location=local]{contents/reference.bib}
\defbibheading{myheading}[参考文献]{%
  \chapter*{\centering\bfseries\heiti\zihao{-2}#1}%
  \addcontentsline{toc}{chapter}{#1}
  \setlength{\parindent}{0pt}%
  \zihao{5}\songti
  \linespread{1}\selectfont
}
\AtBeginBibliography{%
  \setlength{\parindent}{0pt}%
  \zihao{5}\songti
  \linespread{1}\selectfont
}

%------中文风格（章节标题）------
\makeatletter
\ifSDU@opt@chsstyle
\CTEXoptions[figurename={图},tablename={表}]
\CTEXoptions[today=small]

\CTEXsetup[name={第,章}]{chapter}
\CTEXsetup[number={\chinese{chapter}}]{chapter}
\CTEXsetup[format={\centering}]{chapter}
\CTEXsetup[nameformat={\bfseries\heiti\zihao{3}}]{chapter}
\CTEXsetup[titleformat={\bfseries\heiti\zihao{3}}]{chapter}
\CTEXsetup[aftername={\quad{}}]{chapter}
\CTEXsetup[beforeskip={0.8\baselineskip}]{chapter}
\CTEXsetup[afterskip={0.5\baselineskip}]{chapter}

\CTEXsetup[format={\bfseries\heiti\flushleft\zihao{4}}]{section}
\CTEXsetup[beforeskip={0.5\baselineskip}]{section}
\CTEXsetup[afterskip={0.5\baselineskip}]{section}

\CTEXsetup[format={\bfseries\heiti\flushleft\zihao{-4}}]{subsection}
\CTEXsetup[beforeskip={0.5\baselineskip}]{subsection}
\CTEXsetup[afterskip={0.5\baselineskip}]{subsection}

\CTEXsetup[format={\bfseries\heiti\flushleft\zihao{-4}}]{subsubsection}
\CTEXsetup[beforeskip={0.5\baselineskip}]{subsubsection}
\CTEXsetup[afterskip={0.5\baselineskip}]{subsubsection}

\newcommand{\startappendices}{%
  \appendix
  \renewcommand{\thechapter}{\Alph{chapter}}
  \setcounter{chapter}{0}
  \CTEXsetup[
    name={附录~,},
    number=\thechapter,
    beforeskip=0.8\baselineskip,
    afterskip=0.5\baselineskip,
    indent=1em,
    format={\centering\bfseries\heiti\zihao{-2}}
  ]{chapter}
  \addtocontents{toc}{\protect\setlength{\parskip}{0pt}}%
}
\fi
\makeatother

%------外文原文与译文附录的英文标题命令------
% contents/translation.tex（外文原文及译文附录）用到 \echapter / \esection；
% 原模板漏定义导致 "Undefined control sequence" 报错，此处补上。
% 语义：在中文章/节标题下方居中显示对应的英文标题（原文是英文，标题需英文，
% 字号按学校规范：外文原文标题小二号加粗居中）。
% 注：研究生版模板的 \echapter 是把英文标题写入英文目录（toe）；本模板无英文
% 目录功能，故直接排版显示。如需英文目录可自行参照研究生模板扩展。
\newcommand{\echapter}[1]{%
  \par\vspace{1.2ex}%
  \centerline{\zihao{-2}\bfseries #1}%
  \par\vspace{0.8ex}%
}
\newcommand{\esection}[1]{%
  \par\vspace{0.6ex}%
  \centerline{\zihao{4}\bfseries #1}%
  \par\vspace{0.4ex}%
}

%------强制表格内字体为宋体五号（增强覆盖）------
% 同上：去掉 \AtBeginEnvironment{table}，否则表题 caption 会被覆盖
\RequirePackage{etoolbox}
\AtBeginEnvironment{tabular}{\zihao{5}\songti\selectfont}
\AtBeginEnvironment{tabularx}{\zihao{5}\songti\selectfont}
\AtBeginEnvironment{longtable}{\zihao{5}\songti\selectfont}
\let\oldtabular\tabular
\def\tabular{\zihao{5}\songti\selectfont\oldtabular}
\let\oldtabularx\tabularx
\def\tabularx{\zihao{5}\songti\selectfont\oldtabularx}

%------致谢（增加页眉显示）------
\newcommand{\acknowledgment}{%
    \clearpage
    \pagestyle{fancy}               % 确保致谢部分显示页眉
    \phantomsection
    \vspace*{0.8\baselineskip}
    \centerline{\zihao{-2}\heiti\bfseries{致\hspace{2\ccwd}谢}}
    \vspace*{0.5\baselineskip}
    \addcontentsline{toc}{chapter}{致\quad{}谢}
    \addcontentsline{toe}{chapter}{Acknowledgement}
    \setlength{\parindent}{2\ccwd}%
    \zihao{-4}\songti
    \par
}{%
    \clearpage
}

\RequirePackage{indentfirst}

%------封面与声明------
\input{sduthesis-front-cover.def}
\input{sduthesis-statement.def}

%------Make------
\newcommand{\maketitlepagestatement}{%
  \maketitlepage
  \thispagestyle{empty}
  \clearpage
  \makestatement
  \clearpage
  \setcounter{page}{1}
}

\newcommand{\maketableofcontents}{%
    \pagenumbering{Roman}
    \pagestyle{plain}               % 改为 plain，保留页码，无页眉
    \tableofcontents
    \clearpage
    \pagenumbering{arabic}
    \pagestyle{fancy}               % 正文恢复页眉
}

\AtBeginDocument{%
  \zihao{-4}%
  \setlength{\parindent}{2\ccwd}%
  \setlength{\parskip}{0pt}%
  \songti
}

\endinput 