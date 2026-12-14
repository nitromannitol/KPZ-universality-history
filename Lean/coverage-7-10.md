# 第 7–10 节编号结果对照

页码按 173 页稿的正文页码，含证明所在页。下列名称均省略前缀 `LPP.`。逐项核对了定理的量词、事件定义及结论，13 条编号结果均有对应证明。表中区分原入口与保留参数的补充版。

| 编号 | 页码 | Lean 声明 | 结论与版本差异 |
| --- | --- | --- | --- |
| 命题 7.1 | 88–91 | [`Layer.upper_variable`](LPP/Layer/UpperVariable.lean)、[`Layer.prescribed`](LPP/Layer/Prescribed.lean)、[`Layer.uniform_pairs`](LPP/Layer/Uniform.lean)、[`Layer.fixed_variable`](LPP/Layer/Fixed.lean)、[`Layer.confinement`](LPP/Layer/Confinement.lean) | (7.1) 同时覆盖所有正长度子段及任一端点，乘子有指数尾。(7.2) 分别给通信、统一核界、两端空间模、指定点对和固定半径版本。约束涵盖所有测地线及高分路径。 |
| 引理 7.2 | 91–94 | [`Priced.density_bounds`](LPP/Priced/Density.lean)、[`Priced.half_conditional`](LPP/Priced/Strip.lean)、[`Priced.oscillation_windows`](LPP/Priced/Oscillation.lean)、[`Priced.condExp_hit`](LPP/Priced/Conditional.lean) | 用 [`BlockDensity.regular_of_memLp`](LPP/BlockDensity/Regular.lean) 接入 $k$ 的条件。密度上界对所有合格 $T$ 成立，正下界在大 $T$ 时对指定区间几乎处处成立。(7.6)、(7.7) 固定价格后统一成立，覆盖未列站点。独立随机价格按 [`Priced.independent_test`](LPP/Priced/Independent.lean) 条件化。 |
| 推论 7.3 | 94–95 | [`LocalKernel.corollary_7_3`](LPP/LocalKernel/Corollary.lean) | (7.9) 用条件期望表达。允许依外部权重选列表与价格，只要求有一条最优路径处于内管。 |
| 引理 7.4 | 95–96 | [`Rectangles.family_le_count`](LPP/Rectangles/Proposition.lean)、[`Rectangles.count_variable`](LPP/Rectangles/Proposition.lean)、[`Ancestors.count_tail`](LPP/Ancestors/Estimate.lean) | (i)(ii) 由同一计数支配，允许混合选取任一类路径。(iii) 对窗口内任意有限站点集给整数阈值尾界，取全窗口即可。平稳场由 [`Record.sample_laws`](LPP/Record/Sample.lean) 给出。 |
| 引理 7.5 | 97–98 | [`Deficit.lemma_7_5`](LPP/Deficit/Clip.lean)、[`Deficit.lemma_7_5_stations`](LPP/Deficit/Clip.lean) | 移动坐标和站点坐标两版均给截断最大值的负均值与绝对值指数矩 (7.14)，包括无可达点对。 |
| 引理 7.6 | 98–99 | [`Alternation.lemma_7_6`](LPP/Alternation/Proposition.lean)、[`Alternation.lemma_7_6_of_spatial`](LPP/SelectedScales/Alternation.lean) | 原入口选取一个空间指数。补充版对任意满足 (7.2) 的正空间指数 $θ$ 及任意整数 $p_*>2/θ$ 成立，只需固定窗口的空间误差概率可任意小。切点列表以有最小间距的有限集表达。 |
| 引理 7.7 | 99–100 | [`Approximation.lemma_7_7`](LPP/Separation/Independent.lean)、[`CloseLists.closeHit`](LPP/CloseLists/Basic.lean) | 两独立阵列，第一条近优，第二条高分。给定任意误差概率，统一选取高度门槛、近优容差和接近容差，等价于原文联合极限。 |
| 引理 7.8 | 100–102 | [`Separation.lemma_7_8`](LPP/Separation/Proposition.lean) | 同一组门槛同时控制两独立阵列的高分路径，以及同阵列两条顶点不交的高分路径。 |
| 推论 7.9 | 102 | [`Tubes.corollary_7_9`](LPP/Tubes/Corollary.lean)、[`Tubes.Captured`](LPP/Tubes/Grid.lean) | 确定性列表由 $m$ 个时间段和有限中心集的有序对生成。两管不交且位于扩大窗口内，两条测地线在对应区间全程距各自管中心不超过 $r/2$。 |
| 引理 8.1 | 103–105 | [`Reward.lemma_8_1`](LPP/Reward/Proposition.lean)、[`Reward.lemma_8_1_of_short`](LPP/SelectedScales/Reward.lean)、[`Reward.Tested`](LPP/Reward/Tested.lean) | 含 (8.4) 的时长界、(8.5)–(8.7) 及两组外部数据共用同一次重采样时同时成功的正概率。令中心重合得到单管，令外部数据相同得到单次实验。补充版适用于任一合格奖励高度。 |
| 命题 8.2 | 105–109 | [`RouteScale.proposition_8_2`](LPP/RouteScale/Final.lean)、[`RouteScale.proposition_8_2_of_short`](LPP/SelectedScales/Final.lean)、[`RouteScale.connection_ii`](LPP/RouteScale/Final.lean) | [`Targets.Frame.S`](LPP/Targets/Frame.lean) 同时约束全部奖励段和连接段，包括 (8.8)、核一致、核绝对值界及跨侧或离管的严格损失。外部检验不依赖价格及目标集，得 $S$ 与差值落入 $U$ 的联合条件概率下界 $c\,\mathrm{Leb}(U)$。补充版允许任选两个合格高度，明确连接数与奖励时长。 |
| 引理 9.1 | 110–113 | [`Deviation.lemma_9_1`](LPP/Deviation/Lemma.lean)、[`Deviation.Simultaneous`](LPP/Deviation/Three.lean) | 同一事件控制龄限内的全部相遇及成功源，每处三段共用至多 $εN$ 个例外索引。例外事件的普通概率和限龄位移质量均为 $O(n^{-D})$。允许 $K≥1$、$k≥n$，$γ$ 的上界由 [`Contact.sublinear`](LPP/Contact/Unique.lean) 给出。 |
| 引理 10.1 | 115–131 | [`OverlapLemma.lemma10_1`](LPP/OverlapLemma/Proposition.lean)、[`OverlapLemma.Selected`](LPP/OverlapLemma/Basic.lean)、[`OrderedTests.selected_tests`](LPP/OrderedTests/Selected.lean) | 主带常数先于 $ζ$ 选定。(i) [`Passing.Most`](LPP/Passing/Spec.lean) 给出可测检验，拒绝带旗标的报告。通过即有密度下界，两测度下超额失败的误差均为 $O(n^{-10})$。(ii) 全局旗标和高密度事件分别估计，后者见 [`ReportMartingale.highDensity`](LPP/ReportMartingale/Formula.lean)，取 $C_a=2U$ 后合并，误差具有多项式衰减。(iii) [`Passing.Shared`](LPP/Passing/Spec.lean) 允许终端间距不同，跳过固定层数后两条件分布支配同一个正质量测度，条件核见 [`ReportCoupling.step_graph`](LPP/ReportCoupling/Conditional.lean)。 |

**尺度的量词**

 [`Alternation.spatialExponent_exists`](LPP/SelectedScales/Alternation.lean) 给出 7.6 所需指数。[`SelectedScales.Short`](LPP/SelectedScales/Short.lean) 同时保留 (6.24) 的记录索引、高度上下界及宽高比。[`SelectedScales.exists_short`](LPP/SelectedScales/Short.lean) 证明此类选择存在。下界系数在代码中取 $1/2$，任意固定正系数可由 [`SelectedScales.short_of_bounds`](LPP/SelectedScales/Short.lean) 在大尺度下将幂指数增加一后接入。8.2 的补充版中 $H$ 决定 $N=\lfloor T/H\rfloor$，$H'$ 决定 $τ=H'\lceil F_0 A/A_{H'}\rceil$。两高度均在统一概率常数和高度门槛确定后选取。
