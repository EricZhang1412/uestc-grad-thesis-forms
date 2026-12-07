% ============================================================================
%  uestc-form.cls
%  电子科技大学学术学位研究生学位论文开题报告、中期考评、预答辩报告表 LaTeX 文档类
%
%  设计风格、字体配置、参考文献接口参考：
%    bdebye/thesisuestc (https://github.com/bdebye/thesisuestc)
%  编译引擎：XeLaTeX（不依赖 CTeX，支持 Windows / macOS / Linux / Overleaf）
% ============================================================================

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{uestc-form}[2026/12/07 v1.0 UESTC Academic Graduate Thesis Forms Class]

% ---- 内部状态变量 ----
\newcommand{\uestc@formtitle}{学术学位研究生学位论文开题报告表}
\newcommand{\uestc@degreetype}{}
\newcommand{\uestc@fontset}{auto}
\newif\ifuestc@showheader
\uestc@showheaderfalse

% ---- 文档类选项 ----
\DeclareOption{proposal}{%
  \renewcommand{\uestc@formtitle}{学术学位研究生学位论文开题报告表}%
}
\DeclareOption{midterm}{%
  \renewcommand{\uestc@formtitle}{学术学位研究生学位论文中期考评表}%
}
\DeclareOption{predefense}{%
  \renewcommand{\uestc@formtitle}{学术学位研究生学位论文预答辩报告表}%
}
\DeclareOption{doctor}{%
  \renewcommand{\uestc@degreetype}{doctor}%
}
\DeclareOption{master}{%
  \renewcommand{\uestc@degreetype}{master}%
}
\DeclareOption{blank}{%
  \renewcommand{\uestc@degreetype}{}%
}
\DeclareOption{showheader}{%
  \uestc@showheadertrue
}
\DeclareOption{fandol}{%
  \renewcommand{\uestc@fontset}{fandol}%
}
\DeclareOption{windows}{%
  \renewcommand{\uestc@fontset}{windows}%
}
\DeclareOption{mac}{%
  \renewcommand{\uestc@fontset}{mac}%
}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}

\ProcessOptions\relax

\RequirePackage{fix-cm}
\LoadClass[10pt, a4paper, oneside]{article}

% ---- 引擎检测 ----
\RequirePackage{ifxetex}
\RequireXeTeX

% ---- 基础与排版宏包 ----
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\graphicspath{{./pic/}}

\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{booktabs}
\RequirePackage{multirow}
\RequirePackage{makecell}
\RequirePackage{etoolbox}

% 表单边框线宽（对齐 2023 版官方 Word：普通内容表 0.5pt，审查意见表局部设为 0.75pt）
\setlength{\heavyrulewidth}{1.5pt}
\setlength{\lightrulewidth}{0.5pt}
\setlength{\arrayrulewidth}{0.5pt}
\setlength{\cmidrulewidth}{0.5pt}

% 数学与定理环境
\RequirePackage[tbtags]{amsmath}
\RequirePackage{amssymb}
\RequirePackage{amsthm}
\RequirePackage{bm}

% 字体与中文支持（基于 fontspec + xeCJK，按文件名优先走 kpathsea，避免在 Overleaf 上触发慢速 Fontconfig 扫描）
\RequirePackage{fontspec}
\RequirePackage{xeCJK}
\xeCJKsetup{CJKmath=true}

