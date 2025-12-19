%%=============================================================================
%% xmu-thesis-grd.cls for Xiamen University Graduate Thesis
%% modified by Maozhong Fu
%% Version: 1.2
%% Last update: 2021/12/28
%% Based on BIT-thesis at https://github.com/BIT-thesis/LaTeX-template
%%==============================================================================

%% math packages -- conflict with xunicode
\RequirePackage{amsmath,amsthm,amsfonts,amssymb,bm,mathrsfs}
\RequirePackage{upgreek} % 直立希腊字母字体
\RequirePackage[final]{pdfpages}
\RequirePackage{ragged2e}
\usepackage{tabularx}
\usepackage{tikz}

\NeedsTeXFormat{LaTeX2e}[2005/12/01]
\ProvidesClass{xmu-thesis-grd}[2021/12/28 v1.2 xmu-thesis-grd document class]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\newif\ifxmu@master\xmu@masterfalse
\newif\ifxmu@doctor\xmu@doctorfalse
\newif\ifxmu@istwoside\xmu@istwosidefalse
\newif\ifxmu@pdf\xmu@pdffalse
\newif\ifxmu@compact\xmu@compactfalse
\DeclareOption{twoside}{\xmu@istwosidetrue}
\DeclareOption{master}{\xmu@mastertrue}
\DeclareOption{doctor}{\xmu@doctortrue}
\DeclareOption{pdf}{\xmu@pdftrue}
\DeclareOption{compact}{\xmu@compacttrue}

\ProcessOptions\relax
\ifxmu@istwoside
	\LoadClass[zihao=-4,a4paper,twoside,openright,UTF8,space=auto]{ctexbook}
\else
	\LoadClass[zihao=-4,a4paper,oneside,openany,UTF8,space=auto]{ctexbook}
\fi

%% 论文原创性和论文著作权使用声明内容
\def\xmu@label@originality@title{厦门大学学位论文（实践成果报告）原创性声明}
\def\xmu@label@originality@authorsign{声明人~~~~（签名）：}
\def\xmu@label@originality@supervisorsign{指导教师（签名）：}
\def\xmu@label@originality@signdate{~~~~~~~~年~~~~月~~~~日}
\def\xmu@label@originality@content{本人呈交的学位论文（实践成果报告）是本人在导师指导下,独立完成的研究成果。本人在论文（报告）写作中参考其他个人或集体已经发表的研究成果，均在文中以适当方式明确标明，并符合法律规范和《厦门大学研究生学术活动规范（试行）》。\par
	另外，该学位论文（实践成果报告）为（~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~）课题（组）的研究成果，获得（~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~）课题（组）经费或实验室的资助，在（~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~）实验室完成。（请在以上括号内填写课题或课题组负责人或实验室名称，未有此项声明内容的，可以不作特别声明。）\par
	本人声明该学位论文（实践成果报告）不存在剽窃、抄袭等学术不端行为，并愿意承担因学术不端行为所带来的一切后果和法律责任。
}

\def\xmu@label@copyright@title{厦门大学学位论文（实践成果报告）著作权使用声明}
\def\xmu@label@copyright@content{本人同意厦门大学根据《中华人民共和国学位法》和学校相关文件保留和使用此学位论文（实践成果报告），并向主管部门或其指定机构送交学位论文（实践成果报告）（包括纸质版和电子版），允许学位论文（实践成果报告）进入厦门大学图书馆及其数据库被查阅、借阅。本人同意厦门大学将学位论文（实践成果报告）加入全国博士、硕士学位论文共建单位数据库进行检索，将学位论文（实践成果报告）的标题和摘要汇编出版，采用影印、缩印或者其它方式合理复制学位论文（实践成果报告）。\par
	本学位论文（实践成果报告）属于：\par
	（\hspace{4.5em}） 1.经厦门大学保密委员会审查核定的涉密学位论文（实践成果报告），于~~~~~~~~年~~~~月~~~~日解密，解密后适用上述授权。\par
	（\hspace{4.5em}） 2.不涉密，适用上述授权。\par
	（请在以上相应括号内打“√”或填上相应内容。涉密学位论文（实践成果报告）应是已经厦门大学保密委员会审定过的学位论文（实践成果报告），未经厦门大学保密委员会审定的学位论文（实践成果报告）均为公开学位论文（实践成果报告）。此声明栏不填写的，默认为公开学位论文（实践成果报告），均适用上述授权。）
}
\def\xmu@label@copyright@authorsign{声明人（签名）：}
\def\xmu@label@copyright@signdate{~~~~~~~~年~~~~月~~~~日}

%% 学位论文答辩委员会名单
\def\xmu@label@namelist@title{学位论文答辩委员会名单}

