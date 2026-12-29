# 青岛大学博士学位论文 LaTeX 模板

[下载完整模板 ZIP](https://github.com/zhantaicigu/QDU-PhD-Thesis-LaTeX-Template/archive/refs/heads/main.zip) · [预览 21 页示例 PDF](main.pdf) · [第一次使用](#第一次使用) · [开始写论文](#开始写论文) · [常见问题](#常见问题)

适合在 **Windows** 上用 **XeLaTeX** 撰写中文博士论文的同学。示例以多智能体系统为主题，包含中英文摘要、八章正文、公式、定理、图表、参考文献和附录。日常写作只需编辑 [main.tex](main.tex)。

| [封面](assets/previews/cover.png) | [目录](assets/previews/contents.png) | [公式、定理与表格](assets/previews/writing.png) |
| :---: | :---: | :---: |
| [![示例封面，含中英文题名及导师栏](assets/previews/cover.png)](assets/previews/cover.png) | [![目录中的章节层级与页码](assets/previews/contents.png)](assets/previews/contents.png) | [![第三章的公式、定理、证明与三线表](assets/previews/writing.png)](assets/previews/writing.png) |

> 本模板由个人整理，供排版参考。当前封面固定为“学术学位”和“统招全日制”。定稿前请核对[青岛大学研究生院发布的撰写要求](https://grad.qdu.edu.cn/info/1106/4601.htm)及所在学院当批通知。

## 第一次使用

先记住三个文件。用编辑器写 `main.tex`，双击 `build.bat` 将文字和排版命令生成 PDF，这个过程叫**编译**。打开 `main.pdf` 就能看排版效果。

### 1. 下载并解压

1. 点击页首的 **下载完整模板 ZIP**，或在 GitHub 页面点击绿色 **Code** 按钮，选择 **Download ZIP**。
2. 右键压缩包，选择“全部解压”。打开解压后的文件夹，直到同时看到 `main.tex`、`build.bat` 和 `figures`。
3. 留一份原始压缩包作备份。建议把写作副本放在容易找到的位置，例如 `D:\Thesis\`。

只想看效果，打开随包附带的 `main.pdf` 即可。要改成自己的论文，请保留整个文件夹，编译时还要用到类文件和封面图片。

### 2. 准备编译环境

已经安装 TeX Live 的同学可以直接试第 3 步。第一次接触 LaTeX，建议按下表准备。

| 需要什么 | 有什么用 | 怎么准备 |
| --- | --- | --- |
| TeX Live | 提供 XeLaTeX 编译器和排版宏包 | 进入 [TeX Live 安装页](https://tug.org/texlive/acquire-netinstall.html)，下载 Windows 安装程序。磁盘空间充足时推荐完整安装。[中文安装手册](https://tug.org/texlive/doc/texlive-zh-cn/texlive-zh-cn.pdf) |
| 文本编辑器 | 修改 `.tex` 文件 | 可以使用 TeXworks、WinEdt 或 VS Code。用 UTF-8 保存文件，保留 `.tex` 后缀 |
| 字体 | 决定封面、正文和公式的字形 | 检查宋体、黑体、楷体、微软雅黑、Times New Roman 和 Arial。数学字体使用 TeX Gyre Termes Math |

示例 PDF 使用 Windows、TeX Live 2020 和 XeLaTeX 生成。脚本也会查找系统中的 XeLaTeX。其他版本请先试编译示例。当前源码依赖 Windows 字体，在 Linux、macOS 或 Overleaf 上可能因缺少字体而中断。

### 3. 生成第一份 PDF

1. 关闭已打开的 `main.pdf`，双击同目录的 **`build.bat`**。
2. 等待脚本连续编译三轮。这样目录、页码和文献引用才能更新。看到 `Build succeeded: main.pdf` 后，按任意键关闭窗口。
3. 打开文件夹中的 `main.pdf`，检查封面和目录。首次编译会自动创建 `build-main` 文件夹，用来存放日志和中间文件。

**试着改一次标题。** 用编辑器打开 `main.tex`，按 `Ctrl + F` 查找“中文题目”，把这一行

```tex
\renewcommand{\qdutitle}{中文题目}
```

改成

```tex
\renewcommand{\qdutitle}{多智能体系统的协同控制研究}
```

按 `Ctrl + S` 保存，关闭 PDF，再双击 `build.bat`。打开新 PDF，看到封面和中文摘要页都出现了新题目，就可以开始写作了。

> 下载包本来就有一份示例 PDF。编译失败时，旧 PDF 仍可能保留。请同时确认窗口中的成功提示和新题目。

## 开始写论文

### 填写封面

在 [main.tex 的基本信息区](main.tex#L12-L29) 找到以下命令，修改每行**最后一对花括号里的内容**。保留命令名、反斜杠和成对的花括号。

| 要改的内容 | 搜索这些命令 |
| --- | --- |
| 中文题目、英文题目 | `\qdutitle`、`\qdutitleen` |
| 姓名、学号 | `\qduauthor`、`\qdustudentid` |
| 导师、合作导师 | `\qdusupervisor`、`\qducosupervisor` |
| 学科专业、研究方向、培养单位 | `\qdumajor`、`\qdudirection`、`\qduschool` |
| 中图分类号、UDC 分类号、密级 | `\qduclc`、`\qduudc`、`\qdusecurity` |
| 提交日期 | `\qdudate` |

没有合作导师时，如学院允许留空，可写成 `\renewcommand{\qducosupervisor}{}`，封面会保留空白栏。长题目可能与姓名栏重叠，请在 PDF 中查看完整封面。

### 找到要写的部分

下面的链接跳到原始示例的相应位置。改写后行号会变，使用右栏的文字搜索更方便。

| 位置 | 在 `main.tex` 中搜索 | 编辑方法 |
| --- | --- | --- |
| [中英文摘要](main.tex#L104-L109) | `\begin{qduabstract}`、`\begin{qduabstracten}` | 修改紧随其后的关键词，再替换对应环境内的摘要正文 |
| [目录与对照表](main.tex#L110-L124) | `\qdutableofcontents` | 目录随章节自动更新。若无需缩略词表和符号表，将文件前部的 `\QDUabbreviationstrue` 改为 `\QDUabbreviationsfalse` |
| [正文](main.tex#L126) | `\chapter{绪论}` | 用 `\chapter` 写章，`\section` 写节，`\subsection` 写小节。编号自动生成 |
| [示意图](main.tex#L132-L152) · [公式](main.tex#L176-L182) · [表格](main.tex#L236-L238) | `\begin{figure}`、`\begin{equation}`、`\begin{table}` | 复制一整组从 `\begin` 到 `\end` 的示例，给每个新对象单独取一个标签名 |
| [参考文献](main.tex#L346-L348) | `\begin{thebibliography}` | 按示例逐条增加文献，正文用 `\cite` 引用 |
| [附录、成果与致谢](main.tex#L349-L356) | `\qduappendix`、`\qduheading` | 替换示例文字，保留文件末尾的 `\end{document}` |

<details>
<summary><strong>例子一　怎样写一节正文并引用公式？</strong></summary>

在正文某章中加入下面的内容。空一行开始新段落，公式编号由模板生成。

```tex
\section{误差分析}
设目标值为 $r$，测量值为 $y$。定义跟踪误差
\begin{equation}
  e = r - y.
  \label{eq:tracking-error}
\end{equation}

由式\eqref{eq:tracking-error}可知，当测量值等于目标值时，误差为零。
```

`\label` 给公式取名，`\eqref` 按这个名字引用它。两个名字必须完全一致。正文中需要直接显示百分号、下划线、与号时，分别写成 `\%`、`\_`、`\&`。

</details>

<details>
<summary><strong>例子二　怎样插入自己的图片？</strong></summary>

把图片保存为 `figures/result.png`。保留原来的 `figures/image1.png`，封面需要用到它。在正文插入下面这段代码。

```tex
如图\ref{fig:result}所示，误差随时间逐渐减小。
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\linewidth]{figures/result.png}
  \caption{跟踪误差随时间的变化}
  \label{fig:result}
\end{figure}
```

文件名和扩展名要与图片一致。修改 `0.8` 可以调整图片宽度。将 `\label` 放在 `\caption` 后面，确保引用的是这张图的编号。

</details>

<details>
<summary><strong>例子三　怎样添加参考文献？</strong></summary>

模板使用 `natbib` 和手写文献表。现有示例可以直接在正文中这样引用。

```tex
多智能体系统的一致性问题已有相关研究\cite{introOlfati2007}。
```

添加新文献时，在 `\end{thebibliography}` **前面**新增一条，把下列占位内容换成真实文献信息。

```tex
\bibitem{myPaper2026} 作者. 文章题名[J]. 期刊名, 年份, 卷(期): 起止页码.
```

正文中使用 `\cite{myPaper2026}`。每条文献使用不同的名称。按当前写法，运行 `build.bat` 即可，无需另跑 BibTeX 或 Biber。

</details>

## 文件夹里有什么

```text
QDU-PhD-Thesis-LaTeX-Template/
├── main.tex                     写论文、填封面信息
├── main.pdf                     查看示例，编译成功后更新
├── build.bat                    Windows 双击编译
├── QDUDissertation.cls          字体、页边距、标题和封面排版
├── figures/
│   └── image1.png               封面使用的学校名称图片
├── assets/previews/             GitHub 首页的三张预览图
├── Open-in-WinEdt.bat           可选的 WinEdt 启动脚本
├── WinEdt-Build.edt             可选的 WinEdt 编译宏
├── QDU-WinEdt-TeXLive2020.flag  原 WinEdt 配置的项目标记
├── README.md                    使用说明
├── LICENSE                      原工程许可文本
└── .gitignore                   Git 忽略规则
```

`build-main/`、`main.synctex.gz` 等在编译时生成。备份论文时请保存完整的写作文件夹，尤其是 `main.tex`、类文件和自己添加的图片。填写姓名、学号后请妥善保管源码和 PDF，分享报错时先遮挡个人信息。

## 常见问题

| 遇到的情况 | 先这样处理 |
| --- | --- |
| 没看到 `build.bat` 或 `main.tex` | 在资源管理器中启用“文件扩展名”，确认已解压并进入包含 `figures` 的目录。检查文件是否误存为 `main.tex.txt` |
| 提示 `XeLaTeX not found` | 确认安装了 TeX Live，重新打开终端，执行 `where.exe xelatex`。如有多个版本，按下方方法指定路径 |
| 提示 `The font "SimSun" cannot be found` | 在 Windows 字体设置中检查宋体。若提示其他字体名，按错误中给出的名称核对。安装或启用字体后重新打开编辑器 |
| 找不到 `.sty` 或 `.cls` | 若缺 `QDUDissertation.cls`，请重新解压完整模板。若缺宏包，用 TeX Live Manager 查找并安装对应宏包 |
| PDF 仍是旧内容 | 先保存源码，关闭 PDF 阅读器，再编译。若窗口提示无法替换文件，查看 `build-main/main.pdf`，脚本还会尝试生成 `main-fixed.pdf` |
| 目录没更新，引用显示 `??` 或 `?` | 等三轮编译全部结束。仍有问号时，核对标签、引用名和文献名的拼写，检查是否重名 |
| 提示 `Build failed` | 打开 `build-main/main.log` 或失败轮次的 `pass-*.txt`，从第一条错误开始排查。优先检查最近修改的花括号、特殊字符及图片路径 |

<details>
<summary><strong>进阶　指定 XeLaTeX 路径或使用 WinEdt</strong></summary>

脚本依次查找 `QDU_TEXBIN` 指定的文件夹、系统 PATH 中的 `xelatex.exe` 和原机的 TeX Live 2020 目录。在模板文件夹的地址栏输入 `powershell` 并回车，可运行以下命令。第二行请换成电脑上实际包含 `xelatex.exe` 的文件夹。

```powershell
where.exe xelatex
$env:QDU_TEXBIN = 'D:\texlive\2020\bin\win32'
.\build.bat --no-pause
```

使用 WinEdt 时，手动打开 `main.tex` 并设为 Main File，保存后双击 `build.bat`，也可以从 **Macros → Execute Macro** 运行 `WinEdt-Build.edt`。`Open-in-WinEdt.bat` 原设路径为 `D:\CTEX\WinEdt\WinEdt.exe`。若安装位置不同，直接从 WinEdt 打开源码即可。项目标记文件本身不会配置工具栏按钮。

</details>

## 提交前检查

- [ ] 封面、摘要和 PDF 属性中的姓名、题名正确，长题目没有遮住姓名栏。
- [ ] 示例学号、导师、日期、章节占位文字和文献已全部替换。
- [ ] 目录页码、图表编号、文献引用和附录链接逐一核对。使用多个附录时，请特别检查公式链接是否跳到正确页面。
- [ ] 按学校和学院当批要求检查纸质版、电子版封面及声明签署页。需要盲审时，请单独检查正文、成果、致谢与 PDF 元数据中的身份信息。

## 来源与许可

项目保留原工程的 [MIT 许可证文本](LICENSE)。学校名称、封面图片和字体等第三方资源的使用范围请分别核实。仓库不包含系统字体文件。