% 1) 中文字体（宋体 + 黑体 + 楷体）
\ifdefstring{\uestc@fontset}{windows}{%
  \setCJKmainfont[AutoFakeBold=2.5, AutoFakeSlant=0.2]{SimSun}%
  \newCJKfontfamily{\heiti}[AutoFakeBold=2.5]{SimHei}%
  \newCJKfontfamily{\kaiti}[AutoFakeBold=2.5]{KaiTi}%
}{%
  \ifdefstring{\uestc@fontset}{mac}{%
    \setCJKmainfont[AutoFakeBold=2.5, AutoFakeSlant=0.2]{Songti SC}%
    \newCJKfontfamily{\heiti}[AutoFakeBold=2.5]{STHeiti}%
    \newCJKfontfamily{\kaiti}[AutoFakeBold=2.5]{Kaiti SC}%
  }{%
    % 正文宋体：优先本地 fonts/ 或根目录字体包，其次按文件名直接加载 TeX Live/Overleaf 内置 Fandol
    \IfFileExists{fonts/simsun.ttc}{%
      \setCJKmainfont[Path=fonts/, AutoFakeBold=2.5, AutoFakeSlant=0.2]{simsun.ttc}%
    }{%
      \IfFileExists{fzsong.ttf}{%
        \setCJKmainfont[AutoFakeBold=2.5, AutoFakeSlant=0.2]{fzsong.ttf}%
      }{%
        \IfFontExistsTF{FandolSong-Regular.otf}{%
          \setCJKmainfont[BoldFont=FandolSong-Bold.otf, AutoFakeSlant=0.2]{FandolSong-Regular.otf}%
        }{%
          \IfFontExistsTF{SimSun}{%
            \setCJKmainfont[AutoFakeBold=2.5, AutoFakeSlant=0.2]{SimSun}%
          }{%
            \IfFontExistsTF{Songti SC}{%
              \setCJKmainfont[AutoFakeBold=2.5, AutoFakeSlant=0.2]{Songti SC}%
            }{%
              \setCJKmainfont[AutoFakeBold=2.5, AutoFakeSlant=0.2]{Noto Serif CJK SC}%
            }%
          }%
        }%
      }%
    }%
    % 黑体（用于封面主标题与字段标签、每页一级标题等）
    \IfFileExists{fonts/simhei.ttf}{%
      \newCJKfontfamily{\heiti}[Path=fonts/, AutoFakeBold=2.5]{simhei.ttf}%
    }{%
      \IfFileExists{fzhei.ttf}{%
        \newCJKfontfamily{\heiti}[AutoFakeBold=2.5]{fzhei.ttf}%
      }{%
        \IfFontExistsTF{FandolHei-Regular.otf}{%
          \newCJKfontfamily{\heiti}[BoldFont=FandolHei-Bold.otf]{FandolHei-Regular.otf}%
        }{%
          \IfFontExistsTF{SimHei}{%
            \newCJKfontfamily{\heiti}[AutoFakeBold=2.5]{SimHei}%
          }{%
            \IfFontExistsTF{STHeiti}{%
              \newCJKfontfamily{\heiti}[AutoFakeBold=2.5]{STHeiti}%
            }{%
              \newCJKfontfamily{\heiti}[AutoFakeBold=2.5]{Noto Sans CJK SC}%
            }%
          }%
        }%
      }%
    }%
    % 楷体（用于封面落款与各表框内提示语，按文件名直接走 kpathsea 零 Fontconfig 开销）
    \IfFileExists{fonts/simkai.ttf}{%
      \newCJKfontfamily{\kaiti}[Path=fonts/, AutoFakeBold=2.5]{simkai.ttf}%
    }{%
      \IfFontExistsTF{FandolKai-Regular.otf}{%
        \newCJKfontfamily{\kaiti}[AutoFakeBold=2.5]{FandolKai-Regular.otf}%
      }{%
        \IfFontExistsTF{KaiTi}{%
          \newCJKfontfamily{\kaiti}[AutoFakeBold=2.5]{KaiTi}%
        }{%
          \IfFontExistsTF{Kaiti SC}{%
            \newCJKfontfamily{\kaiti}[AutoFakeBold=2.5]{Kaiti SC}%
          }{%
            \newcommand{\kaiti}{\normalfont}%
          }%
        }%
      }%
    }%
  }%
}

% 2) 西文字体（Times New Roman / TeX Gyre Termes）
\ifdefstring{\uestc@fontset}{windows}{%
  \setmainfont{Times New Roman}%
}{%
  \ifdefstring{\uestc@fontset}{mac}{%
    \setmainfont{Times New Roman}%
  }{%
    \IfFileExists{fonts/times.ttf}{%
      \setmainfont[
        Path=fonts/,
        BoldFont=timesbd.ttf,
        ItalicFont=timesi.ttf,
        BoldItalicFont=timesbi.ttf
      ]{times.ttf}%
    }{%
      \IfFileExists{times.ttf}{%
        \setmainfont[
          BoldFont=timesbd.ttf,
          ItalicFont=timesi.ttf,
          BoldItalicFont=timesbi.ttf
        ]{times.ttf}%
      }{%
        \IfFontExistsTF{texgyretermes-regular.otf}{%
          \setmainfont[
            BoldFont=texgyretermes-bold.otf,
            ItalicFont=texgyretermes-italic.otf,
            BoldItalicFont=texgyretermes-bolditalic.otf
          ]{texgyretermes-regular.otf}%
        }{%
          \IfFontExistsTF{Times New Roman}{%
            \setmainfont{Times New Roman}%
          }{%
            \IfFontExistsTF{Liberation Serif}{%
              \setmainfont{Liberation Serif}%
            }{}%
          }%
        }%
      }%
    }%
  }%
}

