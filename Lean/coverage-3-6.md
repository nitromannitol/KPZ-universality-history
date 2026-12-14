# 第 3–6 节编号结果与 Lean 对照

核对 173 页稿件的 21 个引理和命题。按结论、量词和依赖逐项对照，**未发现缺失的编号结论**。页码包含证明，表中名称省略统一前缀 `LPP.`。个别结果拆成数个定理，各条可分别取所需常数。

沿用稿件约定，权重满足 (B)，标号在均值以上的紧区间。第 74 页记录参数为 $0<α<1/3$、$B≥1$。部分 Lean 结果放宽到 $α<1$ 或只要求 $α>0$。第 29 页 (3.1) 允许使用尾概率与矩界中的任一项，6.2 和 6.3 使用尾概率形式。

| 结果 | 页码 | Lean 声明 | 核对与表述差异 |
|---|---|---|---|
| 引理 3.1 | 31–36 | [`Stationary.lemma_3_1`](LPP/Stationary/Existence.lean#L61) | 同一联合律下给出平移不变、可加、恢复、均值、(3.2) 和全部恢复路径的聚点方向。取 $p_1=p$ 即单标号情形。 |
| 引理 3.2 | 37–38 | [`LowerTail.affineMax_cdf_logConcave_of_conditionB`](LPP/LowerTail/ConditionB.lean#L40)、[`LowerTail.affineMax_cdf_logConcave_of_exponential`](LPP/LowerTail/Exponential.lean#L85)、[`LowerTail.endpoint_bounds`](LPP/LowerTail/Bounds.lean#L50)、[`LowerTail.free_estimates`](LPP/LowerTail/FreeScore.lean#L59)、[`LowerTail.endpoint_cost_bound`](LPP/LowerTail/FreeScore.lean#L69) | 两类对数凹性均有，指数率可因坐标而异。(3.5) 的左尾用闭事件，覆盖原稿严格不等式。(3.6) 常数取 4。 |
| 命题 3.3 | 38–42 | [`LowerTail.scale_bounds`](LPP/LowerTail/ScaleBounds.lean#L44)、[`LowerTail.escape_bound`](LPP/LowerTail/Escape.lean#L81)、[`Stationary.lemma_3_1`](LPP/Stationary/Existence.lean#L61)、[`LowerTail.minCost_add`](LPP/LowerTail/ScalesAdd.lean#L71)、[`LowerTail.freeAbsMean_add`](LPP/LowerTail/ScalesAdd.lean#L142)、[`LowerTail.costScale_mul`](LPP/LowerTail/ScalesAdd.lean#L173)、[`LowerTail.widthAt_double`](LPP/LowerTail/Double.lean#L141) | 依次给出 (3.7)、(3.8)、(3.9)、(3.10) 三项、(3.11)。(3.9) 已并入构造平稳场的最后一项。 |
| 引理 3.4 | 42–43 | [`Disjoint.box_pair_list_le`](LPP/Disjoint/Box.lean#L95)、[`Disjoint.multiBox_le_prod`](LPP/Disjoint/Box.lean#L83)、[`Disjoint.RowTest.pair_union_le`](LPP/Disjoint/PathsComparison.lean#L25)、[`Disjoint.RowTest.list_le`](LPP/Disjoint/PathsComparison.lean#L53) | (3.14) 及有限列表乘积界适用于任意比特偏置。路径版使用两端在内的顶点见证，允许可数多条候选路径。 |
| 命题 3.5 | 43–48 | [`Tube.contact_estimates`](LPP/Tube/Comparison.lean#L51)、[`Tube.band_bound`](LPP/Tube/Comparison.lean#L22) | (3.15)、(3.17) 共用常数，(3.16) 单列。偏离事件以存在一片路径及其一个访问点越过严格阈值表示，等价于原稿的上确界事件。 |
| 命题 4.1 | 48–52 | [`Directional.scale_estimates`](LPP/Directional/Scale.lean#L74)、[`Directional.sublevel_estimates`](LPP/Directional/CostShape.lean#L19)、[`Directional.cross_regular`](LPP/Directional/CostShape.lean#L24)、[`Directional.simplex_regular`](LPP/Directional/CostShape.lean#L37)、[`Directional.directional_field`](LPP/Directional/Proposition.lean#L47) | (4.1)、(4.2)、两截面导数局部 $1/2$-Hölder、(1.1) 和 (4.3) 均有。逐标号在一个满测事件覆盖全部接触方向。最大矩界允许任意起点。 |
| 命题 4.2 | 53–59 | [`Profile.Realization.variance_recurrence`](LPP/Profile/LinearLimit.lean#L69)、[`Profile.Realization.tail_and_lift`](LPP/Profile/LinearLimit.lean#L78)、[`Profile.Realization.translation_identity`](LPP/Profile/Proposition.lean#L56)、[`Profile.uniform_realizations`](LPP/Profile/LawUnique.lean#L40) | (4.7)、年龄尾与 (4.9)、(4.8) 分开陈述。测试按有限指标求和，重复站点按链式法则重复计入。统一实现保持原律，消除了对所选矩常数的依赖。 |
| 引理 5.1 | 63–65 | [`Support.lemma_5_1`](LPP/Support/Lemma.lean#L40) | 维度和有限非空仿射族均可变。结论同时给出支撑无上界及每条开右射线概率正。 |
| 命题 5.2 | 65–70 | [`Growth.proposition_5_2`](LPP/Growth/Proposition.lean#L16) | (5.4) 的两侧和最小值都在同一陈述中，$0<η<1$、$1/2<β<1$。 |
| 引理 6.1 | 71 | [`Slab.nearby_labels`](LPP/Slab/Nearby.lean#L19)、[`Slab.Λ_nearby`](LPP/Slab/NearbyLambda.lean#L18) | (6.4) 双向比较与任意实数 $r≥1$ 的跨标号估计均有。 |
| 引理 6.2 | 71–73 | [`Slab.lemma_6_2`](LPP/Slab/Row.lean#L22)、[`Slab.row_family`](LPP/Slab/Row.lean#L36) | (6.5) 取绝对值项加双侧最大负增量。后一定理把恢复律和最大矩假设一并构造出来。 |
| 引理 6.3 | 73–74 | [`Slab.entrance_tail`](LPP/Slab/EntranceTail.lean#L23)、[`Slab.layer_ratio_tail`](LPP/Slab/Layer.lean#L82) | (6.6) 直接控制两项之和，坏事件允许存在任一恢复路径和任一首次入口及以前的点。(6.7) 单列。两项所需场由命题 4.1 提供。 |
| 引理 6.4 | 74–76 | [`Slab.low_at_record`](LPP/Slab/LowRecord.lean#L36)、[`Slab.lemma_6_4`](LPP/Slab/LowRecord.lean#L73) | (6.9) 平移版从任意格点开始，检验全部终点。自由最大值版从零开始。闭整数区间 $[0,N]$ 含 $N+1$ 个起点。 |
| 引理 6.5 | 76–77 | [`Slab.lemma_6_5`](LPP/Slab/Mean.lean#L47) | (6.10) 对非负实数，(6.11) 对非负整数，两者使用同一高度门槛。 |
| 引理 6.6 | 78–79 | [`Slab.lemma_6_6`](LPP/Slab/High.lean#L25) | (6.14) 用 $H≤2m$ 表示下限。管道版同时约束所有合格起点和位移，包含访问点限制、递增性和管内坐标生成的可测性。 |
| 命题 6.7 | 79–82 | [`Record.proposition_6_7_uniform`](LPP/Record/Proposition.lean#L29)、[`Record.growth_of_width_power`](LPP/Record/Growth.lean#L41)、[`Record.multiple_growth`](LPP/Record/Proposition.lean#L21) | (6.15) 覆盖任意 $T≥H$，含小记录及非整数倍。后两条配合可显式沿用 (5.4) 的 $β$，得 $η_0=1/(1+2β)$。 |
| 引理 6.8 | 82–83 | [`Frequency.ratio_bounds_of_width_power`](LPP/Frequency/Ratio.lean#L21)、[`Frequency.ratio_bounds`](LPP/Frequency/Ratio.lean#L52)、[`Frequency.gap_log`](LPP/Frequency/Gap.lean#L56)、[`Frequency.count_records`](LPP/Frequency/Count.lean#L56) | (6.18) 两个比值、对数间距及 (6.19) 均有。记录含并列最大值，计数上下界用上取整和下取整。 |
| 引理 6.9 | 83–84 | [`Frequency.record_height_power`](LPP/Frequency/Power.lean#L19)、[`Frequency.record_count`](LPP/Frequency/RecordCount.lean#L38) | (6.20) 同时给上下界。(6.21) 在二进高度和闭指标区间上计数，指数为 $α/2$。 |
| 引理 6.10 | 84 | [`Contact.sublinear`](LPP/Contact/Unique.lean#L24)、[`Contact.contacts_eq`](LPP/Contact/Unique.lean#L46)、[`Contact.ρ_holder`](LPP/Contact/Unique.lean#L53)、[`Contact.strictAntiOn_ρ`](LPP/Contact/Velocity.lean#L29)、[`Contact.strictConcaveOn_crossSection`](LPP/Contact/Strict.lean#L40)、[`Contact.strictConcaveOn_simplex`](LPP/Contact/Strict.lean#L57)、[`Contact.plane_identities`](LPP/Contact/Intercept.lean#L46) | (6.22) 的同一指数、接触唯一性、局部 Hölder、严格递减、两截面的严格凹性与 (6.23) 均有。 |
| 引理 6.11 | 85 | [`Frequency.select_height`](LPP/Frequency/Selection.lean#L21)、[`Frequency.long_cost`](LPP/Frequency/LongCost.lean#L21) | (6.24) 可取高度门槛 $2L^{P_0}$ 及下界 $H/(2L^{P_0})$。(6.25) 适用所有记录。 |
| 引理 6.12 | 85–87 | [`Nearby.lemma_6_12`](LPP/Nearby/Lemma.lean#L24) | 一个标号序列同时给记录、尺度可比、(6.27) 和 (6.28)。代码覆盖所有记录，允许从 $l=0$ 开始，直接限制到 $l≥1$。 |

## 便于复核的中间公式

- 第 41 页 (3.12)、(3.13) 对应 [`LowerTail.displacement_estimates`](LPP/LowerTail/ShortK.lean#L118)、[`LowerTail.integer_median_cross`](LPP/LowerTail/MedianCross.lean#L190)。
- 第 59–63 页 (5.1)、(5.2)、(5.3) 对应 [`Density.two_site_lower`](LPP/Density/Comparison.lean#L70)、[`Density.width_scale_bounds`](LPP/Density/Scales.lean#L20)、[`Density.local_comparison`](LPP/Density/Comparison.lean#L58)。
- 第 70–71 页 (6.1)、(6.2) 两组、(6.3) 对应 [`Slab.height_bounds`](LPP/Slab/ScaleHeight.lean#L22)、[`Slab.Λ_ratio`](LPP/Slab/Scale.lean#L37)、[`Slab.Λ_bounds`](LPP/Slab/ScaleBounds.lean#L37)、[`Slab.Λ_width`](LPP/Slab/Scale.lean#L44)。
- 第 82、85 页 (6.16)、(6.17) 两项、(6.26) 对应 [`Frequency.scale_ratios`](LPP/Frequency/ScaleRatios.lean#L33)、[`Frequency.records`](LPP/Frequency/IndexBasic.lean#L43)、[`Frequency.gap`](LPP/Frequency/IndexBasic.lean#L63)、[`Nearby.mass_bounds`](LPP/Nearby/UpperMass.lean#L23)。

## 核验范围

本次通过 Lean 4.36 直接导入对应模块，对上面 71 个不同声明逐一执行 `#print axioms`。全部解析成功，列出的依赖均为 `propext`、`Classical.choice`、`Quot.sound`。检查基于当前工作区的编译产物。表中结论与稿件的对应关系由代理逐项核对，未逐句核验所有未编号的中间论证。
