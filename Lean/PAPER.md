# 173 页稿 Lean 形式化工作总结

2026-12-14 · [原稿](../work/zongrui/LPP%20paper%20version%20173pgs.pdf) · [逐项进度](STATUS.md) · [文献输入核对](external-audit.md) · [上次暂停记录](PAUSE-2026-12-13.md)

**Conditional · 主定理已在指定的三组文献前提下通过 Lean 检查。** [`LPP.Paper.theorem1_1`](LPP/Paper.lean) 以一个实数上的概率测度为参数，假定稿件的权重条件 (B) 和 DOV22、DV26、DZ25。它同时给出按第 2–3 页定义的 Airy sheet、directed landscape 和 GUE Tracy–Widom 律，以及[第 3 页的全部主结论](LPP/Landscape/Actual.lean)。[`Paper.universal`](LPP/PaperExamples.lean) 可以先选定这三个极限律，再任选权重分布与方向。

**Proved · 相比上次暂停，主要缺口已经补齐。** 第 159–168 页的局部比较已推出[一致的单步替换误差 $o(\delta)$](LPP/ScaledTests/Proposition.lean)。[参照场的联合反转](LPP/ExpJoint/Proposition.lean)来自指数模型。两项结果接入[望远镜求和](LPP/Replacement/Proposition.lean)和[联合律比较](LPP/Cylinder/Proposition.lean)，从而可对所有有限有理初值应用 DZ 的刻画。最终定理无需调用者再提供紧性、子列识别、布朗比较或局部替换估计。

## 读主证明

| 入口 | 已核对的内容 |
|---|---|
| [条件 (B)](LPP/Model/Weights.lean)和[实例](LPP/PaperExamples.lean) | 支撑为 $[0,1]$，CDF 对数凹，存在 $L^{1+\eta}$ 密度。独立同分布权重取在整张格点阵列上。均匀分布、$F(x)=x^a$（$0<a<1$）及左右半区密度为 $3/2,1/2$ 的例子都已验证。 |
| [形状](LPP/DualRatio/Proposition.lean)和[方向极限](LPP/Landscape/ActualBusemann.lean) | $f$ 在开区间内二次连续可微，$-f''$ 在每个内部紧区间有正下界且局部 Hölder 连续。对每个固定 $v$，在同一满测事件上同时覆盖所有起点对和该方向的全部终点序列。该事件可随 $v$ 改变。 |
| [方差率](LPP/ProfileRate/Proposition.lean)和[尺度](LPP/Landscape/Scales.lean) | $d=f'(v)$，$\lambda=-f''(v)$。反对角增量的方差除以长度收敛到有限的 $D(d)>d^2$。$\beta=(2D/\lambda^2)^{1/3}$，$\alpha=(D^2/(2\lambda))^{1/3}$。 |
| [Theorem 13.1](LPP/Landscape/Tightness.lean) | 仅用 (B) 和内部方向，证明[原四个指标的多线性插值场](LPP/Landscape/Interpolation.lean)紧，任一子列极限均满足 T1–T4。[紧集上的全部插值顶点最终可达](LPP/Landscape/GridOrder.lean)。 |
| [Theorem 14.1](LPP/Landscape/Universality.lean)和[局部条件版](LPP/PaperLimits.lean) | 以三篇文献为条件，T1–T4 识别整场律。[T3 的两个正向等式](LPP/Landscape/BrownianTests.lean)及[局部函数版 T4](LPP/StripLaw/Lift.lean)足够。该识别步骤不需要 GUE 单点结论。 |
| [Theorem 1.1](LPP/Paper.lean)和[对角线推论](LPP/Landscape/ActualDiagonal.lean) | 场律在局部一致拓扑中全序列收敛。在 $v=1/2$ 取 $N=2n$，中心为 $2nf(1/2)$，分母为 $\alpha(2n)^{1/3}$。 |

## 编号结果索引

**Numerical · 共 43 项。** 按 173 页稿中独立陈述的定理、命题、引理及推论计数，重复引用不重计。索引中的一项有时由数个 Lean 定理共同给出。