% 兼容 TeX Live 2024+ 的 fontspec（已内置 \strong）与 thesis-uestc.cls 宏风格
\let\strong\@undefined
\newcommand{\strong}{\heiti}

% 其他辅助宏包（先加载 geometry 再加载 fancyhdr，确保页眉页脚宽度与 17cm 版心一致）
\RequirePackage{indentfirst}
\RequirePackage{enumitem}
\RequirePackage[a4paper, top=2.0cm, bottom=2.0cm, left=2.0cm, right=2.0cm, footskip=0.75cm]{geometry}
\RequirePackage{fancyhdr}
\RequirePackage[font={small}, labelsep=space, skip=6pt]{caption}
\RequirePackage[labelformat=simple]{subcaption}
\RequirePackage{cite}
\RequirePackage{tcolorbox}
\tcbuselibrary{breakable,skins}
\RequirePackage[hyphens]{xurl}
\RequirePackage[
  colorlinks=true,
  citecolor=black,
  linkcolor=black,
  urlcolor=black,
  bookmarksnumbered,
  bookmarksdepth=3
]{hyperref}

\urlstyle{rm}
\raggedbottom

% ---- 中文字号快捷命令（严格对齐 Word 2023 网格 linePitch=312 twips = 15.6pt） ----
\newcommand{\yihao}{\fontsize{26pt}{32pt}\selectfont}
\newcommand{\erhao}{\fontsize{22pt}{28pt}\selectfont}
\newcommand{\xiaoer}{\fontsize{18pt}{24pt}\selectfont}
\newcommand{\sanhao}{\fontsize{16pt}{22pt}\selectfont}
\newcommand{\xiaosan}{\fontsize{15pt}{21pt}\selectfont}
\newcommand{\sihao}{\fontsize{14pt}{20pt}\selectfont}
\newcommand{\xiaosi}{\fontsize{12pt}{17pt}\selectfont}
\newcommand{\wuhao}{\fontsize{10.5pt}{15.6pt}\selectfont}
\newcommand{\xiaowu}{\fontsize{9pt}{12.5pt}\selectfont}

\renewcommand{\normalsize}{%
  \@setfontsize\normalsize{10.5pt}{15.6pt}%
  \abovedisplayskip 6pt plus 2pt minus 2pt
  \abovedisplayshortskip 4pt plus 2pt
  \belowdisplayshortskip 6pt plus 2pt minus 2pt
  \belowdisplayskip \abovedisplayskip
  \let\@listi\@listI
}
\normalsize
\renewcommand{\small}{\@setfontsize\small{10.5pt}{15pt}}
\renewcommand{\footnotesize}{\@setfontsize\footnotesize{9pt}{12pt}}

% ---- 基础行距、段首缩进与图表标题设置（默认正文五号 10.5pt，首行缩进 2 字符 = 21pt） ----
\setlength{\parindent}{21pt}
\setlist{noitemsep, topsep=2pt, parsep=0pt}

\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}
\renewcommand{\thesubfigure}{(\alph{subfigure})}
\captionsetup[figure]{aboveskip=6pt, belowskip=2pt}
\captionsetup[table]{aboveskip=4pt, belowskip=6pt}

% ---- 页眉页脚设置 ----
\setlength{\headheight}{15pt}
\pagestyle{fancy}
\fancyhf{}
\ifuestc@showheader
  \fancyhead[C]{\wuhao 电子科技大学\uestc@formtitle}
  \renewcommand{\headrulewidth}{0.4pt}
\else
  \renewcommand{\headrulewidth}{0pt}
\fi
\fancyfoot[C]{\xiaowu\thepage}

