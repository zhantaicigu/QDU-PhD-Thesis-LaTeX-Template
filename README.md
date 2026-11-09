# 青岛大学博士学位论文 LaTeX 模板

本项目是非官方博士学位论文 LaTeX 模板，支持中文和英文摘要、八章正文、数学环境、图表、参考文献和附录。模板源于现有论文排版，具体格式及学校最新要求请自行核对。本项目不代表青岛大学官方发布。

[查看示例 PDF](main.pdf)

## 文件结构

- `main.tex`：论文主体、个人信息、章节、参考文献和附录。
- `QDUDissertation.cls`：页面布局、字体、封面及排版设置。
- `figures/`：封面所需图片；正文示意图在 `main.tex` 中绘制。
- `build.bat`：Windows 下的 XeLaTeX 编译脚本。
- `build-main/`：示例编译输出、辅助文件和日志。
- `main.pdf`：示例 PDF；`main.synctex.gz`：源码与 PDF 位置同步文件。
- `main.tex.bak`：主文件备份，可能与当前 `main.tex` 不同步。
- `Open-in-WinEdt.bat`、`WinEdt-Build.edt`、`QDU-WinEdt-TeXLive2020.flag`：本机 WinEdt 辅助入口和项目识别标记。
- `LICENSE`：随原工程提供的 MIT 许可证文本。

## 编译环境

推荐 Windows、TeX Live 2020 和 XeLaTeX；需要 ctex、geometry、fontspec、amsmath、unicode-math、natbib、hyperref、tikz 等包，以及本机安装的 SimSun、SimHei、KaiTi、Microsoft YaHei、Times New Roman、Arial 和 TeX Gyre Termes Math。参考文献使用 `natbib` 和手写 `thebibliography`，无需 BibTeX 或 Biber。

在项目目录运行 `build.bat` 或 `build.bat --no-pause`。脚本依次使用 `QDU_TEXBIN` 指定目录、PATH 中的 `xelatex.exe`、默认的 `D:\texlive\2020\bin\win32\xelatex.exe`，执行三轮并输出 `main.pdf`；日志位于 `build-main/`。例如在 PowerShell 指定 TeX Live 2020：

```powershell
$env:QDU_TEXBIN = 'D:\texlive\2020\bin\win32'
.\build.bat --no-pause
```

如果 PATH 指向旧版 CTeX/MiKTeX，须设置 `QDU_TEXBIN`，以免使用不兼容的旧版本。PDF 被阅读器锁定时，请关闭阅读器并重试；脚本会尝试保留 `build-main/main.pdf` 和 `main-fixed.pdf`。

## WinEdt

编辑并保存 `main.tex`，在 WinEdt 中将本项目的 `main.tex` 设为 Main File。最稳妥的方式是双击 `build.bat`，也可通过 Macros → Execute Macro 执行 `WinEdt-Build.edt`。`Open-in-WinEdt.bat` 使用原机器的 `D:\CTEX\WinEdt\WinEdt.exe`，其他电脑需自行修改该路径。WinEdt 的 XeLaTeX 按钮自动转发依赖本机额外的项目分派配置，标记文件本身不能保证其他电脑自动转发。

## 修改个人信息

编辑 `main.tex` 开头的 `\renewcommand` 字段，填写中英文题目、姓名、学号、导师、专业、研究方向、培养单位及日期。空标题使用 `\texorpdfstring{\strut}{}` 占位，填写时替换该占位表达式。论文正文、摘要和参考文献同样在 `main.tex` 中编辑；正式提交前请按学校现行规定校对封面、声明和格式。

## 许可与第三方资源

项目附带原工程提供的 [MIT 许可证文本](LICENSE)，其覆盖范围和本项目各部分的权利归属需由相应权利人确认。学校名称、校标、字体及其他第三方资源不因本项目附带的许可证自动获得使用、修改或再分发授权；使用者应自行核实并取得必要许可。系统字体并未作为字体文件随项目分发。