%% 定义一些标签
\def\xmu@label@namelist{学位论文答辩委员会名单}
\def\xmu@label@abstract{摘~~~~要}
\def\xmu@label@compactabstract{摘要}
\def\xmu@label@enabstract{Abstract}
%%
\def\xmu@label@abstractincontent{Abstract}
\def\xmu@label@enabstractincontent{Abstract}
\def\xmu@label@keywords{关键词：}
\def\xmu@label@enkeywords{Keywords:~}
\def\xmu@label@appendix{附录}
\def\xmu@label@enappendix{Appendix}
\def\xmu@label@publications{在学期间完成的相关学术成果}
\def\xmu@label@enpublications{Relevant Academic Achievements Completed During the Acad-\linebreak emic Period}
\def\xmu@label@reference{参考文献}
\def\xmu@label@enreference{References}
\def\xmu@label@acknowledgements{致~~~~谢}
\def\xmu@label@compactacknowledgements{致谢}
\def\xmu@label@enacknowledgements{Acknowledgements}
\def\xmu@label@contents{目~~~~录}
\def\xmu@label@compactcontents{目录}
\def\xmu@label@encontents{Contents}
%%
\def\xmu@label@encontentszh{Contents}
\def\xmu@label@encontentsen{Contents}
\def\xmu@label@acronymlist{主要缩略词表}
\def\xmu@label@symbollist{主要符号表}
\def\xmu@label@enacronymlist{List of Acronyms}
\def\xmu@label@ensymbollist{List of Symbols}
\def\xmu@label@figurelist{图索引}
\def\xmu@label@enfigurelist{List of Figures}
\def\xmu@label@tablelist{表索引}
\def\xmu@label@entablelist{List of Tables}
\def\xmu@value@templateversion{v1.0}

%% 封面标签
\def\xmu@label@schoolserialnumber{学校编码：}
\def\xmu@label@studentnumber{学~~~~~~~~号：}
\def\xmu@label@advisor{指导教师姓名：}
\def\xmu@label@major{专~~业~~~~名~~称：}
%\def\xmu@label@submitdate{论文提交日期：}
\def\xmu@label@defenddate{答~~辩~~~~日~~期：}
\def\xmu@label@grantdate{学位授予日期：}

%% 封面内容
\def\xmu@value@schoolserialnumber{10384}
\def\xmu@value@studentnumber{200215001}
\ifxmu@master
	\def\xmu@value@thesistype{硕~~~~士~~~~学~~~~位~~~~论~~~~文 \\[\baselineskip]（学~~~~术~~~~学~~~~位）}
\else
	\def\xmu@value@thesistype{博~~~~士~~~~学~~~~位~~~~论~~~~文 \\[\baselineskip]（学~~~~术~~~~学~~~~位）}
\fi
\def\xmu@value@title{资产重组：一个资不抵债国有企业的最佳选择}
\def\xmu@value@entitle{Capital Reorganization: The Best Choice for A State-Owned Enterprise with Financial Crisis}
\def\xmu@value@author{作者姓名}
\def\xmu@value@advisor{XXXX教授}
\def\xmu@value@major{信息与信号处理}
%\def\xmu@value@submitdate{~~~~年~~~~月}
\def\xmu@value@defenddate{~~~~年~~~~月}
\def\xmu@value@grantdate{~~~~年~~~~月}
\def\xmu@value@printdate{~~~~年~~~~月}