% ---- 兼容 thesis-uestc.cls 的中文标点与常用命令 ----
\newcommand{\chinesecolon}{\char"FF1A}
\newcommand{\chinesespace}{\char"3000}
\newcommand{\chineseperiod}{\char"3002}
\newcommand{\chinesequestion}{\char"FF1F}
\newcommand{\chineseexclamation}{\char"FF01}
\newcommand{\chinesecomma}{\char"FF0C}
\newcommand{\chinesesemicolon}{\char"FF1B}
\newcommand{\chineseleftparenthesis}{\char"FF08}
\newcommand{\chineserightparenthesis}{\char"FF09}
\newcommand{\citing}[1]{\textsuperscript{\cite{#1}}}

% ---- 矢量复选框（不依赖字体字形，跨平台一致，随当前字号自动缩放并与中文垂直居中） ----
\newcommand{\uncheckedbox}{%
  \tikz[baseline=0.08em]\draw[line width=0.65pt] (0,0) rectangle (0.78em,0.78em);%
}
\newcommand{\checkedbox}{%
  \tikz[baseline=0.08em]{%
    \draw[line width=0.65pt] (0,0) rectangle (0.78em,0.78em);%
    \draw[line width=0.9pt, line cap=round, line join=round]
      (0.14em,0.38em) -- (0.34em,0.17em) -- (0.67em,0.63em);%
  }%
}
% 用法：\uestc@checkmatch{<宏名>}{<英文键>}{<中文键>}
\newcommand{\uestc@checkmatch}[3]{%
  \ifdefstring{#1}{#2}{\checkedbox}{%
    \ifdefstring{#1}{#3}{\checkedbox}{\uncheckedbox}%
  }%
}

% ---- 公共元数据命令（可在 metadata.tex 中统一填写，也可在各表主文件中单独覆盖） ----
\newcommand{\uestc@title}{}
\newcommand{\uestc@author}{}
\newcommand{\uestc@advisor}{}
\newcommand{\uestc@school}{}
\newcommand{\uestc@major}{}
\newcommand{\uestc@studentnumber}{}
\newcommand{\uestc@dateyear}{}
\newcommand{\uestc@datemonth}{}
\newcommand{\uestc@dateday}{}

\newcommand{\uestc@topictype}{}
\newcommand{\uestc@topicsource}{}
\newcommand{\uestc@proposalyear}{}
\newcommand{\uestc@proposalmonth}{}
\newcommand{\uestc@proposalday}{}
\newcommand{\uestc@creditmet}{}
\newcommand{\uestc@achievementmet}{}

\renewcommand{\title}[1]{\renewcommand{\uestc@title}{#1}}
\renewcommand{\author}[1]{\renewcommand{\uestc@author}{#1}}
\newcommand{\advisor}[1]{\renewcommand{\uestc@advisor}{#1}}
\newcommand{\school}[1]{\renewcommand{\uestc@school}{#1}}
\newcommand{\major}[1]{\renewcommand{\uestc@major}{#1}}
\newcommand{\studentnumber}[1]{\renewcommand{\uestc@studentnumber}{#1}}
\newcommand{\degreetype}[1]{\renewcommand{\uestc@degreetype}{#1}}
\newcommand{\formtitle}[1]{\renewcommand{\uestc@formtitle}{#1}}

% \formdate{年}{月}{日}，留空则显示空白待手写
\newcommand{\formdate}[3]{%
  \renewcommand{\uestc@dateyear}{#1}%
  \renewcommand{\uestc@datemonth}{#2}%
  \renewcommand{\uestc@dateday}{#3}%
}

% 课题类型：basic / 基础研究；applied_basic / 应用基础研究；applied / 应用研究；留空则不勾选
\newcommand{\topictype}[1]{\renewcommand{\uestc@topictype}{#1}}
% 课题来源：vertical / 纵向；horizontal / 横向；self / 自拟；留空则不勾选
\newcommand{\topicsource}[1]{\renewcommand{\uestc@topicsource}{#1}}

% 中期考评：开题报告通过时间 \proposalpassdate{年}{月}{日}
\newcommand{\proposalpassdate}[3]{%
  \renewcommand{\uestc@proposalyear}{#1}%
  \renewcommand{\uestc@proposalmonth}{#2}%
  \renewcommand{\uestc@proposalday}{#3}%
}

% 是否达到学分要求 / 研究成果要求：yes / 是；no / 否；留空则不勾选
\newcommand{\creditmet}[1]{\renewcommand{\uestc@creditmet}{#1}}
\newcommand{\achievementmet}[1]{\renewcommand{\uestc@achievementmet}{#1}}

% 快捷渲染命令（供表格内部调用）
\newcommand{\showtopictype}{%
  \uestc@checkmatch{\uestc@topictype}{basic}{基础研究}基础研究\hspace{2em}%
  \uestc@checkmatch{\uestc@topictype}{applied_basic}{应用基础研究}应用基础研究\hspace{2em}%
  \uestc@checkmatch{\uestc@topictype}{applied}{应用研究}应用研究%
}
\newcommand{\showtopicsource}{%
  \uestc@checkmatch{\uestc@topicsource}{vertical}{纵向}纵向\hspace{3em}%
  \uestc@checkmatch{\uestc@topicsource}{horizontal}{横向}横向\hspace{3em}%
  \uestc@checkmatch{\uestc@topicsource}{self}{自拟}自拟%
}
\newcommand{\showcreditmet}{%
  \uestc@checkmatch{\uestc@creditmet}{yes}{是}是\hspace{2em}%
  \uestc@checkmatch{\uestc@creditmet}{no}{否}否%
}
\newcommand{\showachievementmet}{%
  \uestc@checkmatch{\uestc@achievementmet}{yes}{是}是\hspace{2em}%
  \uestc@checkmatch{\uestc@achievementmet}{no}{否}否%
}
\newcommand{\showproposalpassdate}{%
  \underline{\makebox[3.2em][c]{\vphantom{0}\uestc@proposalyear}}年%
  \underline{\makebox[2.2em][c]{\vphantom{0}\uestc@proposalmonth}}月%
  \underline{\makebox[2.2em][c]{\vphantom{0}\uestc@proposalday}}日%
}
\newcommand{\voteunderline}{\underline{\hspace{2.2em}}}

% ---- 封面生成命令（1:1 复刻电子科技大学研究生院 2023 版官方 Word 三表封面） ----
% 依据官方 docx XML 与渲染校准：边距 T=2.5 B=2.5 L=2.6 R=2.1cm；校名黑体28pt；
% 表名黑体23pt(字距加宽对齐至~15.4cm)；所有字段标签按“攻读学位级别”6字等宽对齐冒号；
% 下划线宽 7.15cm、行距 37.5pt；填表日期下划线与上方下划线等宽等粗；落款楷体16pt。
\newlength{\uestc@coverlabelwd}
\newlength{\uestc@coverfieldwd}
\newcommand{\uestc@coverfield}[2]{%
  \settowidth{\uestc@coverfieldwd}{#2}%
  \ifdim\uestc@coverfieldwd>#1\relax
    \resizebox{#1}{!}{#2}%
  \else
    #2%
  \fi
}
\newcommand{\uestc@dateblank}[2]{%
  \makebox[#1][l]{\rlap{\rule[-6pt]{#1}{0.75pt}}\makebox[#1][c]{\vphantom{0}#2}}%
}
\newcommand{\uestc@covertitle}[1]{%
  \begingroup\let\\\space\settowidth{\@tempdima}{#1}\global\uestc@coverfieldwd=\@tempdima\endgroup
  \ifdim\uestc@coverfieldwd>13.8cm\relax
    \smash[b]{\parbox[t]{7.15cm}{\centering\fontsize{13pt}{38.25pt}\selectfont #1}}%
  \else
    \smash[b]{\parbox[t]{7.15cm}{\centering\fontsize{15pt}{38.25pt}\selectfont #1}}%
  \fi
}

\newcommand{\makecover}{%
  \newgeometry{top=2.5cm, bottom=2.5cm, left=2.6cm, right=2.1cm}%
  \thispagestyle{empty}%
  \pdfbookmark[1]{封面}{cover}%
  \begin{center}
    \vspace*{28pt}
    {\heiti\fontsize{28pt}{34pt}\selectfont 电\hspace{0.55em}子\hspace{0.55em}科\hspace{0.55em}技\hspace{0.55em}大\hspace{0.55em}学}\\[20pt]
    {\heiti\fontsize{23pt}{28pt}\selectfont \xeCJKsetup{CJKglue=\hskip 4.6pt}\uestc@formtitle}\\[112pt]

    % 封面信息区（严格对齐原版 Word：所有冒号按 6 字宽度垂直对齐，下划线宽 7.15cm，行距 37.5pt）
    \begingroup
    \linespread{1.0}\selectfont
    \renewcommand{\arraystretch}{1.0}%
    \setlength{\extrarowheight}{0pt}%
    \setlength{\tabcolsep}{0pt}%
    \setlength{\arrayrulewidth}{0.75pt}%
    \heiti\fontsize{15pt}{15pt}\selectfont
    \settowidth{\uestc@coverlabelwd}{攻读学位级别}%
    \begin{tabular}{@{}l@{\hspace{4pt}}p{7.15cm}@{}}
      \rule[-6pt]{0pt}{37.5pt}\makebox[\uestc@coverlabelwd][s]{攻读学位级别}： &
        \hspace{0.35em}%
        \uestc@checkmatch{\uestc@degreetype}{doctor}{博士}\hspace{0.08em}博士\hspace{3.6em}%
        \uestc@checkmatch{\uestc@degreetype}{master}{硕士}\hspace{0.08em}硕士 \\
      \rule[-6pt]{0pt}{37.5pt}\makebox[\uestc@coverlabelwd][s]{学\hfill 科\hfill 专\hfill 业}： &
        \centering\arraybackslash \uestc@coverfield{7.0cm}{\uestc@major} \\
      \cline{2-2}
      \rule[-6pt]{0pt}{37.5pt}\makebox[\uestc@coverlabelwd][s]{学\hfill 院}： &
        \centering\arraybackslash \uestc@coverfield{7.0cm}{\uestc@school} \\
      \cline{2-2}
      \rule[-6pt]{0pt}{37.5pt}\makebox[\uestc@coverlabelwd][s]{学\hfill 号}： &
        \centering\arraybackslash \uestc@coverfield{7.0cm}{\uestc@studentnumber} \\
      \cline{2-2}
      \rule[-6pt]{0pt}{37.5pt}\makebox[\uestc@coverlabelwd][s]{姓\hfill 名}： &
        \centering\arraybackslash \uestc@coverfield{7.0cm}{\uestc@author} \\
      \cline{2-2}
      \rule[-6pt]{0pt}{37.5pt}\makebox[\uestc@coverlabelwd][s]{论\hfill 文\hfill 题\hfill 目}： &
        \uestc@covertitle{\uestc@title} \\
      \cline{2-2}
      \rule[-6pt]{0pt}{37.5pt} & \\
      \cline{2-2}
      \rule[-6pt]{0pt}{37.5pt}\makebox[\uestc@coverlabelwd][s]{指\hfill 导\hfill 教\hfill 师}： &
        \centering\arraybackslash \uestc@coverfield{7.0cm}{\uestc@advisor} \\
      \cline{2-2}
      \rule[-6pt]{0pt}{37.5pt}\makebox[\uestc@coverlabelwd][s]{填\hfill 表\hfill 日\hfill 期}： &
        \uestc@dateblank{2.37cm}{\uestc@dateyear}年%
        \uestc@dateblank{1.58cm}{\uestc@datemonth}月%
        \uestc@dateblank{1.58cm}{\uestc@dateday}日 \\
    \end{tabular}%
    \endgroup

    \vfill
    {\kaiti\fontsize{16pt}{20pt}\selectfont 电子科技大学研究生院}
    \vspace*{0.6cm}
  \end{center}
  \restoregeometry
  \setcounter{page}{1}%
}

% ---- 表格辅助列类型与宽度计算宏 ----
\newcolumntype{C}[1]{>{\centering\arraybackslash}m{#1}}
\newcolumntype{L}[1]{>{\raggedright\arraybackslash}m{#1}}
\newcolumntype{P}[1]{>{\raggedright\arraybackslash}p{#1}}
\newcolumntype{Y}{>{\centering\arraybackslash}X}
\newcolumntype{Z}{>{\raggedright\arraybackslash}X}

\newcommand{\fullcellwidth}{\the\dimexpr\textwidth-2\tabcolsep-2\arrayrulewidth\relax}
\newcommand{\restcellwidth}[1]{\the\dimexpr\textwidth-#1-4\tabcolsep-3\arrayrulewidth\relax}

% ---- 一级表页标题（对齐原版 Word：左对齐、黑体四号 14pt、自动编号“一、二、三、…”，自动换页并生成 PDF 书签） ----
\newcounter{uestc@formsec}
\newcommand{\uestc@zhsecnum}{%
  \ifcase\value{uestc@formsec}\or 一\or 二\or 三\or 四\or 五\or 六\or 七\or 八\or 九\or 十\else \arabic{uestc@formsec}\fi
}
\newcommand{\formsection}[2][]{%
  \clearpage
  \stepcounter{uestc@formsec}%
  \phantomsection
  \ifstrempty{#1}{%
    \pdfbookmark[1]{\uestc@zhsecnum、#2}{formsec:\the\value{uestc@formsec}}%
  }{%
    \pdfbookmark[1]{\uestc@zhsecnum、#1}{formsec:\the\value{uestc@formsec}}%
  }%
  \noindent{\sihao\heiti \uestc@zhsecnum、#2}\par\nopagebreak\vspace{4pt}%
}

% ---- 表单可跨页内容框（解决 Word“可续页”单元格在 LaTeX 表格中无法跨页的问题） ----
% 1) 普通全宽可跨页表单框：
%    \begin{formbox}[可选 tcolorbox 选项，如 height fill=true]{顶部楷体提示语} ... \end{formbox}
%    说明：默认与上方表格无缝拼接（顶部偏移 -\arrayrulewidth）；若是本页首个表格元素，请加 [firstbox]
\tcbset{
  firstbox/.style={before=\par\nointerlineskip},
}

\newtcolorbox{formbox}[2][]{%
  breakable,
  parbox=false,
  sharp corners,
  width=\textwidth,
  colback=white,
  colframe=black,
  boxrule=\arrayrulewidth,
  left=4.5pt,
  right=4.5pt,
  top=4pt,
  bottom=6pt,
  before=\par\nointerlineskip\vspace{-\arrayrulewidth},
  after=\par\nointerlineskip,
  before upper={%
    \ifstrempty{#2}{}{%
      \noindent{\xiaosi\kaiti #2}\par\vspace{6pt}%
    }%
    \wuhao
    \setlength{\parindent}{21pt}%
  },
  #1
}

% 2) 带左侧竖排标题栏的可跨页表单框（用于开题报告表“学位论文研究内容”）：
%    \begin{sideformbox}[可选 tcolorbox 选项]{左栏宽度}{左侧竖排内容}{顶部楷体提示语} ... \end{sideformbox}
\newtcolorbox{sideformbox}[4][]{%
  enhanced,
  breakable,
  parbox=false,
  sharp corners,
  width=\textwidth,
  colback=white,
  colframe=black,
  boxrule=\arrayrulewidth,
  left=\the\dimexpr #2 + 4.5pt\relax,
  right=4.5pt,
  top=4pt,
  bottom=6pt,
  before=\par\nointerlineskip\vspace{-\arrayrulewidth},
  after=\par\nointerlineskip,
  underlay unbroken and first={%
    \draw[line width=\arrayrulewidth, black]
      ([xshift=#2]interior.north west) -- ([xshift=#2]interior.south west);
    \node[anchor=center, align=center, inner sep=1pt]
      at ([xshift=\the\dimexpr #2/2\relax]interior.west) {#3};
  },
  underlay middle and last={%
    \draw[line width=\arrayrulewidth, black]
      ([xshift=#2]interior.north west) -- ([xshift=#2]interior.south west);
  },
  before upper={%
    \ifstrempty{#4}{}{%
      \noindent{\xiaosi\kaiti #4}\par\vspace{6pt}%
    }%
    \wuhao
    \setlength{\parindent}{21pt}%
  },
  #1
}

% 无缝拼接在 formbox 下方的表格辅助命令
\newcommand{\joinbelowtable}{\par\nointerlineskip\vspace{-\arrayrulewidth}}

% ---- 表单框内部子标题、非浮动图表环境 ----
\newcommand{\boxsec}[1]{%
  \par\addvspace{5pt}%
  \noindent{\wuhao\heiti #1}\par\nopagebreak\vspace{2pt}%
}
\newcommand{\boxsubsec}[1]{%
  \par\addvspace{3pt}%
  \noindent{\wuhao\bfseries #1}\par\nopagebreak\vspace{1pt}%
}

% 表单框内插图与插表（使用 minipage + captionof，避免 float 报错且防止图题分离）
\newenvironment{formfigure}{%
  \par\addvspace{5pt}%
  \noindent\begin{minipage}{\linewidth}\centering%
}{%
  \end{minipage}\par\addvspace{5pt}%
}

\newenvironment{formtable}{%
  \par\addvspace{5pt}%
  \noindent\begin{minipage}{\linewidth}\centering\small%
}{%
  \end{minipage}\par\addvspace{5pt}%
}

% ---- 审查意见签字块辅助宏（精确复刻 2023 版 Word 三种签字排版） ----
% 1) 签字标签与日期同在右侧（用于学院意见、预答辩决议/分委会意见）：
%    \opinionblock[可选预填意见]{带字体格式的提示标题}{空白书写高度}{签字标签}
\newcommand{\opinionblock}[4][]{%
  \noindent #2\par
  \ifstrempty{#1}{%
    \vspace{#3}%
  }{%
    \vspace{4pt}{\wuhao\setlength{\parindent}{21pt}\indent #1\par}\vspace{6pt}%
  }%
  \noindent\hspace*{5.2cm}{\xiaosi #4}\hfill{\xiaosi 年\hspace{2.0em}月\hspace{2.0em}日\hspace{0.5em}}\mbox{}%
}
% 2) 签字标签居左、日期居右（用于开题/中期“1.导师意见”）：
\newcommand{\opinionblockleft}[4][]{%
  \noindent #2\par
  \ifstrempty{#1}{%
    \vspace{#3}%
  }{%
    \vspace{4pt}{\wuhao\setlength{\parindent}{21pt}\indent #1\par}\vspace{6pt}%
  }%
  \noindent{\wuhao #4}\hfill{\wuhao 年\hspace{2.0em}月\hspace{2.0em}日\hspace{0.5em}}\mbox{}%
}
% 3) 签字标签偏右、日期另起一行居右（用于开题/中期“考评组意见”）：
\newcommand{\opinionblocktwoline}[4][]{%
  \noindent #2\par
  \ifstrempty{#1}{%
    \vspace{#3}%
  }{%
    \vspace{4pt}{\wuhao\setlength{\parindent}{21pt}\indent #1\par}\vspace{6pt}%
  }%
  \noindent\hspace*{6.2cm}{\xiaosi #4}\par\vspace{6pt}%
  \noindent\hfill{\xiaosi 年\hspace{2.0em}月\hspace{2.0em}日\hspace{0.5em}}\mbox{}%
}

% ---- 参考文献与研究成果列表（兼容 bdebye/thesisuestc 的 thesis-uestc.bst） ----
\renewcommand{\@biblabel}[1]{[#1]\hfill}

\newcounter{uestc@bib@total}
\pretocmd{\bibitem}{\stepcounter{uestc@bib@total}}{}{}
\newcommand{\bstlabelmark}{lo}

\AtBeginDocument{%
  \@ifundefined{uestc@bib@prevcount}{\def\uestc@bib@prevcount{0}}{}%
  \ifnum\uestc@bib@prevcount>99\relax
    \renewcommand{\bstlabelmark}{loo}%
    \setlength{\labelsep}{3pt}%
  \fi
  \setlength{\abovedisplayskip}{6pt}%
  \setlength{\belowdisplayskip}{6pt}%
  \setlength{\abovedisplayshortskip}{6pt}%
  \setlength{\belowdisplayshortskip}{6pt}%
}

\newcommand{\uestc@bibtitle}{主要参考文献}

% 重定义 thebibliography，使其能够自然嵌入可跨页 formbox 内排版
\renewenvironment{thebibliography}[1]{%
  \ifdefempty{\uestc@bibtitle}{}{%
    \par\addvspace{6pt}%
    \noindent{\wuhao\heiti \uestc@bibtitle}\par\nopagebreak\vspace{3pt}%
  }%
  \list{\@biblabel{\@arabic\c@enumiv}}{%
    \settowidth\labelwidth{\@biblabel{#1}}%
    \leftmargin\labelwidth
    \advance\leftmargin\labelsep
    \setlength{\topsep}{2pt}%
    \setlength{\partopsep}{0pt}%
    \setlength{\itemsep}{2pt}%
    \setlength{\parsep}{0pt}%
    \usecounter{enumiv}%
    \let\p@enumiv\@empty
    \renewcommand\theenumiv{\@arabic\c@enumiv}%
  }%
  \sloppy
  \clubpenalty4000
  \@clubpenalty \clubpenalty
  \widowpenalty4000%
  \sfcode`\.\@m
}{%
  \def\@noitemerr{\@latex@warning{Empty `thebibliography' environment}}%
  \endlist
  \if@filesw
    \immediate\write\@auxout{%
      \string\gdef\string\uestc@bib@prevcount{\the\value{uestc@bib@total}}}%
  \fi
}

% 在表单框内调用 BibTeX 输出参考文献（默认标题“主要参考文献”，可用可选参数覆盖或留空）
\newcommand{\formbibliography}[2][主要参考文献]{%
  \begingroup
  \renewcommand{\uestc@bibtitle}{#1}%
  \bibliographystyle{thesis-uestc}%
  \bibliography{#2}%
  \endgroup
}

% 手动录入阶段性研究成果列表环境（样式与官方中期考评表范例一致）
\newenvironment{achievementlist}{%
  \begin{enumerate}[label={[\arabic*]}, leftmargin=2.2em, labelsep=0.4em, itemsep=3pt, topsep=3pt]%
  \wuhao
}{%
  \end{enumerate}%
}

% ---- 定理类环境（对齐 thesis-uestc.cls） ----
\newtheoremstyle{uestc-dotless}{3pt}{3pt}{\normalfont}{21pt}{\strong}{}{ }{}
\theoremstyle{uestc-dotless}
\newtheorem{theorem}{定理}
\newtheorem{axiom}{公理}
\newtheorem{corollary}{推论}
\newtheorem{lemma}{引理}
\newtheorem{definition}{定义}
\newtheorem{example}{例子}
\newtheorem{proposition}{命题}
\renewcommand{\qedsymbol}{$\blacksquare$}
\renewcommand{\proofname}{证明}

\endinput
