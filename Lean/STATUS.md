# Lean 验证进度

**Conditional · 2026-12-13。** 目标为 [173 页原稿](../work/zongrui/Strong%20universality%20LPP%20173pgs.pdf) 第 3 页 Theorem 1.1。全篇证明尚未完成。中间结果按下表区分。`proved` 指列出的具体命题已有 Lean 证明，`conditional` 指推论已通过 Lean，但仍需证明其稿内前提。每项的完整量词见源文件。

## 已验证的结果

| 原稿 | 状态 | 证明和边界 |
|---|---|---|
| pp. 1–3 | Proved | [权重条件](LPP/Model/Weights.lean)给出支撑、CDF 对数凹、密度可积性、无限乘积及平移不变性。[均匀分布](LPP/Model/Uniform.lean)是满足 (B) 的实例。 |
| pp. 2、36–37、96 | Proved | [路径](LPP/Paths/Basic.lean)允许零步和平局。[交叉换尾](LPP/Paths/Crossing.lean)推出 (7.13)。另有[行计分](LPP/Paths/Rows.lean)、[矩形拼接](LPP/Paths/Rectangle.lean)、[层扰动和 Harris 不等式](LPP/Paths/Influence.lean)。 |
| pp. 29–31 | Proved | [整数方向极限](LPP/Shape/Expectation.lean)、[集中界](LPP/Shape/Concentration.lean)、[实数方向扩张](LPP/Shape/Extension.lean)、[轴附近的熵界](LPP/Shape/Entropy.lean)和[全方向一致收敛](LPP/Shape/Limit.lean)。在同一满测事件上覆盖所有格点起点和第一象限内所有方向，另有每个起点的一致误差的 L¹ 收敛。 |
| pp. 30–31 | Proved | 连续形状的凹性、齐次性、[对称性](LPP/Shape/Symmetry.lean)、[两个支撑系数均严格大于均值](LPP/Shape/Strict.lean)、[接触区间](LPP/Shape/Contacts.lean)和[支撑斜率与标号的互逆](LPP/Shape/Duality.lean)。 |
| pp. 31–35 | Proved | 从 (B) 构造[有限高度剖面](LPP/Stationary/Profile.lean)和[实际平移分布](LPP/Stationary/ProfileLaw.lean)，验证递推、边缘律、平移与[时间平均的竖直一阶矩](LPP/Stationary/Vertical.lean)。[最优起点比较](LPP/Stationary/Origins.lean)允许平局。[逐高度比较](LPP/Stationary/Curves.lean)和[四段分解](LPP/Stationary/Segments.lean)在交换两个权重后给出确定性不等式。 |
| pp. 31–36 | Proved | [Lemma 3.1](LPP/Stationary/Existence.lean) 从 (B) 和标号大于均值推出平稳恢复律、平均增量、(3.2) 及所有恢复路径的方向结论。[权重置换](LPP/Stationary/Permutation.lean)和[单行比较](LPP/Stationary/OneRow.lean)经[有限求和](LPP/Stationary/IterationComparison.lean)得到第 34 页的测试函数不等式。结合[指数矩](LPP/Stationary/Exponential.lean)和[时间平均](LPP/Stationary/Construction.lean)构造极限。[第 35 页竖直指数尾](LPP/Stationary/VerticalTail.lean)的条件也已消去。 |
| pp. 36–38 | Proved | [有限窗口拼接](LPP/LowerTail/Window.lean)、[非正期望](LPP/LowerTail/Mean.lean)和[自由最大值](LPP/LowerTail/FreeScore.lean)给出固定高度的 (3.4)、(3.5)、(3.6)。自由终点几乎处处取到，且[固定与自由路径几乎处处唯一](LPP/LowerTail/FreeUnique.lean)。[远端点](LPP/LowerTail/FarFree.lean)有指数尾和 L¹ 截断误差。[有限维 Prékopa–Leindler](LPP/LowerTail/Prekopa.lean)给出 (B) 和指数权重的 CDF 对数凹性。[有界正整数停时的非正期望](LPP/LowerTail/StoppedPath.lean)允许独立随机种子，对任意格点起点适用。 |
| pp. 38–42 | Proved | Proposition 3.3 的[尺度界 (3.7)](LPP/LowerTail/ScaleBounds.lean)、[逃逸概率 (3.8)](LPP/LowerTail/Escape.lean)、[同一平稳场的 (3.9)](LPP/Stationary/Existence.lean)、[拼接 (3.10)](LPP/LowerTail/ScalesAdd.lean)和[高度加倍 (3.11)](LPP/LowerTail/Double.lean)。 |
| pp. 40–42 | Proved | [标记和的二阶矩](LPP/LowerTail/MarkSum.lean)和[分部积分](LPP/LowerTail/Stein.lean)给出[反集中估计](LPP/LowerTail/AntiConcentration.lean)，推出[尺度下界](LPP/LowerTail/MassScale.lean)。[短行估计](LPP/LowerTail/Short.lean)、[中位数交叉 (3.13)](LPP/LowerTail/MedianCross.lean)和[变化起点](LPP/LowerTail/StartMax.lean)给出[位移和得分估计 (3.12)](LPP/LowerTail/ShortK.lean)，覆盖所有正高度到两倍参考高度。 |
| pp. 42–43 | Proved | Lemma 3.4 的[事件对并集 (3.14) 和有限列表乘积界](LPP/Disjoint/Box.lean)及[路径得分版本](LPP/Disjoint/PathsComparison.lean)。[逐坐标交换](LPP/Disjoint/Swap.lean)和[可数并集比较](LPP/Disjoint/Product.lean)直接适用于线性有序的实值权重。 |
| pp. 43–44 | Proved | [起始区间最大值 (3.18)](LPP/LowerTail/IntervalMax.lean)。用[成功次数的二阶矩](LPP/LowerTail/SlabCount.lean)和[固定总高度的拼接](LPP/LowerTail/Slabs.lean)替代停时和辅助抛币。[外层连接](LPP/LowerTail/Outer.lean)给出上下两端的期望损失和扩展高度的宽度比较。 |
| pp. 45–46 | Proved | [按首尾行选择路径](LPP/Tube/SelectionPieces.lean)、[相交换尾](LPP/Tube/Exchange.lean)、[管内最大值的指数尾 (3.19)](LPP/Tube/Maximum.lean)及[宽管穿越概率一致趋零](LPP/Tube/WideLimit.lean)。 |
| pp. 46–48 | Proved | [连续穿越分解](LPP/Tube/Cut.lean)、[不交见证乘积的期望界](LPP/Tube/Factor.lean)、[指数矩](LPP/Tube/CrossMean.lean)和[符号求和](LPP/Tube/CutSum.lean)推出[偏移界](LPP/Tube/Uniform.lean)。按[首次进入下一层的位置递推](LPP/Tube/Iteration.lean)，用 Jensen 不等式及[平均形状极限](LPP/Tube/BandLimit.lean)得到 Proposition 3.5 的[形状亏损 (3.16)、宽度比较 (3.15) 和任意接触方向 (3.17)](LPP/Tube/Comparison.lean)。 |
| pp. 48–49 | Proved | [水平极大矩界](LPP/Directional/MaximalHorizontal.lean)和[恢复路径首次入行的表示 (4.4)](LPP/Directional/Entrance.lean)。[水平增量的尾界](LPP/Directional/BarrierVariable.lean)和[得分上界](LPP/Directional/Envelope.lean)给出[随机位置上的二阶矩界](LPP/Directional/RecoverDistanceMoment.lean)，无需位置与剖面独立。 |
| pp. 49–50 | Proved | [两起点的联合尾界](LPP/Directional/Separated.lean)经[直接积分](LPP/Directional/SeparatedMean.lean)产生可吸收的 $\varepsilon A_m$ 误差，结合[最小期望代价](LPP/Directional/MinCost.lean)证明 [(4.1)](LPP/Directional/Scale.lean)。[加倍估计](LPP/Directional/Sublevel.lean)和[支撑斜率界](LPP/Directional/RegularHolder.lean)推出 [(4.2) 及 $G$、$f$ 导数局部 $1/2$-Hölder 连续](LPP/Directional/CostShape.lean)。 |
| pp. 51–52 | Proved | [严格接触次序与路径夹逼](LPP/Directional/Bracket.lean)、[按权重取条件均值](LPP/Directional/Squeeze.lean)给出[同时方向极限](LPP/Directional/Limits.lean)。[轴交换](LPP/Directional/Reflect.lean)完成三个方向的 (4.3)。[Proposition 4.1 的平稳场与 (1.1)](LPP/Directional/Proposition.lean)对每个固定标号给出仅依赖权重的可测场。在同一满测事件上处理该标号所有接触方向、所有格点对与所有相应终点列。 |
| pp. 52–55 | Proved | [反向坐标与剖面更新](LPP/Profile/Basic.lean)、[平稳性](LPP/Profile/Stationary.lean)、[钉住剖面与未来权重独立](LPP/Profile/Independence.lean)及[独立更新保持剖面律](LPP/Profile/Law.lean)在给定方向极限下成立。另有[最优祖先的单调性与有限锥](LPP/Profile/Ancestor.lean)、[降低竞争输入保留祖先](LPP/Profile/AncestorMax.lean)和[核的随机正方形表示](LPP/Profile/Kernel.lean)。尚未完成 Proposition 4.2。 |
| pp. 64–65 | Conditional | [支撑引理的能量估计](LPP/Support/Energy.lean)由漂移能量尾界得指数矩和终端密度二阶矩。再给定终端公式、停止密度的矩界与一致性可得归一化。仍缺这些前提与 Lemma 5.1 的其余部分。 |
| pp. 114–115、131–133 | Proved | [密度比](LPP/Overlap/Ratio.lean)保留奇异质量损失，含严格损失例子。[可测最大耦合](LPP/Overlap/Common.lean)和[条件分解](LPP/Overlap/Reports.lean)处理匹配、失败后的独立残差和细化报告。仍缺 Lemma 10.1(iii) 的模型特有正下界与迭代。 |
| pp. 134、171 | Conditional | [方差率](LPP/Variance/Rate.lean)给出 $V(m)/m\to d^2+2\delta>d^2$ 及定量误差。其条件是 $V(0)=0$ 和 (4.7)、(5.1)、(11.1) 常数测试函数版本，还需从真实的 Busemann 增量核对并证明。 |
| pp. 3、144、170–171 | Proved | [两个尺度及仿射归一化](LPP/Landscape/Scales.lean)、[四个原始指标的多线性插值](LPP/Landscape/Interpolation.lean)、紧开拓扑下的连续性、格点取值及 $N=2n$ 的对角公式。正时长有理[有限支撑算子](LPP/Landscape/Finite.lean)的连续性与常数平移成立，中间单调性需要合成下界。 |
| pp. 3、153–171 | Conditional | [有理单点恢复整场与子列论证](LPP/Landscape/Identification.lean)、[参照律和 GUE 推论](LPP/Landscape/Reference.lean)已接到[原格点模型的主定理陈述](LPP/Landscape/Actual.lean)。[形状凹性和对称性](LPP/Landscape/ActualShape.lean)已有证明。仍需证明更高正则性与曲率界、[方向增量的方差率](LPP/Landscape/ActualBusemann.lean)、插值场紧性及各极限的共同表示。 |

