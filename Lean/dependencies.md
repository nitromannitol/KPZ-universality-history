# 173 页稿的外部依赖清单

**项目口径。** §1 的 DOV22、DV26、DZ25 三组输入作为[最终定理](LPP/Paper.lean)的显式假设。[文献版本及归一化核对](external-audit.md)列出实际使用的语句和出处。下文保留立项时的审查记录，通用工具的证明和替代路线见[验证进度](STATUS.md)。

[返回评估](README.md) · [原稿](../work/zongrui/LPP%20paper%20version%20173pgs.pdf) · 2026-12-13

**Numerical · 核对范围。** 按 PDF 的引用链接和正文复核，文末有 67 条参考文献。22 条在 §§3–14 出现，其中 7 条包含下文单列的外部定理或工具，另 15 条是方法出处、背景或有文内证明的结果。其余 45 条仅在前两节出现。此分类用于制定形式化计划，不能用引用条数代替证明工作量。页码一律指本地稿，外部定理沿用文末指定的版本。

**Conditional · 依赖边界。** 按原证明路线，§§3–12 需要一般概率与分析。§13 证明紧性，并验证任意子列极限都满足 T1–T4。§14 才把它与标准 directed landscape 比较。若从一开始就要按原稿定义目标律，第 2–3 页还需下列 DOV22 结果。

## 1. 三组 KPZ 文献输入

