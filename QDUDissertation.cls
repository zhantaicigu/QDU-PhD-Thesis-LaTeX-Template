\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{QDUDissertation}[2026/10/22 QDU doctoral thesis aligned to supplied Word models]
\DeclareOption{forprint}{}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax
\LoadClass[UTF8,zihao=-4,oneside,openany,fontset=windows]{ctexbook}
% Stop immediately on legacy CTeX: otherwise its missing ctexset prints keys.
\@ifundefined{ctexset}{%
  \ClassError{QDUDissertation}{Legacy CTeX detected: use TeX Live 2020 build.bat}{Open main.tex and run build.bat or WinEdt-Build.edt.}%
  \@@end
}{}
\RequirePackage{iftex}
\ifXeTeX\else\ClassError{QDUDissertation}{Please compile with XeLaTeX}{Use build.bat or XeLaTeX in WinEdt.}\fi
\RequirePackage{geometry}
\geometry{a4paper,left=31mm,right=26mm,top=26mm,bottom=26mm,headheight=14bp,headsep=10.1bp,footskip=17bp}
\RequirePackage{fontspec}
\setmainfont{Times New Roman}
\setsansfont{Arial}
\setCJKmainfont[AutoFakeBold=2.5,ItalicFont=KaiTi]{SimSun}
\setCJKsansfont{SimHei}
\setCJKfamilyfont{zhsong}[AutoFakeBold=2.5,ItalicFont=KaiTi]{SimSun}
\linespread{1}
\setCJKfamilyfont{coverhei}{Microsoft YaHei}
\RequirePackage{amsmath,amssymb,amsthm,graphicx,booktabs,array,longtable,multirow}
\RequirePackage{xcolor}
\definecolor{qducovergray}{RGB}{245,245,245}
\RequirePackage{unicode-math}
\setmathfont{texgyretermes-math.otf}
\RequirePackage{float,caption,enumitem,fancyhdr,tikz,etoolbox,tocloft}
\RequirePackage[super,square,sort&compress]{natbib}
\RequirePackage[unicode,hidelinks,bookmarksnumbered]{hyperref}
\urlstyle{same}
\newcommand{\qdubody}{\songti\fontsize{12bp}{19.45bp}\selectfont}
\AtBeginDocument{\qdubody\setlength{\parindent}{24bp}\setlength{\parskip}{0pt}}
\raggedbottom
\setlist{nosep,leftmargin=2em}
\ctexset{
 chapter={name={,},number=\arabic{chapter},format=\raggedright\normalfont\heiti\fontsize{15bp}{19.45bp}\selectfont,
  beforeskip=2.815bp,afterskip=16.10bp,fixskip=true,aftername=\quad,pagestyle=plain},
 section={format=\raggedright\normalfont\heiti\fontsize{14bp}{19.45bp}\selectfont,beforeskip=6.05bp,afterskip=8.05bp,aftername=\quad},
 subsection={format=\raggedright\normalfont\heiti\fontsize{12bp}{19.45bp}\selectfont,beforeskip=6.05bp,afterskip=8.05bp,aftername=\quad},
 subsubsection={format=\raggedright\normalfont\songti\fontsize{12bp}{19.45bp}\selectfont,beforeskip=6.05bp,afterskip=8.05bp,aftername=\quad,indent=0pt}}