| 范围 | 项数 | 对照表 |
|---|---:|---|
| §§1–2 | 1 | [Theorem 1.1](LPP/Paper.lean) 与上表。另见[归一化变换](LPP/AffineWeights/Proposition.lean)、[增长常数](LPP/Landscape/Growth.lean)、[第 5 页矩估计](LPP/Landscape/BusemannMoments.lean)和[第 8 页二次损失](LPP/Landscape/DeficitQuadratic.lean)。 |
| §§3–6 | 21 | [平稳增量、方向极限、方差递推和记录高度](coverage-3-6.md) |
| §§7–10 | 13 | [路径、定价、分离点和条件律重叠](coverage-7-10.md) |
| §§11–14 | 8 | [布朗比较、曲率、紧性和极限识别](coverage-11-14.md) |

**Proved · 与原稿的差异。** 第 88 页换坐标由定义给出 $i-\rho(s-i)=(1+\rho)(Wx+c_*)$，原式的常数项少乘了 $1+\rho$。Lean 使用[由定义证明的等式](LPP/Layer/Geometry.lean)。第 63–65 页 [Lemma 5.1](LPP/Support/Lemma.lean) 以热方程比较证明相同的支撑结论。第 7、8 节已另给[任一合格空间指数](LPP/SelectedScales/Alternation.lean)及[任一合格记录选择](LPP/SelectedScales/Final.lean)的版本。

覆盖范围是原稿的数学结论及其证明依赖。历史介绍、证明提纲中的重复论证、引述的背景定理和参考文献未逐句转写。我和并行代理逐项比对了编号、量词及相应的 Lean 陈述。该对照尚未经过独立同行评审。

## 三组文献输入

**Conditional · 均为显式参数。** [具体定义](LPP/Paper.lean)和[文献版本、页码及换算](external-audit.md)可交叉查看。

- **DOV22** 给出[布朗最后通过时间所定义的 Airy sheet 极限](LPP/AiryNormalization/Proposition.lean)、参照场的存在唯一性、对称性和尾界。
- **DV26** 给出[指数模型的窗口耦合](LPP/DVWindow/Equivalence.lean)和参照场的单点律。DV 的定理使用标准 GUE Tracy–Widom 律这个名称。这里按原稿第 3 页展开为[矩阵最大特征值的边缘极限](LPP/GUENormalization/Proposition.lean)。该认同随 DV 输入保留。
- **DZ25** 给出[有理时刻算子的共同表示](LPP/Landscape/Characterization.lean)。适用条件和从有理点恢复连续场的推导已经形式化。

没有将这三篇文献的证明纳入工程。没有另设独立的 TW94 或有限维最大特征值同律假设。

## 复现和本地状态

在本目录用 Lean 4.36.0 执行以下命令。新环境可附加 `-Cache` 获取已固定版本的 mathlib 编译缓存。

```powershell
.\Verify-Lean.ps1 -Replay
```

- **Numerical**　[总入口](LPP.lean)覆盖 2,391 个本地模块、201,369 行，以及 [8 个移植模块](LPP/Vendor/README.md)、2,166 行。合计 203,535 行，含注释和空行，不计入口与审计脚本。
- **Numerical**　[公理审计](Audit.lean)连同入口共检查 2,400 个模块、22,947 个声明，其中 18,342 个定理条目，含自动生成的条目。只允许 `propext`、`Classical.choice`、`Quot.sound`。没有 `sorry`、`admit` 或自定义公理。脚本同时打印主定理及文献假设的定义，可直接审查仍保留的条件。
- **Numerical**　[内核复核](Replay.lean)通过 2,400 个模块中的 22,912 个声明。Lean 在这一步排除 32 个 `_unsafe_rec` 和 3 个 `ctorIdx._impl`，均为编译器生成的运行时实现。验证日志仅在本地保留，可用上面的命令复现检查。
- **复用**　默认构建含 FPP-Geodesics、kls-lean 和 rhone-theory 的移植代码。AEPLean 用于本地对照。[cjanjigi/KPZ](kpz-reuse.md) 的四个模块已单独验证，可用于第 13 节紧窗口拼接，默认构建无需该仓库。
- **工程文件**　源码、[依赖版本](lake-manifest.json)、[验证脚本](Verify-Lean.ps1)和文档均在仓库的 `Lean/` 目录内。编译产物、缓存和本地备份不随仓库分发。
