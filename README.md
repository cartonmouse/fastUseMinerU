# fastUseMinerU

一键将学术论文 PDF 转为 Markdown，基于 [MinerU](https://github.com/opendatalab/MinerU) pipeline 后端。

## 快速开始

### 安装

```powershell
# 创建虚拟环境（Windows 需 Python 3.10–3.12）
uv venv --python python3.12
.venv\Scripts\activate

# 先装 CUDA 版 PyTorch（避开 NCCL 问题）
uv pip install torch --index-url https://download.pytorch.org/whl/cu124

# 再装 MinerU
uv pip install "mineru[all]"
```

### 使用

将 PDF 文件或文件夹拖到 `pdf2md.bat` 上，或在命令行：

```powershell
.\pdf2md.bat "论文.pdf"
.\pdf2md.bat "论文文件夹" "输出目录"
```

## 输出示例

`output/` 下附有 Attention Is All You Need 的转换结果，包含 Markdown、提取的图表和版面分析可视化。

## 环境

- Windows / Linux / macOS
- Python 3.10–3.12
- NVIDIA GPU + CUDA（推荐，4GB 显存即可）