\setcounter{secnumdepth}{3}\setcounter{tocdepth}{2}
\renewcommand{\thesection}{\thechapter.\arabic{section}}
\renewcommand{\thesubsection}{\thesection.\arabic{subsection}}
\renewcommand{\thesubsubsection}{\thesubsection.\arabic{subsubsection}}
\renewcommand{\thefigure}{\thechapter.\arabic{figure}}
\renewcommand{\thetable}{\thechapter.\arabic{table}}
\renewcommand{\theequation}{\thechapter-\arabic{equation}}
\renewcommand{\tagform@}[1]{\maketag@@@{（\ignorespaces#1\unskip）}}
\DeclareCaptionFont{qdu}{\songti\fontsize{10.5bp}{17bp}\selectfont}
\captionsetup{font={qdu,bf},labelsep=quad,justification=centering,skip=6bp}
\captionsetup[table]{position=top,skip=0bp}
\captionsetup[figure]{position=bottom,skip=3bp}
\AtBeginEnvironment{table}{\setlength{\aboverulesep}{0bp}\setlength{\belowrulesep}{0bp}\setlength{\qdufloatafter}{6.2bp}}
\AtBeginEnvironment{tabular*}{\songti\fontsize{10.5bp}{17bp}\selectfont}
\AtBeginEnvironment{tabular}{\songti\fontsize{10.5bp}{17bp}\selectfont}
\AtBeginEnvironment{longtable}{\songti\fontsize{10.5bp}{17bp}\selectfont}
\setlength{\textfloatsep}{19.45bp}\newlength{\qdufloatbefore}\setlength{\qdufloatbefore}{22.25bp}
\newlength{\qdufloatafter}\setlength{\qdufloatafter}{9.45bp}
\renewcommand{\float@endH}{\@endfloatbox\vskip\qdufloatbefore
 \if@flstyle\setbox\@currbox\float@makebox\columnwidth\fi
 \box\@currbox\vskip\qdufloatafter\relax}
\AtBeginEnvironment{table}{\setlength{\qdufloatbefore}{21.95bp}\setlength{\qdufloatafter}{9.45bp}}
\setlength{\intextsep}{19.45bp}\setlength{\floatsep}{19.45bp}
\AtBeginDocument{\setlength{\abovedisplayskip}{8.45bp}\setlength{\belowdisplayskip}{36.45bp}\setlength{\abovedisplayshortskip}{8.45bp}\setlength{\belowdisplayshortskip}{36.45bp}}
% Independent footnote and bibliographic controls; body leading stays 19.45bp.
\newcommand{\qdufootnotestyle}{\songti\fontsize{4.5bp}{6bp}\selectfont}
\renewcommand{\thefootnote}{{\normalfont\fontspec{SimSun}\symbol{\numexpr"2460+\value{footnote}-1\relax}}}
\renewcommand{\@makefnmark}{\hbox{\textsuperscript{\normalfont\fontspec{SimSun}\fontsize{6bp}{6bp}\selectfont\symbol{\numexpr"2460+\value{footnote}-1\relax}}}}
\renewcommand{\@makefntext}[1]{\qdufootnotestyle\noindent\makebox[6bp][l]{\thefootnote}#1}
\setlength{\skip\footins}{8bp}
\renewcommand{\footnoterule}{\kern-3bp\hrule width .25\textwidth height .4bp\kern2.6bp}
\newcommand{\qdunote}[1]{\par\smallskip{\raggedright\songti\fontsize{10.5bp}{13.65bp}\selectfont\noindent 注：#1\par}}
\fancypagestyle{qdufront}{\fancyhf{}\fancyfoot[C]{\normalfont\fontsize{10.5bp}{12bp}\selectfont\thepage}\renewcommand{\headrulewidth}{0pt}}
\fancypagestyle{qdumain}{\fancyhf{}\fancyhead[C]{\normalfont\songti\fontsize{10.5bp}{12bp}\selectfont 青岛大学博士学位论文}\fancyfoot[C]{\normalfont\fontsize{10.5bp}{12bp}\selectfont\raisebox{2.4bp}{\thepage}}\renewcommand{\headrulewidth}{0.4bp}}
\newcommand{\qdufrontmatter}{\clearpage\setlength{\footskip}{17bp}\pagenumbering{Roman}\pagestyle{qdufront}\let\ps@plain\ps@qdufront\qdubody}
\newcommand{\qdumainmatter}{\clearpage\addtolength{\textheight}{-3bp}\global\@colht\textheight\global\@colroom\textheight\vsize\textheight\setlength{\footskip}{15.8bp}\pagenumbering{arabic}\pagestyle{qdumain}\let\ps@plain\ps@qdumain\qdubody}
\newcommand{\qduheading}[1]{\begingroup\ctexset{chapter/format=\centering\normalfont\heiti\fontsize{15bp}{19.45bp}\selectfont}\chapter*{#1}\endgroup\phantomsection\addcontentsline{toc}{chapter}{#1}}
\renewcommand{\contentsname}{目录}
\renewcommand{\cfttoctitlefont}{\hfill\heiti\fontsize{15bp}{19.45bp}\selectfont}
\renewcommand{\cftaftertoctitle}{\hfill}
\setlength{\cftbeforetoctitleskip}{9.725bp}\setlength{\cftaftertoctitleskip}{9.725bp}
\renewcommand{\cftchapfont}{\songti\fontsize{12bp}{19.45bp}\selectfont}
\renewcommand{\cftchappagefont}{\normalfont\fontsize{12bp}{19.45bp}\selectfont}
\renewcommand{\cftsecfont}{\cftchapfont}\renewcommand{\cftsubsecfont}{\cftchapfont}
\renewcommand{\cftsecpagefont}{\cftchappagefont}\renewcommand{\cftsubsecpagefont}{\cftchappagefont}
\setlength{\cftbeforechapskip}{0pt}\setlength{\cftbeforesecskip}{0pt}\setlength{\cftbeforesubsecskip}{0pt}
\cftsetindents{chapter}{0pt}{18bp}\cftsetindents{section}{10.5bp}{27bp}\cftsetindents{subsection}{21bp}{36bp}
\renewcommand{\cftdotsep}{0}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\newcommand{\qdutableofcontents}{\begingroup\ctexset{chapter/beforeskip=9.63bp}\qduheading{目录}\vspace{0bp}\let\qduoriginalcontentsline\contentsline\def\contentsline##1##2##3##4{\qduoriginalcontentsline{##1}{##2}{##3}{##4}\ifstrequal{##2}{摘要}{\vspace{-2.2bp}}{}\ifstrequal{##2}{Abstract}{\vspace{0bp}}{}}\@starttoc{toc}\clearpage\endgroup}
% All cover data are edited in the metadata block of main.tex.
\newcommand{\qdutitle}{论文题名（中文）}
\newcommand{\qdutitleen}{English Thesis Title}
\newcommand{\qduauthor}{学生姓名}
\newcommand{\qdustudentid}{学号}
\newcommand{\qdusupervisor}{导师姓名及专业技术职务}
\newcommand{\qducosupervisor}{}
\newcommand{\qdumajor}{学科专业}
\newcommand{\qdudirection}{研究方向}
\newcommand{\qduschool}{培养单位}
\newcommand{\qduclc}{中图分类号}
\newcommand{\qduudc}{UDC分类号}
\newcommand{\qdusecurity}{公开}
\newcommand{\qdudate}{提交日期}
% Dedicated doctoral Word cover: fixed labels and date follow its actual styles.
\newcommand{\qducoverlabel}[1]{{\CJKfamily{coverhei}\fontspec{Microsoft YaHei}\bfseries #1}}
\newcommand{\qducoverentry}[4]{%
 \node[anchor=base west,inner sep=0pt,font=\songti\fontsize{18bp}{22bp}\selectfont]
   at ([xshift=93.41bp,yshift=-#3bp]current page.north west) {#1};
 \node[anchor=base,inner sep=0pt,text width=291.75bp,align=center,font=\songti\fontsize{14bp}{18bp}\selectfont]
   at ([xshift=329.95bp,yshift=-#3bp]current page.north west) {#2};
 \draw[line width=1.25bp] ([xshift=183.7bp,yshift=-#4bp]current page.north west) -- ([xshift=475.45bp,yshift=-#4bp]current page.north west);}
% Fixed Word title sample only; metadata and real thesis titles are untouched.
\newcommand{\qducovertitle}{\ifdefstring{\qdutitle}{论文题名（中文）}{{\renewcommand{\CJKglue}{\hskip .057bp} \qdutitle}}{\qdutitle}}
\newcommand{\qdudeclarationtitle}[1]{{\centering\heiti\fontsize{16bp}{24bp}\selectfont\hspace*{35.4bp}#1\par}}
% Coordinates relative to the unchanged declaration text block; zero-width boxes
% place the signature and each date component independently (no PDF overlays).
\newcommand{\qdusignature}[2]{\par\noindent
 \makebox[0pt][l]{\hspace{#2bp}#1签名：}%
 \makebox[0pt][l]{\hspace{192.426bp}日期：}%
 \makebox[0pt][l]{\hspace{262.596bp}年}%
 \makebox[0pt][l]{\hspace{297.506bp}月}%
 \makebox[0pt][l]{\hspace{332.406bp}日}\strut\par}
\newcommand{\qduoriginalsignature}{\par\noindent
 \makebox[0pt][l]{\hspace{28.026bp}学生签名：}%
 \makebox[0pt][l]{\hspace{203.676bp}日期：}%
 \makebox[0pt][l]{\hspace{273.476bp}年}%
 \makebox[0pt][l]{\hspace{301.626bp}月}%
 \makebox[0pt][l]{\hspace{329.396bp}日}\strut\par}
\newcommand{\makeqducover}{%
 \clearpage\thispagestyle{empty}\hypersetup{pdftitle={\qdutitle},pdfauthor={\qduauthor}}
 \begin{tikzpicture}[remember picture,overlay]
 \fill[qducovergray] (current page.south west) rectangle (current page.north east);
 \node[anchor=base west,inner sep=0pt,font=\songti\fontsize{10.5bp}{18bp}\selectfont]
  at ([xshift=72.02bp,yshift=-85.22bp]current page.north west)
  {\makebox[68.43bp][l]{\qducoverlabel{中图分类号：}}\qduclc};
 \node[anchor=base west,inner sep=0pt,font=\songti\fontsize{10.5bp}{18bp}\selectfont]
  at ([xshift=72.02bp,yshift=-103.22bp]current page.north west)
  {\makebox[68.43bp][l]{\qducoverlabel{UDC分类号：}}\qduudc};
 \node[anchor=base west,inner sep=0pt,font=\songti\fontsize{10.5bp}{18bp}\selectfont]
  at ([xshift=387.3bp,yshift=-85.22bp]current page.north west)
  {\makebox[52.8bp][l]{\qducoverlabel{学校代码：}}11065};
 \node[anchor=base west,inner sep=0pt,font=\songti\fontsize{10.5bp}{18bp}\selectfont]
  at ([xshift=387.3bp,yshift=-103.22bp]current page.north west)
  {\makebox[52.8bp][l]{\qducoverlabel{密\hspace{21bp}级：}}\qdusecurity};
 \node[anchor=north west,inner sep=0pt] at ([xshift=18.85bp,yshift=-134.2bp]current page.north west)
  {\includegraphics[width=524.85bp]{figures/image1.png}};
 \node[anchor=base,inner sep=0pt,font=\CJKfamily{coverhei}\fontsize{36bp}{45bp}\selectfont]
  at ([xshift=5.65bp,yshift=-297.22bp]current page.north) {博\hspace{20.172bp}士\hspace{20.172bp}学\hspace{20.172bp}位\hspace{20.172bp}论\hspace{20.172bp}文};
 \node[anchor=base,inner sep=0pt,font=\songti\bfseries\fontsize{26bp}{34bp}\selectfont]
  at ([xshift=-3.82bp,yshift=-339.94bp]current page.north) {\renewcommand{\CJKglue}{\hskip 0pt} （\hspace{2.76bp}学\hspace{2.76bp}术\hspace{2.76bp}学\hspace{2.76bp}位\hspace{2.76bp}）};
 \node[anchor=base,inner sep=0pt,font=\songti\bfseries\fontsize{14bp}{20bp}\selectfont]
  at ([yshift=-361.8bp]current page.north) {（统招全日制）};
 \node[anchor=north,inner sep=0pt,text width=15.5cm,align=center,font=\songti\bfseries\fontsize{14bp}{18bp}\selectfont]
  at ([yshift=-392.1bp]current page.north) {\hspace*{-12.28bp}\qducovertitle\\\qdutitleen};
 \qducoverentry{学生姓名}{\qduauthor}{492.86}{501.075}
 \qducoverentry{学\hspace{42bp}号}{\qdustudentid}{527.93}{536.075}
 \qducoverentry{导\hspace{42bp}师}{\qdusupervisor}{562.73}{569.875}
 \qducoverentry{合作导师}{\qducosupervisor}{597.79}{604.875}
 \qducoverentry{学科专业}{\qdumajor}{632.83}{639.875}
 \qducoverentry{研究方向}{\qdudirection}{667.87}{674.925}
 \qducoverentry{培养单位}{\qduschool}{702.94}{712.175}
 \node[anchor=base,inner sep=0pt,font=\songti\bfseries\fontsize{18bp}{22bp}\selectfont]
  at ([xshift=308.5bp,yshift=-749.74bp]current page.north west) {\qdudate};
 \end{tikzpicture}\null\clearpage}
\newenvironment{qduabstract}[1]{\clearpage\phantomsection\addcontentsline{toc}{chapter}{摘要}\def\qdukeywords{#1}\vspace*{-12.6bp}
 {\centering\heiti\fontsize{14bp}{20.8bp}\selectfont\qdutitle\par\vspace{8.05bp}摘要\par}\vspace{8.05bp}\qdubody}
 {\par\nobreak\noindent{\bfseries 关键词：}\qdukeywords\par\clearpage}
\newenvironment{qduabstracten}[1]{\clearpage\phantomsection\addcontentsline{toc}{chapter}{Abstract}\def\qdukeywords{#1}\vspace*{-12.7bp}
 {\centering\bfseries\fontsize{14bp}{18.2bp}\selectfont\qdutitleen\par\vspace{8.05bp}Abstract\par}\vspace{7.15bp}\normalfont\rmfamily\fontsize{12bp}{17.28bp}\selectfont\spaceskip=3bp plus1.5bp\relax}
 {\par\nobreak\noindent{\bfseries Keywords: }\qdukeywords\par\clearpage}
\renewcommand{\bibname}{参考文献}
\renewcommand{\bibsection}{\qduheading{参考文献}\vspace{-0.65bp}}
\renewcommand{\bibfont}{\songti\fontsize{10.5bp}{17bp}\selectfont}
\setlength{\bibsep}{0pt}\setlength{\bibhang}{21bp}
\newcommand{\qdubiblabel}[1]{\makebox[\labelwidth][l]{\let\hfil\relax #1}}
\apptocmd{\NAT@bibsetnum}{%
 \ifdim\labelwidth<18bp\setlength{\labelwidth}{18bp}\fi
 \setlength{\labelsep}{3bp}%
 \setlength{\leftmargin}{\dimexpr\labelwidth+\labelsep\relax}%
 \ifNAT@openbib\addtolength{\leftmargin}{\bibindent}\fi
 \setlength{\topsep}{8.05bp}\setlength{\partopsep}{0pt}%
 \let\makelabel\qdubiblabel
}{}{\ClassError{QDUDissertation}{Cannot configure bibliography layout}{Use the bundled TeX Live 2020.}}

\newcommand{\qduappendix}[1]{\clearpage\refstepcounter{qduappendix}\setcounter{figure}{0}\setcounter{table}{0}\setcounter{equation}{0}\renewcommand{\thefigure}{\Alph{qduappendix}.\arabic{figure}}\renewcommand{\thetable}{\Alph{qduappendix}.\arabic{table}}\renewcommand{\theequation}{\Alph{qduappendix}-\arabic{equation}}\qduheading{附录\Alph{qduappendix}}\vspace{0.65bp}{\centering\heiti\fontsize{15bp}{19.45bp}\selectfont #1\par}\vspace{8.05bp}\qdubody}
\newcounter{qduappendix}
\endinput