## 三组外部输入

**Conditional。** 允许保留的文献假设及版本见[依赖清单](dependencies.md)。目前的 Lean 接口是局部接口。

- `DOVInput airy` 对给定 Airy sheet 律写出了切片缩放、不交开区间的增量独立性、同时取到最大值的合成和存在唯一性。Airy sheet 的 Brownian LPP 归一化、其余对称性与尾界尚未接入。
- `DVOnePoint reference GUE` 是单点输入，GUE 律是参数。需按第 3 页约定矩阵归一化。指数 LPP 环境耦合及闭图收敛还需另写接口。
- `DZRepresentation` 表达同一参照场同时表示所有有理有限支撑算子的结论。`RepresentedLimits` 是仍需证明的稿内条件。须完成比较、增长与可测性，逐项验证 DZ25 Theorem 1.3 的前提，才可引用其结论。

**Heuristic · 下一步。** 按[实施路线](PLAN.md)推进第 52 页开始的平移恒等式和 Proposition 4.2。Lemma 5.1、Lemma 10.1、Proposition 11.1、Proposition 12.1、Theorems 13.1 和 14.1 仍需在项目内证明。

## 复现与检查

**Numerical。** 本机使用 Lean 4.36.0 和 [Lake 清单](lake-manifest.json) 固定的 mathlib 版本。`LPP/` 下的 306 个本项目模块共 35,061 行，[移植的 8 个模块](LPP/Vendor/README.md)共 2,166 行。行数含注释和空行，均不计入口与审计脚本。源代码行数不代表论文的完成比例。

在本目录运行以下 PowerShell 命令。脚本优先使用本目录已安装的 Windows 工具链，也可以使用 PATH 中的 Lake。新环境需先有与 [lean-toolchain](lean-toolchain) 匹配的 Lean 或 elan，可加 `-Cache` 下载本项目实际导入的 mathlib 编译缓存。

```powershell
.\Verify-Lean.ps1
```

也可在匹配的工具链环境中直接运行。

```sh
lake build
lake env lean Audit.lean
```

**Numerical · 本次验证。** [脚本](Verify-Lean.ps1)核对所有源模块均在[入口](LPP.lean)中，然后运行编译与[公理检查](Audit.lean)。两步均通过。按来源模块检查了 315 个模块中的 4,282 个声明和其中的 3,498 个定理条目，包含 Lean 自动生成的辅助声明。允许的公理只有 `propext`、`Classical.choice`、`Quot.sound`。没有使用 `sorry`、`admit` 或自定义公理。公理检查不会消除命题的前提，因此脚本还打印了平稳极限、形状正则性、方向极限、方差率和 GUE 推论的完整签名。