%% 设置封面内容的命令
\newcommand\schoolserialnumber[1]{\def\xmu@value@schoolserialnumber{#1}}
\newcommand\studentnumber[1]{\def\xmu@value@studentnumber{#1}}
\renewcommand\title[2][\xmu@value@title]{
	\def\xmu@value@title{#2}
	\def\xmu@value@titlemark{\MakeUppercase{#1}}}
\newcommand\entitle[2][\xmu@value@entitle]{
	\def\xmu@value@entitle{#2}
	\def\xmu@value@entitlemark{\MakeUppercase{#1}}}
\renewcommand\author[1]{\def\xmu@value@author{#1}}
\newcommand\advisor[1]{\def\xmu@value@advisor{#1}}
\newcommand\major[1]{\def\xmu@value@major{#1}}
%\newcommand\submitdate[1]{\def\xmu@value@submitdate{#1}}
\newcommand\defenddate[1]{\def\xmu@value@defenddate{#1}}
\newcommand\grantdate[1]{\def\xmu@value@grantdate{#1}}
\newcommand\printdate[1]{\def\xmu@value@printdate{#1}}

%% 绘制封面
\newcommand\makecover{  
	\setstretch{1.2} % 行间距收紧一点，接近 Word 模板的默认段落
	\newpage
	\cleardoublepage
	\thispagestyle{empty}
	\pdfbookmark[0]{封面}{cover}

	\ifxmu@pdf
		\includepdf[pages=-]{pdf_files/cover.pdf}
	\else

		% 左上角编号（12pt 小四）
		{\fontsize{12pt}{16pt}\selectfont \songti \noindent 
		\xmu@label@schoolserialnumber \xmu@value@schoolserialnumber} \\[2pt]
		{\fontsize{12pt}{16pt}\selectfont \songti 
		\xmu@label@studentnumber \xmu@value@studentnumber}

		\vskip 20pt

		% 校徽 LOGO （Word 模板中 4.82cm 宽）
		\begin{figure}[htb!]
			\centering
			\includegraphics[width=6cm]{figures/xmu-logo.pdf}
		\end{figure}

		\begin{center}
			% 论文类型（小二 = 18pt）
			{\fontsize{22pt}{22pt}\selectfont \songti \textbf{\xmu@value@thesistype}}

			\vskip 35pt
			% 中文标题（二号 = 22pt，加粗黑体）
			{\fontsize{18pt}{28pt}\selectfont \heiti \textbf{\xmu@value@title}}

			\vskip 15pt
			% 英文标题（三号 ≈ 16pt）
			{\fontsize{16pt}{20pt}\selectfont \textbf{\xmu@value@entitle}}

			\vskip 55pt
			% 作者姓名（小二号 = 22pt，楷体）
			{\fontsize{18pt}{26pt}\selectfont \kaishu \textbf{\xmu@value@author}}

			\vskip 30pt
			% 其他信息（指导教师、专业、日期，小三号 ≈ 15pt）
			{\fontsize{15pt}{20pt}\selectfont \kaishu
				\begin{tabular}{r p{1mm} l}
					\xmu@label@advisor    &  & \xmu@value@advisor \\
					\xmu@label@major      &  & \xmu@value@major \\
					%\xmu@label@submitdate &  & \xmu@value@submitdate \\
					\xmu@label@defenddate &  & \xmu@value@defenddate \\
					\xmu@label@grantdate  &  & \xmu@value@grantdate \\
				\end{tabular}
			}

			\vskip 100pt
			% 打印日期（12pt 小四）
			{\fontsize{12pt}{16pt}\selectfont \songti \textbf{\xmu@value@printdate}}
		\end{center}

		\vskip \stretch{0.5}

	\fi

	\clearpage
}



%% 绘制原创性声明
\newcommand\makeoriginalitystatement{
	\cleardoublepage
	\pdfbookmark[0]{原创性声明}{originality_statement}
	\thispagestyle{empty}

	\setstretch{1.8}
	\ifxmu@pdf
		\includepdf[pages=-]{pdf_files/originality_statement.pdf}
	\else
		\begin{center}
			{\bfseries \heiti \zihao{-2} \xmu@label@originality@title}
		\end{center}
		\vskip 10pt
			{\songti\zihao{4} \par \xmu@label@originality@content}
		\vskip 150pt
		\hspace{7cm}{\zihao{4}\xmu@label@originality@authorsign\par}
		\hspace{7cm}{\zihao{4}\xmu@label@originality@supervisorsign\par}
		\vskip 20pt
		\hspace{8cm} {\zihao{4}\xmu@label@originality@signdate}
	\fi

	\clearpage
}

%% 论文著作权使用声明
\newcommand\makecopyrightstatement{
	\cleardoublepage
	\pdfbookmark[0]{著作权使用声明}{copyright_statement}
	\thispagestyle{empty}

	\setstretch{1.8}
	\ifxmu@pdf
		\includepdf[pages=-]{pdf_files/copyright_statement.pdf}
	\else
		\begin{center}
			{\bfseries \heiti \zihao{-2} \xmu@label@copyright@title}
		\end{center}
		\vskip 12pt
			{\songti\zihao{4} \par \xmu@label@copyright@content}
		\vskip 18pt
		\hspace{8cm}{\zihao{4}\xmu@label@copyright@authorsign\par}
		\vskip 12pt
		\hspace{8cm} {\zihao{4}\xmu@label@copyright@signdate}
	\fi

	\clearpage
}

%% 学位论文答辩委员会名单
\newenvironment{namelist}{
	\cleardoublepage

	\thispagestyle{plain}
	\thispagestyle{empty}

	\songti\zihao{4}
	\setstretch{1.58889} % 设置行间距
}

\newcommand\makenamelist{
	\cleardoublepage
	\pdfbookmark[0]{学位论文答辩委员会名单}{name_list}
	\thispagestyle{empty}

	\ifxmu@pdf
		\includepdf[pages=-]{pdf_files/name_list.pdf}
	\else
		\input{chapters/name_list.tex}
	\fi

	\clearpage
}

%% 设置中文字体
\let\songti\relax
\let\heiti\relax
\let\kaishu\relax
\newCJKfontfamily\songti{SimSun.ttc}[AutoFakeSlant,AutoFakeBold={2}]
\newCJKfontfamily\kaishu{SimKai.ttf}[AutoFakeSlant,AutoFakeBold={2}]
\newCJKfontfamily\heiti{SimHei.ttf}[AutoFakeSlant,AutoFakeBold={2}]
\setCJKmainfont{SimSun.ttc}[AutoFakeSlant,AutoFakeBold={2}]

%% 设置英文字体
\RequirePackage{xltxtra} % \XeTeX Logo
\RequirePackage{mathptmx} % 替换数学字体为近似Times字体
\setmainfont{Times New Roman}
\setsansfont{Arial} % 若要求统一为Times New Roman，请修改为\setsansfont{Times New Roman}
\setmonofont{Times New Roman}

%% 中文破折号
\newcommand{\cndash}{\rule{0.0em}{0pt}\rule[0.35em]{1.4em}{0.05em}\rule{0.2em}{0pt}}

%% the setup of ctex package
\def\contentsname{\xmu@label@contents}
\def\encontentsname{\xmu@label@encontents}
\def\listfigurename{\xmu@label@figurelist}
\def\listtablename{\xmu@label@tablelist}

%% 当前模板的版本
\newcommand{\version}{\xmu@value@templateversion}

%% 页面设置。设置纸张类型、页面边距和页眉、页脚
\RequirePackage[%
	paper = a4paper,%
	top = 25.4mm,%
	bottom = 25.4mm,%
	left = 29.2mm,%
	right = 29.2mm,%
	headsep = 7.4mm,%
	footskip = 4.9mm%
]{geometry}

%% 设置段落间距
\setlength{\parskip}{0em}
\setlength{\abovedisplayskip}{0em}
\setlength{\belowdisplayskip}{0em}
% 首行缩进：2 个汉字符
\setlength{\parindent}{2\ccwd}

%% 让空白页前后页码连续
\newcounter{blankpage}
\def\cleardoublepage{
	\clearpage
	\if@twoside
		\ifodd
			\c@page
		\else
			\stepcounter{blankpage}%
			\thispagestyle{xmu@empty}%新增
			\hbox {}\newpage
		\fi
	\fi
}

%% 设置章节格式（一倍行距为字体大小 × 1.297(1.3) × 1.25）
\ctexset{chapter={
	  name = {第,章},
	  number = {\chinese{chapter}}, % 若规定采用汉字章号，请修改为\chinese{chapter}
	  format = {\sffamily \heiti \centering \zihao{-3}},
	  pagestyle = {plain},%%在每一章的首页：页眉：不显示
	  beforeskip = 15pt,
	  afterskip = 25pt,
	  fixskip = true,
	  aftername = ~~~~,
	 }
}

%% 设置一级章节格式
%% 设置章节格式
% —— 章节与各级标题样式（严格按 2.9.1.x）——
\ctexset{
  chapter={
    name      = {第,章},
    number    = {\chinese{chapter}},               % “第一章”
    format    = {\heiti \centering \zihao{-3}}, % 黑体三号，居中，加粗
    beforeskip= 24pt,                               % 段前空 24 磅
    afterskip = 18pt,                               % 段后空 18 磅
    aftername = ~                                   % “第一章”与标题之间空一格（不换行）
  },
  section={
    format    = {\raggedright \heiti \zihao{-3}}, % 黑体小三号，居左，加粗
    beforeskip= 24pt,                               % 段前 24 磅
    afterskip = 6pt                                 % 段后 6 磅
  },
  subsection={
    format    = {\raggedright \heiti \zihao{4}},  % 黑体四号，居左，加粗
    beforeskip= 12pt,                               % 段前 12 磅
    afterskip = 6pt                                 % 段后 6 磅
  },
  subsubsection={
    format    = {\raggedright \heiti \zihao{4}},  % 黑体四号，居左，加粗
    beforeskip= 12pt,                               % 段前 12 磅
    afterskip = 6pt                                 % 段后 6 磅
  }
}


%% 选择编译
\RequirePackage{ifthen}

%% check pdfTeX mode
\RequirePackage{ifpdf}

%% 设置前置
\renewcommand{\frontmatter}{ % 修改 frontmatter 的页码为大写罗马格式，并调整页面风格
	\if@openright\cleardoublepage\else\clearpage\fi
	\@mainmatterfalse
	
	\global\c@page \@ne
	\renewcommand\thepage{\@Roman\c@page}% 只定义格式，不做减法
	\pagestyle{xmu@headings}
}

%% 设置正文
\RequirePackage[nodisplayskipstretch]{setspace}
\renewcommand{\mainmatter}{ % 修改 mainmatter 的页码为阿拉伯格式，并调整页面风格
	\if@openright\cleardoublepage\else\clearpage\fi
	\@mainmattertrue
	\pagestyle{xmu@headings}

	% === 2.9.2 正文段落版式（小四、宋体/Times、两端对齐、首行缩进） ===
	\zihao{-4}        % 小四号
	\songti           % 中文用宋体
	\justifying       % 两端对齐（ragged2e 提供）
	
	\setstretch{1.71} %设置正文段落行距
	
	\global\c@page \@ne
	\renewcommand\thepage{\@arabic\c@page}% 只定义格式，不做减法
}

%% 设置后置
\renewcommand{\backmatter}{%
	\@mainmatterfalse
}

%% 复杂表格
\RequirePackage{threeparttable}
\RequirePackage{dcolumn}
\RequirePackage{multirow}
\RequirePackage{booktabs}
\newcolumntype{d}[1]{D{.}{.}{#1}}% or D{.}{,}{#1} or D{.}{\cdot}{#1}

%% 算法
\RequirePackage{algorithm}
\RequirePackage{algorithmic}
\floatname{algorithm}{算法}
\renewcommand{\algorithmicrequire}{\textbf{输入:}}
\renewcommand{\algorithmicensure}{\textbf{输出:}}

%% 定理
\theoremstyle{plain}
\newtheorem{algo}{算法~}[chapter]
\newtheorem{thm}{定理~}[chapter]
\newtheorem{lem}[thm]{引理~}
\newtheorem{prop}[thm]{命题~}
\newtheorem{cor}[thm]{推论~}
\theoremstyle{definition}
\newtheorem{defn}{定义~}[chapter]
\newtheorem{conj}{猜想~}[chapter]
\newtheorem{exmp}{例~}[chapter]
\newtheorem{rem}{注~}
\newtheorem{case}{情形~}
\renewcommand{\proofname}{\bf 证明}

%% graphics packages
\RequirePackage{graphicx}

%% 并列子图
\RequirePackage{subcaption}
\RequirePackage{wrapfig}


%% 图表相关选项
\RequirePackage{float}
\RequirePackage{amsmath}
\RequirePackage{caption}
\RequirePackage{ragged2e} % justified
% 图序与图名之间仅一个空格
\DeclareCaptionLabelSeparator{zhspace}{\space}
% 把图名（含图序）从五号改为小五号；中文宋体、英文与数字 Times；加粗
\DeclareCaptionFont{captionfont}{\bfseries \songti \rmfamily \zihao{-5}}
% 子图同样设为小五号（若你使用 subcaption）
\DeclareCaptionFont{subcaptionfont}{\songti \rmfamily \zihao{-5}}

% 子图
\captionsetup[sub]{font={subcaptionfont,stretch=1}}

% 全局（图/表）标题：小五号加粗；单行居中，多行两端对齐；“图 2.1 标题”
\captionsetup{
  font=captionfont,
  labelsep=zhspace,
  justification=justified,
  singlelinecheck=true
}

% 表格标题在上
\captionsetup[table]{position=top,aboveskip=6pt,belowskip=6pt}
\numberwithin{table}{chapter}

% 图标题在下；段前 0pt，段后 12pt（= 一行）
\captionsetup[figure]{position=bottom,aboveskip=0pt,belowskip=12pt}

% 浮动体与正文的间距（文中 [h] 图、表）
\setlength{\intextsep}{6pt}   % 默认常比你期望的大，6pt~10pt 自行选
% 如果希望更紧凑，也可顺便再小一点页顶/页底间距（可保留你原来的值）
\setlength{\textfloatsep}{10pt}
\setlength{\floatsep}{6pt}

% 统一命令：图名 + 资料来源（小五号、不加粗；段后空一行）
\newcommand*{\captionwithsource}[2]{%
  \caption{#1}% 图名按上方 captionsetup 生效（小五号、加粗）
  \vspace{6pt}% 图名与来源之间的微距
  \noindent{\songti \rmfamily \zihao{-5} #2}% 资料来源：小五号、不加粗
  \vspace{\baselineskip}% 段后空一行
}

% 若未指定图片扩展名则按以下顺序搜索
\DeclareGraphicsExtensions{ .pdf,.eps,.png,.jpg,.jpeg }

% 公式、图、表编号格式
\renewcommand\theequation{\arabic{chapter}-\arabic{equation}}
\renewcommand\thefigure{\arabic{chapter}.\arabic{figure}}
\renewcommand\thetable{\arabic{chapter}.\arabic{table}}



%% 颜色宏包
\RequirePackage{xcolor}

%% 设置源代码显示格式
\RequirePackage{listings}
\lstset{tabsize=4, %
	frame = shadowbox, %把代码用带有阴影的框圈起来
	commentstyle = \color{red!50!green!50!blue!50},%浅灰色的注释
	rulesepcolor = \color{red!20!green!20!blue!20},%代码块边框为淡青色
	keywordstyle = \color{blue!90}\bfseries, %代码关键字的颜色为蓝色，粗体
	showstringspaces = false,%不显示代码字符串中间的空格标记
	stringstyle = \ttfamily, % 代码字符串的特殊格式
	keepspaces = true, %
	breakindent = 22pt, %
	numbers = left,%左侧显示行号
	stepnumber = 1,%
	numberstyle = \tiny, %行号字体用小号
	basicstyle = \footnotesize, %
	showspaces = false, %
	flexiblecolumns = true, %
	breaklines = true, %对过长的代码自动换行
	breakautoindent = true,%
	breakindent = 4em, %
	aboveskip = 1em, %代码块边框
	%% added by http://bbs.ctex.org/viewthread.php?tid=53451
	fontadjust, %
	captionpos = t, %
	framextopmargin = 2pt, %
	framexbottommargin = 2pt, %
	abovecaptionskip = -3pt, %
	belowcaptionskip = 3pt, %
	xleftmargin = 4em, %
	xrightmargin = 4em, % 设定listing左右的空白
	texcl=true, %
	% 设定中文冲突，断行，列模式，数学环境输入，listing数字的样式
	extendedchars=false, %
	columns=flexible, %
	mathescape=true %
	numbersep=-1em %
}
\renewcommand{\lstlistingname}{代码} %% 重命名Listings标题头

%% hyperref package
\RequirePackage{hyperref}
\hypersetup{
	bookmarksnumbered,%
	linktoc = all,
	colorlinks = true,
	citecolor = black,
	filecolor = black,
	linkcolor = black,
	linkbordercolor = black,
	urlcolor = black,
	plainpages = false,%
	pdfstartview = FitH
}

%%奇数页右侧=章标题/内容名，偶数页左侧=论文题目
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancypagestyle{xmu@empty}{
	\fancyhf{}
	  \renewcommand{\headrulewidth}{0pt}% ← 关闭页眉横线
	\renewcommand{\footrulewidth}{0pt}% ← 关闭页脚横线
}
\fancypagestyle{xmu@headings}{
    \fancyhf{}
    \fancyfoot[C]{\songti\zihao{5} \thepage}
    \fancyhead[RO]{\zihao{5} \songti \nouppercase\leftmark} % 奇数页右侧=章标题/内容名
    \fancyhead[LE]{\zihao{5} \songti {\xmu@value@title}}     % 偶数页左侧=论文题目
}
\renewcommand{\headrulewidth}{0.75pt}
\renewcommand{\footrulewidth}{0pt}



%% 脚注样式
\interfootnotelinepenalty=100000
\RequirePackage{pifont}
\RequirePackage[hang,flushmargin,perpage,symbol*]{footmisc} % 先加载 footmisc
\RequirePackage{scrextend} % 再加载 scrextend（提供 \deffootnote）

% 自定义符号序列（和 symbol* 兼容）
\DefineFNsymbols{circled}{{\ding{192}}{\ding{193}}{\ding{194}}
  {\ding{195}}{\ding{196}}{\ding{197}}{\ding{198}}{\ding{199}}{\ding{200}}{\ding{201}}}
\setfnsymbol{circled}

% 设置脚注缩进：角标与正文一致，并 1.6em 左边距
\deffootnote{1.6em}{0em}{\thefootnotemark\enskip}

%% 中文摘要
\newenvironment{abstract}{
	\setstretch{1.5} % 设置行间距
	\cleardoublepage
	\chapter*{\xmu@label@abstract}
	\ifxmu@compact
		\addcontentsline{toc}{chapter}{\xmu@label@compactabstract} % 将摘要加入到目录中
		\markboth{\xmu@label@compactabstract}{\xmu@label@compactabstract} % 页眉
	\else
		\addcontentsline{toc}{chapter}{\xmu@label@abstract} % 将摘要加入到目录中
		\markboth{\xmu@label@abstract}{\xmu@label@abstract} % 页眉
	\fi

	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily  \xmu@label@abstractincontent}{\sffamily \thepage}{chapter.\thechapter}}
	\addcontentsline{etoc}{chapter}{\normalfont\rmfamily \xmu@label@abstractincontent}
	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily  \xmu@label@abstractincontent}{\thepage}{chapter.\thechapter}}
	\songti\zihao{-4}
}

%% 中文关键词
\newcommand\keywords[1]{\vspace{2ex}\noindent{\bfseries\songti\zihao{-4}\xmu@label@keywords}\setstretch{1.5}{\songti\zihao{5} #1}}

%% 英文摘要
\newenvironment{enabstract}{
	\setstretch{1.38889}
	\cleardoublepage
	\chapter{\xmu@label@enabstract}
	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily \xmu@label@enabstractincontent}{\sffamily \thepage}{chapter.\thechapter}}
	\addcontentsline{etoc}{chapter}{\normalfont\rmfamily \xmu@label@enabstractincontent}
	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily \xmu@label@enabstractincontent}{\thepage}{chapter.\thechapter}}
	\zihao{-4}
}

%% 英文关键词
\newcommand\enkeywords[1]{\vspace{2ex}\noindent{\bfseries\zihao{-4}\xmu@label@enkeywords}\setstretch{1.38889}#1}

%% 设置目录各级标题样式
\RequirePackage{titletoc}
% 章条目：黑体四号；顶格；段前 12pt、段后 0pt
\titlecontents{chapter}[0pt]
  {\contentsmargin{0mm} \heiti \zihao{4} \addvspace{12pt}}% 段前12pt
  {\thecontentslabel\hspace{\ccwd}}%
  {}%
  {\hspace{.5em}\titlerule*{\zihao{5}\normalfont.}\ {\normalfont \zihao{5}\thecontentspage}}%

% 一级节：黑体小四；缩进 2 个汉字；无额外上下间距
\titlecontents{section}[2\ccwd]
  {\contentsmargin{0mm} \heiti \zihao{-4}}%
  {\thecontentslabel\hspace{\ccwd}}%
  {}%
  {\hspace{.5em}\titlerule*{\zihao{5}\normalfont.}\ {\normalfont \zihao{5}\thecontentspage}}%

% 二级节：宋体小四；缩进 4 个汉字；无额外上下间距
\titlecontents{subsection}[4\ccwd]
  {\contentsmargin{0mm} \songti \zihao{-4}}%
  {\thecontentslabel\hspace{\ccwd}}%
  {}%
  {\hspace{.5em}\titlerule*{\zihao{5}\normalfont.}\ {\normalfont \zihao{5}\thecontentspage}}%

%% 设置图索引样式
\titlecontents{figure}[0pt]{\songti\zihao{-4}}
{\parbox[t]{1.55cm}{\figurename~\thecontentslabel}}{\hspace*{-1.5cm}}
{\hspace{.5em}\titlerule*{\zihao{-4} \normalfont.} {\normalfont \zihao{-4} \thecontentspage}}

%% 设置表索引样式
\titlecontents{table}[0pt]{\songti\zihao{-4}}
{\parbox[t]{1.55cm}{\tablename~\thecontentslabel}}{\hspace*{-1.5cm}}
{\hspace{.5em}\titlerule*{\zihao{-4} \normalfont.} {\normalfont \zihao{-4} \thecontentspage}}


%% 中英文目录
\addtocontents{toc}{\protect\hypersetup{hidelinks}}
\addtocontents{etoc}{\protect\hypersetup{hidelinks}}

%% 中文目录
\renewcommand\tableofcontents{
	\setstretch{1} % 设置行间距

	\chapter*{\contentsname}

	\ifxmu@compact
		\markboth{\xmu@label@compactcontents}{\xmu@label@compactcontents} % 页眉
		\addcontentsline{toc}{chapter}{\xmu@label@compactcontents} %将中文摘要加入到目录中
	\else
		\markboth{\xmu@label@contents}{\xmu@label@contents} % 页眉
		\addcontentsline{toc}{chapter}{\xmu@label@contents} %将中文摘要加入到目录中
	\fi

	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily \encontentsname}{\sffamily \thepage}{chapter.\thechapter}} %将Contents加入到英文目录中

	\addcontentsline{etoc}{chapter}{\normalfont\rmfamily \xmu@label@encontentszh} %将中文目录加入到英文目录中
	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily \encontentsname}{\thepage}{chapter.\thechapter}} %将Contents加入到英文目录中

	\makeatletter
	\renewcommand{\@pnumwidth}{0em}
	\makeatother
	\@starttoc{toc}%
	\clearpage
}
\setcounter{secnumdepth}{4}  % 目录显示的章节编号深度 (part 对应 -1)
\setcounter{tocdepth}{2}     % 目录深度 (part 对应 -1)

%% 添加英文目录条目的命令
\newcommand\enchapter[1]{\addtocontents{etoc}
	{\protect\contentsline{chapter}
		{\protect\numberline{ Chapter \thechapter}#1}
		% 		{\sffamily \thepage}{chapter.\thechapter}}
		{\thepage}{chapter.\thechapter}}
}
\newcommand\ensection[1]{\addtocontents{etoc}
	{\protect\contentsline{section}
		{\protect\numberline{ \thesection}#1}
		% 		{\sffamily \thepage}{section.\thesection}}
		{\thepage}{section.\thesection}}
}
\newcommand\ensubsection[1]{\addcontentsline{etoc}{subsection}{\protect\numberline{\thesubsection}#1}}
\newcommand\ensubsubsection[1]{\addcontentsline{etoc}{subsubsection}{\protect\numberline{\thesubsubsection}#1}}


%% 英文目录 
\newcommand\entableofcontents{%
  \begingroup
  \setstretch{1}%

  % 书签与“互加目录”
  \pdfbookmark[0]{\encontentsname}{english_contents}%
  \addcontentsline{toc}{chapter}{\xmu@label@encontents}%
  \addcontentsline{etoc}{chapter}{\xmu@label@encontentsen}%

  % 标题“Contents”：Times New Roman 三号，居中；段前24pt、段后18pt
  \vspace*{24pt}%
  {\centering \normalfont\rmfamily \zihao{3} Contents\par}%
  \vspace{18pt}%
  
  \makeatletter
  \renewcommand{\@pnumwidth}{1.8em}%


  \makeatother

  % 输出英文目录
  \@starttoc{etoc}%
  \clearpage
  \endgroup
}

\RequirePackage{glossaries}
\RequirePackage{booktabs}
\glsdisablehyper % 禁用缩略词跳转

\newacronymstyle{acronym-cn}{%
	\ifglshaslong{\glslabel}{\glsgenacfmt}{\glsgenentryfmt}%
}{
	\renewcommand*{\GenericAcronymFields}{%
		first={\the\glslongtok\space\protect\paren{\the\glsshorttok}},%
		description={\the\glslongtok}}
	\renewcommand*{\genacrfullformat}[2]{%
		\glsentrydesc{##1}~（\glsentrylong{##1}，%
		\glsentryshort{##1}）%
	}
	\renewcommand*{\acronymentry}[1]{%
		\acronymfont{\glsentryshort{##1}}%
	}
}
\setacronymstyle{acronym-cn}

\setlength\LTleft{0pt}
\setlength\LTright{0pt}
\newglossarystyle{chinese}{
	\setlength{\glsdescwidth}{.35\textwidth}
	\setlength{\glspagelistwidth}{.35\textwidth}
	\renewenvironment{theglossary}%
	{\vspace{-5mm}\begin{longtable}{@{\extracolsep{\fill}}lp{\glsdescwidth}p{\glspagelistwidth}}\toprule[1.0pt]}%
		{\bottomrule[1.0pt]\end{longtable}}%
	\renewcommand*{\glossaryheader}{%
		\heiti 缩略词 &\heiti 英文全称 &
		\heiti 中文全称 \tabularnewline \midrule[0.2pt] \endhead}%
	\renewcommand*{\glsgroupheading}[1]{}%
	\renewcommand{\glossentry}[2]{
		\glsentryitem{##1}\glstarget{##1}{\glossentryname{##1}} &
		\glsentrylong{##1} & \glsentrydesc{##1}\tabularnewline
	}
	\renewcommand*{\subglossentry}[3]{
		\glossentry{##2}{##3}}
}

%% 缩略词表
\newcommand\makeacronymlist{
	\setstretch{1.5}
	\markboth{\xmu@label@acronymlist}{\xmu@label@acronymlist} % 页眉
	\addcontentsline{etoc}{chapter}{\sffamily \xmu@label@enacronymlist}

	\pdfbookmark{主要缩略词表}{glossary}
	\printglossary[style=chinese, title={\protect\centering 主要缩略词表}, nonumberlist, nogroupskip]

	\clearpage
}

%% 符号表
\newcommand\makesymbollist{
	\setstretch{1.5}
	\markboth{\xmu@label@symbollist}{\xmu@label@symbollist} % 页眉
	\addcontentsline{etoc}{chapter}{\sffamily \xmu@label@ensymbollist}
	\input{chapters/symbol_list.tex}
	\clearpage
}

%% 图索引
\newcommand\makefigurelist{
	% 	\pdfbookmark[0]{\xmu@label@figurelist}{figure_list}
	{\renewcommand{\addvspace}[1]{}
			\listoffigures}
	\addcontentsline{toc}{chapter}{\xmu@label@figurelist}
	\addcontentsline{etoc}{chapter}{\sffamily \xmu@label@enfigurelist}

}

%% 表索引
\newcommand\maketablelist{
	% 	\pdfbookmark[0]{\xmu@label@tablelist}{table_list}
	{\renewcommand{\addvspace}[1]{}
			\listoftables}
	\addcontentsline{toc}{chapter}{\xmu@label@tablelist}
	\addcontentsline{etoc}{chapter}{\sffamily \xmu@label@entablelist}

}


%% 参考文献风格
\RequirePackage[sort&compress]{gbt7714}
\bibliographystyle{reference/gbt7714-numerical}
\citestyle{numbers}

%% 引用文献序号的排序与压缩
\newcommand{\supercite}[1]{{\citestyle{super}\cite{#1}}} % 上标引用

%% 参考文献环境
\renewenvironment{thebibliography}[1]{
	\zihao{5}
	\setlength{\baselineskip}{16pt}
	\chapter*{\bibname}
	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily\xmu@label@enreference}{\sffamily \thepage}{chapter.\thechapter}}
	\addcontentsline{etoc}{chapter}{\normalfont\rmfamily\xmu@label@enreference}
	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily\xmu@label@enreference}{\thepage}{chapter*.\thepage}}
	\markboth{\bibname}{\bibname}%
	\addcontentsline{toc}{chapter}{\xmu@label@reference}
	\vspace{3pt}
	\list{\@biblabel{\@arabic\c@enumiv}}%
	{\settowidth\labelwidth{\@biblabel{#1}}%
		\leftmargin\labelwidth
		\advance\leftmargin\labelsep
		\setlength{\parsep}{0mm}
		\setlength{\labelsep}{0.5em}
		\setlength{\itemsep}{3pt}
		\setlength{\listparindent}{0in}
		\setlength{\itemindent}{0in}
		\setlength{\rightmargin}{0in}
		\@openbib@code
		\usecounter{enumiv}%
		\let\p@enumiv\@empty
		\renewcommand\theenumiv{\@arabic\c@enumiv}}%
	\sloppy
	\clubpenalty4000
	\@clubpenalty \clubpenalty
	\widowpenalty4000%
	\sfcode`\.\@m}
{\def\@noitemerr
	{\@latex@warning{Empty `thebibliography' environment}}%
	\endlist}

%% 在学期间完成的相关学术成果
\newenvironment{publications}[1]{
	\zihao{-4}
	\setlength{\baselineskip}{21pt}
	\chapter*{\xmu@label@publications}
	\pdfbookmark[0]{在学期间完成的相关学术成果}{publications}
	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily\xmu@label@enpublications}{\sffamily {\thepage}}{chapter.\thechapter}}
	\addcontentsline{toc}{chapter}{\xmu@label@publications}
	\addcontentsline{etoc}{chapter}{\normalfont\rmfamily\xmu@label@enpublications}
	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily\xmu@label@enpublications}{\thepage}{chapter*.\thepage}}
	\markboth{\MakeUppercase\xmu@label@publications}
	{\MakeUppercase\xmu@label@publications}%
	\list{\@biblabel{\@arabic\c@enumiv}}%
	{\settowidth\labelwidth{\@biblabel{#1}}%
		\leftmargin\labelwidth
		\advance\leftmargin\labelsep
		\setlength{\parsep}{0mm}
		\setlength{\labelsep}{0.5em}
		\setlength{\itemsep}{3pt}
		\setlength{\listparindent}{0in}
		\setlength{\itemindent}{0in}
		\setlength{\rightmargin}{0in}
		\@openbib@code
		\usecounter{enumiv}%
		\let\p@enumiv\@empty
		\renewcommand\theenumiv{\@arabic\c@enumiv}}%
	\sloppy
	\clubpenalty4000
	\@clubpenalty \clubpenalty
	\widowpenalty4000%
	\sfcode`\.\@m}
{\def\@noitemerr
	{\@latex@warning{Empty `publications' environment}}%
	\endlist}
\newcommand\publicationpreamble[1]{
	\item[]\vspace{0.75cm}\hspace{-\labelwidth}\hspace{-\labelsep}{\heiti  \bfseries #1}
}

%% 致谢
\newenvironment{acknowledgements}{
	\cleardoublepage
	\chapter*{\xmu@label@acknowledgements}
	\label{acknowledgements}
	\ifxmu@compact
		\markboth{\xmu@label@compactacknowledgements}{\xmu@label@compactacknowledgements} % 页眉
		\addcontentsline{toc}{chapter}{\xmu@label@compactacknowledgements}
	\else
		\markboth{\xmu@label@acknowledgements}{\xmu@label@acknowledgements} % 页眉
		\addcontentsline{toc}{chapter}{\xmu@label@acknowledgements}
	\fi

	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily\xmu@label@enacknowledgements}{\sffamily \thepage}{chapter.\thechapter}}
	\addcontentsline{etoc}{chapter}{\normalfont\rmfamily\xmu@label@enacknowledgements}
	% 	\addtocontents{etoc}{\protect\contentsline{chapter}{\sffamily\xmu@label@enacknowledgements}{\thepage}{chapter*.\thepage}}
	\songti
}

%% 单位宏包
\RequirePackage[version=4]{mhchem}
\RequirePackage[per-mode=symbol]{siunitx}

%% 附录编号样式
\newcommand\setappendixnumberformat{
	\renewcommand\theequation{\Alph{chapter}-\arabic{equation}}  % 附录中编号形式是"A-1"的样子
	\renewcommand\thefigure{\Alph{chapter}-\arabic{figure}}
	\renewcommand\thetable{\Alph{chapter}-\arabic{table}}
}

\endinput
