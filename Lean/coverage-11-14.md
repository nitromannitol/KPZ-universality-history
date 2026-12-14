# 第 11–14 节编号结果与 Lean 对照

按 173 页稿件核对八项结果的假设、量词及结论，**未发现缺失的编号结论**。页码包含证明，Lean 名称省略统一前缀 `LPP.`。第 11–13 节关于格点模型的结论沿用权重条件 (B)。引理 13.2 直接讨论连续场。第 14 节两条引理对满足 T1–T4 的任意两个模型成立。定理 14.1 仍以明确列出的文献结果为条件。

| 结果 | 页码 | Lean 声明 | 核对与表述差异 |
|---|---|---|---|
| 命题 11.1 | 131–134 | [`RecoveryBox.proposition11_1`](LPP/RecoveryBox/Proposition.lean#L77) | 已证 (11.1)。同一个非负函数 [`ReportRatio.δ`](LPP/ReportRatio/Mass.lean#L57) 在每个斜率紧区间有界。指标按最小、最大排序，测试的上界及 Lipschitz 常数可任选有效值，误差指数为 $0<ρ<1/4$ 和 $7/16$。 |
| 命题 11.2 | 135–138 | [`BlockMaximum.proposition11_2`](LPP/BlockMaximum/Proposition.lean#L28)、[`TwoSided.grid_law`](LPP/TwoSided/Existence.lean#L42) | 已证 (11.4)，允许全部实偏移且常数一致。对照过程用独立标准正态增量生成，取网格参数 1 即双侧标准布朗运动的整数点联合律，乘以 $\sqrt{D(d)}$。 |
| 命题 12.1 | 140–144 | [`DualRatio.proposition12_1`](LPP/DualRatio/Proposition.lean#L65)、[`DualRatio.scales`](LPP/DualRatio/Proposition.lean#L56) | 已证。第一条给出 $b,f$ 的二阶连续可微性、紧区间二阶导数 Hölder 界及 $b''$、$-f''$ 的正下界和上界。第二条给出 $W_T(d)\asymp T^{2/3}$、$A_T^d\asymp T^{1/3}$，覆盖一切正整数高度。 |
| 定理 13.1 | 144–152 | [`Landscape.theorem13_1`](LPP/Landscape/Tightness.lean#L39)、[`Landscape.LimitProperties`](LPP/Landscape/Equilibrium.lean#L50) | 已证 (1.2) 的局部一致拓扑紧性及任一子列极限的 T1–T4。时间区间可共端点，复合在同一满测事件上对全部时空点成立并达到最大值。T3 含正向均值 $hm^2/4$ 及零漂移转置增量律。T4 逐中心控制失配率。 |
| 引理 13.2 | 147–148 | [`ParabolicBox.lemma_13_2_single`](LPP/ParabolicBox/Single.lean#L72)、[`ParabolicBox.lemma_13_2`](LPP/ParabolicBox/Proposition.lean#L33) | 已证。第一条用 T1 和归一化核的逐点尾界。平移、换元后，第二条用任意时段的逐点尾界与复合律推出单位矩形界，常数与矩形间距无关。 |
| 定理 14.1 | 153–171 | [`Landscape.theorem14_1_local`](LPP/Landscape/LocalTests.lean#L25)、[`Paper.theorem14_1`](LPP/Paper.lean#L45) | 条件性已证。任意连续场满足四项性质即与参照场同律。第一条使用局部函数版 T4，仅需 T3 的两个正向等式。参照场统一按时间在前排列。外部输入见下文。 |
| 引理 14.2 | 161–162 | [`EdgeTests.lemma14_2_local`](LPP/EdgeTests/Local.lean#L67)、[`EdgeTests.lemma14_2`](LPP/EdgeTests/Proposition.lean#L33) | 已证。局部版按稿件取 $r≥2$、副本半径 $r/2$。向量改排为 $((T_1,T_2),Z)$，对所有可测事件的概率差绝对值至多 $C\,\#O\,e^{-cr}$。先比较整场构造，再用失配事件并集转至任意局部副本。 |
| 引理 14.3 | 162–164 | [`ScaledTests.lemma14_3`](LPP/ScaledTests/Finite.lean#L28)、[`Switching.bothTests`](LPP/Switching/Tests.lean#L28) | 已证 (14.4)。任意固定幂界可放大为统一的 $δ^{-m}$。对每个 $N>0$，充分小的 $δ$ 下概率差至多 $δ^N$，对所有时间、初值、区间、有限点集及合格障碍一致。内部半径为 $r/2$，故锚点仍为 $a-2r$。 |

**T3、T4 的等价性已证。** [`Landscape.t3_iff_tests`](LPP/Landscape/BrownianTests.lean#L27) 由 T1、T2 补出局部化、可积性和转置结论。[`StripLaw.localT4_iff`](LPP/StripLaw/Lift.lean#L70) 以独立均匀变量按条件律补全局部函数，保留分组独立性和原失配界。两者合为 [`Landscape.limitProperties_iff_local`](LPP/Landscape/LocalTests.lean#L19)。

**定理 14.1 的条件。** [文献接口](LPP/Paper.lean#L26) 为 DOV22、DV26、DZ25。实际[同律证明](LPP/Landscape/Universality.lean#L37) 使用参照场的定义与界、指数权重 LPP 的窗口极限和有理初值算子刻画，不依赖 GUE 单点结论。
