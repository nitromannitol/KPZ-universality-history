# Lean 验证进度

**Conditional · 2026-12-13。** 目标为 [173 页原稿](../work/zongrui/Strong%20universality%20LPP%20173pgs.pdf) 第 3 页 Theorem 1.1。全篇证明尚未完成。中间结果按下表区分。`proved` 指列出的具体命题已有 Lean 证明，`conditional` 指推论已通过 Lean，但仍需证明其稿内前提。每项的完整量词见源文件。

## 已验证的结果

| 原稿 | 状态 | 证明和边界 |
|---|---|---|
| pp. 1–3 | Proved | [权重条件](LPP/Model/Weights.lean)给出支撑、CDF 对数凹、密度可积性、无限乘积及平移不变性。[均匀分布](LPP/Model/Uniform.lean)是满足 (B) 的实例。 |
| pp. 2、36–37、96 | Proved | [路径](LPP/Paths/Basic.lean)允许零步和平局。[交叉换尾](LPP/Paths/Crossing.lean)推出 (7.13)。另有[行计分](LPP/Paths/Rows.lean)、[矩形拼接](LPP/Paths/Rectangle.lean)、[层扰动和 Harris 不等式](LPP/Paths/Influence.lean)。 |
| pp. 29–30 | Proved | [整数方向的期望极限](LPP/Shape/Expectation.lean)、上确界公式、超可加与整数次齐性。[有限积有界差](LPP/Shape/McDiarmid.lean)和[按层取样](LPP/Shape/LayerProduct.lean)推出[两侧集中界与几乎处处收敛](LPP/Shape/Concentration.lean)。在同一满测事件上覆盖所有格点起点、所有非负整数方向，以及位移除以 n 趋向正整数向量的正实倍数的任意序列。还需连续扩张、轴附近估计和全方向一致收敛。 |
| pp. 35–36 | Conditional | [平稳恢复律的弱极限](LPP/Stationary/Limit.lean)需要坐标紧性、权重边缘律、渐近平移不变性和行更新误差消失。[恢复路径](LPP/Stationary/Recovery.lean)的每个有限段最优。给定可积平稳增量，有[逐点及 L¹ 方向极限](LPP/Stationary/Directions.lean)。[随机斜率](LPP/Stationary/Shape.lean)在整数格上线性，且在边缘律为 (B) 乘积时支配整数形状。还需构造有限体积近似并识别斜率。 |
| pp. 36–37 | Proved | [端点代价](LPP/Shape/Cost.lean)满足格点版下界 $a_m(y)\ge py+qm-g(y,m)$ 及离散凸性。给定支撑平面时得非负性。仍缺 (3.4) 中自由终点的期望不等式。 |
| pp. 37–38 | Proved | [分位数变换](LPP/Model/Quantile.lean)、[有限维 Prékopa–Leindler](LPP/LowerTail/Prekopa.lean)推出 Lemma 3.2 开头的 CDF 对数凹性，分别适用于[满足 (B) 的独立权重](LPP/LowerTail/ConditionB.lean)和[正参数指数权重](LPP/LowerTail/Exponential.lean)。[路径应用](LPP/LowerTail/Passage.lean)包括固定终点、行分数和自由终点 $U$。这里允许 $U=+\infty$ 并只取有限阈值。还未证其有限性、可积性以及 (3.5)、(3.6)。 |
| pp. 64–65 | Conditional | [支撑引理的能量估计](LPP/Support/Energy.lean)由漂移能量尾界得指数矩和终端密度二阶矩。再给定终端公式、停止密度的矩界与一致性可得归一化。仍缺这些前提与 Lemma 5.1 的其余部分。 |
| pp. 114–115、131–133 | Proved | [密度比](LPP/Overlap/Ratio.lean)保留奇异质量损失，含严格损失例子。[可测最大耦合](LPP/Overlap/Common.lean)和[条件分解](LPP/Overlap/Reports.lean)处理匹配、失败后的独立残差和细化报告。仍缺 Lemma 10.1(iii) 的模型特有正下界与迭代。 |
| pp. 134、171 | Conditional | [方差率](LPP/Variance/Rate.lean)给出 $V(m)/m\to d^2+2\delta>d^2$ 及定量误差。其条件是 $V(0)=0$ 和 (4.7)、(5.1)、(11.1) 常数测试函数版本，还需从真实的 Busemann 增量核对并证明。 |
| pp. 3、144、170–171 | Proved | [两个尺度及仿射归一化](LPP/Landscape/Scales.lean)、[四个原始指标的多线性插值](LPP/Landscape/Interpolation.lean)、紧开拓扑下的连续性、格点取值及 $N=2n$ 的对角公式。正时长有理[有限支撑算子](LPP/Landscape/Finite.lean)的连续性与常数平移成立，中间单调性需要合成下界。 |
| pp. 153–171 | Conditional | [有理单点恢复整场与子列论证](LPP/Landscape/Identification.lean)、[参照律和 GUE 推论](LPP/Landscape/Reference.lean)。需给定形状函数性质、插值场紧性及各极限的共同表示。尚未完成 §§13–14。 |

