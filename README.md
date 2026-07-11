# 点云加密算法研究

基于 Sine-Henon 混沌映射的点云加密与安全性分析实验项目。

## 项目结构

```
.
├── src/                    # 核心源代码
│   ├── encryption/         # 加密模块（置乱 + 扩散）
│   ├── decryption/         # 解密模块（逆扩散 + 逆置乱）
│   ├── chaos/              # 混沌映射函数（Sine-Henon, Logistic 等）
│   ├── keygen/             # 密钥生成（基于 SHA-512）
│   ├── main/               # 主入口脚本（v0308 / v0412 / v0417）
│   └── utils/              # 工具函数（Hausdorff 距离、样本熵等）
├── data/                   # 原始点云数据（PLY 格式）
├── analysis/               # 安全性分析实验
│   ├── analysis_speed/     # 加密速度测试
│   ├── analysisData/       # 直方图实验数据
│   ├── history/            # 分析脚本旧版本
│   └── code/               # 实验用变体函数
├── chaotic_analysis/       # 混沌系统动力学分析
│   ├── data/               # 分岔图、Lyapunov 指数等实验数据
│   └── history/            # 分析脚本旧版本
├── results/                # 实验结果输出
│   ├── figures/            # 论文用图（pc.eps/pdf/png/tif）
│   ├── keys/               # 密钥及中间数据
│   └── tables/             # 数值结果表
```

## 加密流程

```
明文点云 → 坐标校正 → 分块置乱 → 真值表扩散 → 坐标恢复 → 密文点云
                        ↑                          ↑
                 混沌序列生成 ← SHA-512 密钥 ← 明文特征
```

### 关键算法

| 模块 | 文件 | 说明 |
|------|------|------|
| 混沌映射 | `MapSineHenon_fun.m` | Sine-Henon 混合混沌映射 |
| 密钥生成 | `keygen.m` | SHA-512 哈希 → 比特重组 → 6 维密钥 |
| 分块置乱 | `blockScrambling.m` | 基于混沌序列的块级坐标置乱 |
| 真值表扩散 | `TruthTableEncry0412.m` | 真值表驱动的整数坐标扩散 |
| 坐标校正 | `AxisTranslation.m` | 将点云平移到原点附近 |

### 运行方式

在 MATLAB 中运行主入口脚本：

```matlab
>> src/main/main0417.m
```

或手动添加路径后调用加密函数：

```matlab
addpath(genpath('src'))
addpath('data', 'chaotic_analysis')

ptCloud = pcread('data/cat-2.ply');
enCloud = encryption0417(ptCloud);
deCloud = decryption0417(enCloud);
```

## 版本说明

| 版本 | 主入口 | 说明 |
|------|--------|------|
| v0308 | `main0308.m` | 早期版本 |
| v0412 | `main0412.m` | 改进版 |
| **v0417** | **`main0417.m`** | **最终版（论文采用）** |

## 分析内容

### 安全性分析（`analysis/`）
- 信息熵分析、PSNR、Hausdorff 距离
- 抗噪声攻击测试、敏感性分析
- 像素相关性分析、加密误差分析
- 加密速度基准测试

### 混沌系统分析（`chaotic_analysis/`）
- 分岔图、Lyapunov 指数
- 样本熵（Sample Entropy）
- NIST 随机性测试
- 功率谱密度分析
