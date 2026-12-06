# 编译说明

本目录是完整的 LaTeX 项目：

- `main.tex`：单一主文件，已包含封面、自动目录、正文、SQL 代码和图片引用。
- `images/`：原 Word 文档中的 26 张图片，文件名与源码引用一致。
- `main.pdf`：已经编译完成的预览版本。

推荐使用 XeLaTeX 或 Tectonic 编译：

```powershell
tectonic --reruns 2 main.tex
```

如果你的编辑器使用 XeLaTeX，请连续编译两次，以正确生成目录和页码。