## 三组外部输入

**Conditional。** 允许保留的文献假设及版本见[依赖清单](dependencies.md)。目前的 Lean 接口是局部接口。

- `DOVInput airy` 对给定 Airy sheet 律写出了切片缩放、不交开区间的增量独立性、同时取到最大值的合成和存在唯一性。Airy sheet 的 Brownian LPP 归一化、其余对称性与尾界尚未接入。
- `DVOnePoint reference GUE` 是单点输入，GUE 律是参数。需按第 3 页约定矩阵归一化。指数 LPP 环境耦合及闭图收敛还需另写接口。
- `DZRepresentation` 表达同一参照场同时表示所有有理有限支撑算子的结论。`RepresentedLimits` 是仍需证明的稿内条件。须完成比较、增长与可测性，逐项验证 DZ25 Theorem 1.3 的前提，才可引用其结论。

**Heuristic · 下一步。** 首先完成 §3.1 靠近两轴的形状估计和全方向一致收敛。结合行模型证明自由最大值有限、可积及截断误差，再构造第 35 页的平稳极限并识别其均值。按[实施路线](PLAN.md)推进到 Proposition 4.1。Lemma 5.1、Lemma 10.1、Proposition 11.1、Proposition 12.1、Theorems 13.1 和 14.1 仍需在项目内证明。

## 复现与检查

**Numerical。** 本机使用 Lean 4.36.0 和 [Lake 清单](lake-manifest.json) 固定的 mathlib 版本。`LPP/` 下的 34 个本项目模块共 5,170 行，[移植的 8 个模块](LPP/Vendor/README.md)共 2,166 行。行数含注释和空行，均不计入口与审计脚本。源代码行数不代表论文的完成比例。

在本目录运行以下 PowerShell 命令。脚本优先使用本目录已安装的 Windows 工具链，也可以使用 PATH 中的 Lake。新环境需先有与 [lean-toolchain](lean-toolchain) 匹配的 Lean 或 elan，可加 `-Cache` 下载本项目实际导入的 mathlib 编译缓存。

```powershell
.\Verify-Lean.ps1
```

也可在匹配的工具链环境中直接运行。

```sh
lake build
lake env lean Audit.lean
```

**Numerical · 本次验证。** [脚本](Verify-Lean.ps1)核对所有源模块均在[入口](LPP.lean)中，然后运行编译与[公理检查](Audit.lean)。两步均通过。按来源模块检查了 43 个模块中的 952 个声明，包含 Lean 自动生成的辅助声明。允许的公理只有 `propext`、`Classical.choice`、`Quot.sound`。没有使用 `sorry`、`admit` 或自定义公理。公理检查不会消除命题的前提，因此脚本还打印了平稳极限、方差率和 GUE 推论的完整签名。
