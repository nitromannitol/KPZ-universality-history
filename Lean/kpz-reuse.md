# cjanjigi/KPZ 与第 13 节的局部紧性

**Proved · 2026-12-13。** 在 LPP 的 Lean 和 mathlib 4.36.0 下，单独编译了 [KPZ 快照 83ea996](https://github.com/cjanjigi/KPZ/tree/83ea99685e3882836ca01efc9af37edb7784da4f) 的四个原始模块。上游固定的是 4.35.0-rc2。四个模块均可直接编译。可数乘积模块的 `ENNReal.tsum_le_tsum` 有一条弃用警告。下表中的九项定理及 [KPZCheck.lean](KPZCheck.lean) 中的五项定理只依赖 `propext`、`Classical.choice`、`Quot.sound`。

| 上游 PathLaws.Convergence 模块 | 通过检查的定理 | 与原稿的关系 |
|---|---|---|
| [CompactBoxPathGluing](https://github.com/cjanjigi/KPZ/blob/83ea99685e3882836ca01efc9af37edb7784da4f/PathLaws/Convergence/CompactBoxPathGluing.lean) | `isClosed_compatible`、`glue_restrict`、`continuous_glue`、`measurable_glue` | 第 146 页，在内点覆盖全域的紧窗口间拼接连续场。已经用于下面的证明。 |
| [IntervalCompactContainment](https://github.com/cjanjigi/KPZ/blob/83ea99685e3882836ca01efc9af37edb7784da4f/PathLaws/Convergence/IntervalCompactContainment.lean) | `isCompact_interval_modulus_set` | 给定统一模连续性时的区间紧性。适用于一维限制。 |
| [CompactHolderTightness](https://github.com/cjanjigi/KPZ/blob/83ea99685e3882836ca01efc9af37edb7784da4f/PathLaws/Convergence/CompactHolderTightness.lean) | `isCompact_holder_set`、`isTightMeasureSet_of_holder_tails` | 第 146 页，紧度量空间上的锚点界及 Hölder 常数尾界足以推出紧性。本项目已由 [uniform](LPP/TightWindow/Uniform.lean) 得到依概率等度连续性。 |
| [CountableBoxJointTightness](https://github.com/cjanjigi/KPZ/blob/83ea99685e3882836ca01efc9af37edb7784da4f/PathLaws/Convergence/CountableBoxJointTightness.lean) | `isTightMeasureSet_countable_pi_of_marginals`、`exists_subseq_tendsto_of_countable_marginals` | 第 147 页，附加可数个截点界时的联合紧性。项目中的 [WeakLimit](LPP/Vendor/FPP/WeakLimit.lean) 也涵盖这一用途。 |

**Proved。** `compact_lift` 直接在本项目时间在前的 `Landscape.Domain` 上工作。各窗口的连续函数限制分别落入给定紧集时，整场落入同一个紧集。证明用重叠处相等这一闭条件截取紧集乘积，再取连续拼接映射的像。窗口之间可以相关。

**Proved。** `local_compact`、`local_containment` 从第 146 页的窗口估计推出每个紧窗口上全序列的统一紧包含。`field_of_windows` 通过可求和的误差分配，把上述紧包含结论接到 [field_tendsto](LPP/Landscape/Identification.lean)。

**Conditional。** `actual_field` 将这一证明用于实际插值场及方差率，使用了 `ConditionB`、内点方向、DOV 输入和各子列极限的 DZ 共同表示。仍需在第 14 节证明表示的适用条件。默认构建中另有[直接使用 Arzelà–Ascoli 的证明](LPP/TightWindow/Proposition.lean)。

**复现。** 取得上面指定的 Git 提交后，在 Lean 工程根目录运行 `./Verify-KPZ.ps1 -KPZ <KPZ仓库路径>`。脚本核对提交和四份源文件，用本项目的 mathlib 构建并检查公理。默认读取 `../../tmp/cjanjigi-KPZ`。未在该提交找到仓库级许可证文件，项目只保留调用上游定理的代码。这个可选检查独立于默认的 [全库检查](Verify-Lean.ps1)。

**范围。** [上游的 DOV 说明](https://github.com/cjanjigi/KPZ/blob/83ea99685e3882836ca01efc9af37edb7784da4f/docs/directed-landscape.md)仍列出 Airy 边缘和 Airy sheet 的识别问题。其相邻二进制切片唯一性要求切片律已经匹配。这里只核查了列出的声明，DOV、DV、DZ 三组外部输入的范围保持不变。