| 来源与精确位置 | 本稿页码 | 最小使用内容及边界 |
|---|---|---|
| [DOV22，Dauvergne–Ortmann–Virág，v7](https://arxiv.org/pdf/1812.00309v7)，Thm. 1.3，Def. 10.1，Thm. 10.9 | 2–3、153 | Brownian LPP 定标的 Airy sheet 极限，给定切片、独立时间增量和同时度量合成的连续 directed landscape 的存在及律唯一性。若先给定一个参照场并对其性质作假设，可把标准律的识别留到最后。 |
| [DOV22，Lemma 10.2、Cor. 10.7](https://arxiv.org/pdf/1812.00309v7#page=54) | 154–155、158 | 时空平移、反射反演、缩放、斜平移对称和抛物修正后的全局尾界。第 155 页退出时间可以接近端点，只给固定时长的单点尾界不够。 |
| [DV26，Dauvergne–Virág，v4](https://arxiv.org/pdf/2104.08210v4#page=123)，§16 Cor. 16.1、Lemma 16.2(i)，另见 Prop. 6.7、Lemma 7.2 | 154–158 | 旋转坐标的指数 LPP 与参照场的环境耦合及闭图收敛。需要同一概率一事件上对收敛的可达格点对取极限，包括趋向同一时刻、不同空间点时值趋于 $-\infty$。用于证明参照场的 T4、T3 和伴随恒等式 (14.1)。 |
| [DZ25，Dauvergne–Zhang，v3](https://arxiv.org/pdf/2412.13032v3#page=5)，(2)、(6)、Thm. 1.3 | 153、170–171 | 有理时间上，来自有理有限支撑初态的算子具有 KPZ fixed point 边缘律、独立时间增量、中间时刻单调性、有理常数平移相容性，由此得到同一 landscape 的同时表示。须先证明本稿 §§14.3–14.7 的转移律比较。 |
| [DV26，Thm. 6.8](https://arxiv.org/pdf/2104.08210v4#page=53) | 171 | 只用于最后的单点推论，$\mathcal L(0,0;0,1)$ 具有标准 GUE Tracy–Widom 律。第 3 页 TW94 说明 GUE 归一化。若选择以矩阵最大特征值的极限独立定义该律，还须把两种定义接起来。 |

**Heuristic · 建议的参数划分。** 独立写出参照场及其对称性和尾界、指数模型耦合、有限支撑算子刻画、单点律四类前提。优先把 DV26 的收敛结论写成第 154 页实际用的序列版，并标明从闭图拓扑到该版本的转换由谁负责。不要把“每个初态的固定时刻输出同分布”直接加强成“所有时空点的随机场同分布”。

**Conditional · 第 144 页需要保留的量词和归一化。** 设 $\beta=(2D/\lambda^2)^{1/3}$、$\alpha=(D^2/(2\lambda))^{1/3}$，核对 $\lambda\beta^2=2\alpha$ 和 $\beta D=2\alpha^2$。对间隔 $h>0$，令 $K_h(x,y)=M(0,x;h,y)$，$k_h(x,y)=h^{-1/3}K_h(h^{2/3}x,h^{2/3}y)$，$P_h f(y)=\sup_x(f(x)+K_h(x,y))$。

- **T1** 要有平移与反射时间反演对称、内部不交的时间区间上场限制的独立性，以及一个概率一事件上对所有中间时间和端点同时成立且取到最大值的合成律。
- **T2** 要在任意两个单位区间的乘积上控制 $k_h(x,y)+(x-y)^2$ 的绝对值上确界。指数尾界的常数对 $h$ 和区间位置一致。
- **T3** 对每个 $h>0$ 和漂移 $m$，独立的方差率 2 双边 Brownian 输入 $B_m(x)=B(x)+mx$ 演化后有限连续，减去原点值后与 $B_m$ 同律，且 $\mathbb E P_h B_m(0)=hm^2/4$。零漂移还需转置核的增量结论。
- **T4** 对任意有限终点集、$r\ge1$ 和 $h>0$，同时耦合每个终点附近半径 $r/2$ 的剖面副本。单个终点整条受限剖面失配的概率至多 $Ce^{-cr}$。不同组终点的半径 $r$ 邻域两两不交时，各组副本相互独立。不能把逐点误差写成与终点数无关的全体误差。

## 2. 四组通用文献输入

### Kal21 · Kallenberg, Foundations of Modern Probability，第 3 版

**Conditional · 按实际用途分组。** 这里的编号来自本稿。右栏给出查到的 Lean 入口和待补步骤。在线文档随版本变化，尚未逐项在 Lean 4.36.0 上编译验证。

| 外部位置 | 本稿页码及用途 | Lean 对接 |
|---|---|---|
| Thm. 6.10、5.23 | 30、37。独立同分布和的 CLT、独立平移块的强大数律 | [CentralLimitTheorem](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/CentralLimitTheorem.html)、[StrongLaw](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/StrongLaw.html)。另证选取的块独立同分布。 |
| Thm. 25.6 | 35。固定平移的 Birkhoff 平均几乎处处及 $L^1$ 收敛。联合平稳律未假定遍历 | [FPP-Geodesics 的 Birkhoff 和 WeakLimit](palomar-probability.md#1-优先试用的-10-个文件) 给出非遍历版的两种收敛及构造联合平稳律的通用工具。用 cocycle 和平稳性再证极限对所有平移不变。 |
| Cor. 3.6，Thm. 8.5、8.24 | 51、132、160、170。给定权重共同实现可数多个场、按密度对取条件分布、分解的几乎处处唯一性 | mathlib 的 [标准 Borel 分解](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/Kernel/Disintegration/StandardBorel.html)、[唯一性](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/Kernel/Disintegration/Unique.html)和[核的 RN 导数](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/Kernel/RadonNikodym.html)。重点核对联合可测性、可数实现和 $\sigma$ 有限输入的截断归一化。 |
| Thm. 9.24、9.17 | 39、132。递增信息下的条件期望收敛。135、141、151。Doob 最大不等式 | [Martingale.Convergence](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/Martingale/Convergence.html) 和 [QSSEPtoKPZ 的离散及连续 Doob](qssep-reuse.md#2-原稿中可以直接调用的部分)。第 135 页把 $L^2$ 不等式用于四次幂下鞅。第 132 页可先尝试 `Kernel.measurable_rnDeriv`。 |
| Thm. 5.25、5.29、5.31 | 64、78、147、149–152、155。开闭集概率界、截断近似、Skorokhod 表示 | [Portmanteau](https://leanprover-community.github.io/mathlib4_docs/Mathlib/MeasureTheory/Measure/Portmanteau.html)、下文 Atlas 表示定理。要给出联合状态空间为 Polish 空间及局部一致收敛下极值稳定的证明。 |
| Thm. 23.2、23.4、23.7，Cor. 23.5 | 35、70、78、146–147、150、155。紧性、连续过程紧性判据、有限维分布确定过程极限 | [Prokhorov](https://leanprover-community.github.io/mathlib4_docs/Mathlib/MeasureTheory/Measure/Prokhorov.html) 提供从紧性抽子列的基础。另做开域 $\{s<t\}$ 的紧集穷竭、模连续性和联合限制律。 |
| Thm. 23.6 | 157。指数平稳模型两侧随机游走的函数型 CLT | 可适配 Atlas 的 Donsker。须处理标准化、左右半轴和窗口拼接。第 150 页的一般平稳剖面有依赖，需用本文 §11 的比较。 |
| Prop. 14.13、Lemma 14.14、Thm. 14.11 | 159、166、167。反射原理控制振幅，强 Markov 性用于首次碰撞后的路径交换 | [BrownianMotion.Basic](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/BrownianMotion/Basic.html) 给出确定时刻的独立增量。候选简化是用指数鞅控制振幅，用[有界停时和终点符号函数](qssep-reuse.md#3-第-167-页可以尝试只用有界停时)推导单侧 $O(\eta^3)$。尚未在 Lean 验证。 |

### EG15、RY99、Azu67

| 外部位置 | 本稿用途 | 仍需完成的部分 |
|---|---|---|
| Evans–Gariepy，§3.3.3 | 60–62，尤其 (5.3)。有限维单射 Lipschitz 映射的面积与换元公式 | [Rademacher](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/Rademacher.html) 和 [Jacobian](https://leanprover-community.github.io/mathlib4_docs/Mathlib/MeasureTheory/Function/Jacobian.html) 是候选。限制到可微满测集后要处理零测集、可测像，以及仅 $O(R^2)$ 行变化带来的统一行列式下界。 |
| Revuz–Yor，Ch. II §§1–3，Ch. IV §§1–3 | 64–65，Lemma 5.1。多维 Itô 公式、随机积分乘积与括号、局部化、停时及鞅收敛 | [kls-lean 的多元 Itô、Rhone 的指数矩与 Novikov](palomar-probability.md#2-第-5-节的两次换测度) 及 [QSSEPtoKPZ 的随机积分、乘积与 Lévy 刻画](qssep-reuse.md#4-第-5-节的随机微积分能省下哪些工作)可用作起点。仍需处理局部化、两次换测度、终端控制和不同积分定义的衔接。 |
| Azuma，1967 | 124，Lemma 10.1(ii)。按模 $\ell_0$ 分组，对中心化指示量施加有界鞅差浓缩 | [Rio 不等式的实数阶矩方案](palomar-probability.md#1-优先试用的-10-个文件) 取 $p$ 与 $J$ 成正比即可得到指数尾。另可用 [SubGaussian](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/Moments/SubGaussian.html) 的条件次高斯版本。 |

## 3. 第 5 节可以把随机微积分隔离到哪里

**Conditional · 第 63–65 页。** 对任意 $p_0>0$、维数 $N\ge1$ 和标准高斯测度 $\gamma_N$ 下概率 $p\ge p_0$ 的 Borel 事件 $A$，考虑下列足够强的输入。在同一空间上有 $B\sim\gamma_N$，$W\sim\gamma_N(\cdot\mid A)$，以及非负随机变量 $Z$，满足

$$
\mathbb E\|W-B\|^2\le C(p_0),\qquad
\mathbb EZ=1,\qquad \mathbb EZ^2\le C(p_0),\qquad
\operatorname{Law}_{Z\,dP}\big((7B+W)/8\big)=\gamma_N.
$$

原稿用连续时间构造得到这些性质。只控制耦合距离无法完成第 65 页的推论，还要保留中间点的分布和换测度时的小概率控制。若暂把此输入作为参数，仍可自己证明第 63 页的半凸估计与第 65 页的支撑矛盾。此时应把结论标为 conditional。

**Heuristic · 备选。** [离散方案](support-lemma.md) 尝试只对支撑论证需要的尾概率作比较，以有限概率和固定维数 CLT 代替这里的随机积分。尚未在 Lean 中验证，不计入已省去的依赖。即使成立，§§13–14 仍然使用连续 Brownian 理论。

## 4. 哪些引用可从外部假设表移除

**Conditional · 按稿内已有论证。** 下列 15 条在证明部分出现。相应证明和基础引理仍要实现。

| 文献 | 页码 | 处理办法 |
|---|---|---|
| McD89 | 29–30 | 逐条反对角线揭示，正文推导指数矩和有界差分界，可与 Azuma 的条件矩工具共用。 |
| Pré73、Har60 | 37–39 | Lemma 3.2 写出一维 Prékopa 积分论证。Harris 正关联从有限乘积推到可数乘积。 |
| vdBK85 | 42–43 | Lemma 3.4 给出有限比特证明和延拓。保留对一列配对事件取并的 (3.14)，仅有单对 BK 界不够。 |
| Föl85、Leh13 | 64–65 | 漂移构造的方法出处。正文给出能量界、变测度与终端推论。随机微积分工具见 RY99。 |
| VC71、Sau72、She72 | 100 | 正文有计数归纳。也可适配 mathlib 的 [Sauer–Shelah](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Combinatorics/SetFamily/Shatter.html)。 |
| Ste72、Cha05 | 138 | 正态分部积分和光滑最大值插值的出处。对平稳剖面的分部积分误差来自 (4.8) 和 (11.1)。 |
| BSS24、Bur56、BCS06、Pim16 | 153、155–158 | 平稳族背景与指数模型方法。正文推导指数权重的局部反演、平稳和伴随关系。此前提仍需 DV26 的指数环境极限。 |

另外 45 条仅在导言或概览出现。TW94 说明归一化。JRAS26a Thm. 2.1 与 GRAS17b Thm. 3.1 在第 5 页给出 (1.1) 的另一条路线，不能替代 (3.2)、(4.3) 和 (4.7)–(4.9)。其余 42 条按首次出现页归列，便于与书目对照。

- 第 4 页有 FV85、HH85、HHF85、KPZ86、KZ87、Cha13、KMHH92、PS00、Spo14、PS02、TS10、Cor12、Ros81、Sep98、Mar04、Ope26、MP03。
- 第 5 页有 GRAS17a、JRAS23、JRAS26b、BDJ99、Joh00、Bar01、GTW01、BS05、BM05、CG06、BSS14、BSS19、Ham20、GH23、BSS23、BSS26、ABR26。
- 第 6 页有 CQR15、MQR21、NQR20、Wu26、ACH24、Zha25、QS23、QS26。

没有单独书目编号但需预算的工具包括分片仿射 Green 公式、有限维高斯正交分解、凸函数导数的 Stieltjes 测度、高斯卷积微分、复参数解析延拓、Gaussian Fourier 积分、全变差在概率核下的收缩及函数空间上 $\sigma$ 有限测度的唯一性。

## 5. Lean 软件依赖和本地复用

**Numerical · 本地源码核对。** 本地 LPP 的原有跟踪文件中没有 Lean 工程。相邻的 AEPLean 在提交 `a75448a` 使用 Lean 4.36.0，Lake 直接依赖 mathlib v4.36.0，清单固定到 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。其六个 Atlas 模块来自 [Atlas 提交 035e1808](https://github.com/Deicyde/atlas-lean/tree/035e1808ca0c8983682b74153a02628d616d77ce/MathlibExt/Probability)，已在该仓库内移植。当前只核对源码，以下行号相对于 `AEPLean/AEPLean/`。

| 文件和入口 | 用途与边界 |
|---|---|
| `Vendor/Atlas/SkorokhodRepresentation.lean:445`，`skorokhod_representation` | Polish 空间的共同实现，可用于第 147、151 页。需要给定 Borel 结构及弱收敛。 |
| `Vendor/Atlas/Donsker.lean:2704`，`donsker_invariance_principle` | 单位区间、独立同分布、均值零、方差一。可用于第 157 页的标准化指数差。 |
| `Wiener.lean:72`、`TwoSidedBrownian.lean:158`，`stationaryBrownianLaw` | 从独立半轴构造方差率 2 的双边过程，匹配 §13。第 2 页与 Prop. 11.2 的标准过程方差率为 1，需要显式缩放。 |
| `Vendor/Atlas/ContinuousPathConvergence.lean:144`、`ProfileWindowConvergence.lean:61` | 紧区间上的过程收敛和实线上的窗口收敛。需另外处理四变量开域的紧集穷竭与限制。 |
| `StationaryAEPJointLimit.lean:134`，`stationaryAEP_joint_limit_of_tasep` | 前提含 `PhysicalGridCDFTransition K`，结论为固定正时刻两条剖面的联合极限。它不提供本稿的指数 LPP 环境耦合，也不提供 DZ25 的共同表示。 |

**Numerical · Barraquand 的代码。** [QSSEPtoKPZ 复用评估](qssep-reuse.md)列出了定理签名、导入规模和剩余证明。Lean 与 mathlib 均为 4.35.0。Doob、Skorokhod 子列表示、等距高斯过程合计 6 个文件、1,621 行，加上停时共 9 个文件、2,970 行。

**Numerical · Palomar 的其他项目。** [首批 10 个候选文件](palomar-probability.md)合计 2,984 行，包括 §3 的弱极限、Birkhoff、Harris、Prékopa–Leindler，§§5–13 的指数矩、鞅差、全变差、高斯分部积分与去截断。另有[可搜索索引](palomar-index.html)。

**Heuristic · 安装建议。** 首先只锁定 Lean、Lake 和 mathlib。从 §3 开始时优先试 FPP-Geodesics 的 WeakLimit，做 §§11–14 时先试 QSSEPtoKPZ 的 Doob。若采用 AEPLean 的 Atlas 整列表示，通常可以省去 QSSEPtoKPZ 的子列版。移植前逐个核对导入、许可证、编译与公理。
