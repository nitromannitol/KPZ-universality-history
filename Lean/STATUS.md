# Lean 验证进度

**Conditional · 2026-12-14。** [173 页原稿](../work/zongrui/LPP%20paper%20version%20173pgs.pdf)第 3 页的 [Theorem 1.1](LPP/Paper.lean) 已通过编译和全库公理检查。给定权重条件 (B) 后，证明只留下 DOV22、DV26、DZ25 三组文献输入。[主结论的定义](LPP/Landscape/Actual.lean)列出形状、方向极限、方差、整场和对角线的量词。[证明链](LPP/Landscape/Universality.lean)从实际格点场出发，使用 [Theorem 13.1](LPP/Landscape/Tightness.lean) 和第 14 节的识别定理。各项数学陈述与原稿的对应另外核对，Lean 检查本身只验证形式语句。

[工作总结和全稿索引](PAPER.md) · [第 3–6 节](coverage-3-6.md) · [第 7–10 节](coverage-7-10.md) · [第 11–14 节](coverage-11-14.md)

表中 **Proved** 表示所列命题的 Lean 推导成立。涉及参照模型时须给定相应的文献输入。**Conditional** 标明最终主张所依赖的外部文献。

## 已验证的结果

| 原稿 | 状态 | 证明和边界 |
|---|---|---|
| pp. 1–3 | Proved | [权重条件](LPP/Model/Weights.lean)给出支撑、CDF 对数凹、密度可积性、无限乘积及平移不变性。[均匀分布](LPP/Model/Uniform.lean)是满足 (B) 的实例。 |
| pp. 1–4 | Proved | [幂分布](LPP/Model/Power.lean)与[分段常数密度](LPP/Model/Step.lean)满足 (B)。[统一应用](LPP/PaperExamples.lean)先选极限律，再选权重。[正仿射变换](LPP/AffineWeights/Proposition.lean)下，方差率、两个尺度和有限尺度的场律按第 3 页变换。[第 4 页的增长速率与两个尺度恒等式](LPP/Landscape/Growth.lean)也已导出。 |
| pp. 3、5 | Proved | [紧集上全部插值角点最终可达](LPP/Landscape/GridOrder.lean)。[原乘积测度下的 Busemann 高阶矩](LPP/Landscape/BusemannMoments.lean)允许紧方向区间中的任一方向及任一版本，常数在区间上一致。 |
| pp. 2、8 | Proved | [两个例子的 CDF 在非负半轴上凹](LPP/Model/ConcaveExamples.lean)。[行坐标的二次损失界](LPP/Landscape/DeficitQuadratic.lean)由 Proposition 12.1 给出，在紧标号区间上一致。 |
| pp. 2–3 | Proved | [Brownian LPP 最大值](LPP/AiryNormalization/Maximum.lean)、[紧集上的端点顺序和缩放](LPP/AiryNormalization/Scaling.lean)、[独立性与线序反转](LPP/AiryNormalization/Proposition.lean)。GUE 部分有 [Hermitian 矩阵密度](LPP/GUENormalization/Matrix.lean)和[最大特征值、边缘律及极限唯一性](LPP/GUENormalization/Proposition.lean)。极限存在和单点律识别的文献边界见下文。 |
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
| pp. 52–55 | Proved | [反向坐标与剖面更新](LPP/Profile/Basic.lean)、[平稳性](LPP/Profile/Stationary.lean)、[钉住剖面与未来权重独立](LPP/Profile/Independence.lean)及[独立更新保持剖面律](LPP/Profile/Law.lean)在给定方向极限下成立。另有[最优祖先的单调性与有限锥](LPP/Profile/Ancestor.lean)、[降低竞争输入保留祖先](LPP/Profile/AncestorMax.lean)和[核的随机正方形表示](LPP/Profile/Kernel.lean)。 |
| pp. 52–56 | Proved | 对任意内点方向，[平稳实现](LPP/Profile/Realization.lean)将原始 Busemann 增量接到 $V$，并给出所有格点对的二阶矩和线性方差上界。[两点测度](LPP/Profile/TwoSiteIntegral.lean)、[两种祖先的行列式](LPP/Profile/AncestorCurl.lean)、[Green 公式](LPP/Profile/GreenMotion.lean)和[端点平均](LPP/Profile/EndpointAverage.lean)给出[逐层等式、有限层望远镜求和及正抬升界](LPP/Profile/FiniteTranslation.lean)。 |
| pp. 56–57 | Proved | [共同权重上的三个斜率](LPP/Profile/Common.lean)、[剖面及到达值的联合尾界](LPP/Profile/JointGood.lean)、[最优起点分离](LPP/Profile/Separation.lean)及[换尾夹逼](LPP/Profile/Middle.lean)给出[所有中间输入的统一梯度误差界](LPP/Profile/Gradient.lean)。每条边有共同可测上界，$L^2$ 范数至多为 $C n^{-1/36}$，包括仿射输入。 |
| pp. 57–59 | Proved | [输出位移均值](LPP/Profile/Translation.lean)、[平移变差与测试冻结误差](LPP/Profile/OscillationFreeze.lean)、[线性测试空间平均](LPP/Profile/AverageTk.lean)和[位移平移误差](LPP/Profile/AverageTkDisplacement.lean)。 |
| pp. 60–62 | Proved | [三角换元](LPP/Density/Triangular.lean)、[两点抬升的密度](LPP/Density/HeightBoosted.lean)、[短路径计数](LPP/Density/PathCount.lean)、[体积损失](LPP/Density/PerturbVolume.lean)和[保留事件上的逐点密度比较](LPP/Density/PerturbWeights.lean)。体积界只计入移动坐标。 |
| pp. 59–63 | Proved | [局部比较 (5.3) 和两点质量下界 (5.1)](LPP/Density/Comparison.lean)已接到[平稳场上的祖先事件](LPP/Density/ConeMarked.lean)，取 $c_0=1$、$c=1/2$。由[方差与一阶绝对矩下界](LPP/Density/Consequences.lean)、[平稳增量分解](LPP/Density/Split.lean)、[宽度下界推导](LPP/Density/ScaleLower.lean)得到[紧标签区间一致的双边估计 (5.2)](LPP/Density/Scales.lean)。 |
| pp. 53、56–59 | Proved | [Proposition 4.2](LPP/Profile/Proposition.lean) 的 [方差递推 (4.7)、年龄尾界、正抬升 (4.9)](LPP/Profile/LinearLimit.lean) 和 [平移恒等式 (4.8)](LPP/Profile/Proposition.lean) 已证。紧斜率区间可共用常数，尾界取 $\gamma=1/288$。[一般测试的远层极限](LPP/Profile/GeneralLimit.lean)用仿射锥的独立性和[平移平均](LPP/Profile/StationaryAverage.lean)，允许有限支撑的 Lipschitz 测试。公式 (4.8) 仍按原稿要求连续可微、偏导有界以及加常数不变。 |
| pp. 63–65 | Proved | [Lemma 5.1](LPP/Support/Lemma.lean)证明仿射函数最大值的非退化弱极限支撑向上无界。保留[高斯分位数变换](LPP/Support/QuantileGaussian.lean)，用[一维热方程比较](LPP/Support/Scalar.lean)、[乘积测度上的推广](LPP/Support/Tensor.lean)和[尾概率传递](LPP/Support/TailProbability.lean)替代原文的布朗运动耦合。[原耦合的能量估计](LPP/Support/Energy.lean)仍带条件，主证明不依赖它。 |
| pp. 65–67 | Proved | [分块反证](LPP/Growth/NoCollapse.lean)和[接入估计 (5.5)](LPP/Growth/Connect.lean)用于[排除两种常数极限](LPP/Growth/Incompatible.lean)，得到 (5.4) 中的[高度幂律](LPP/Growth/Height.lean)。 |
| pp. 68–70 | Proved | [式 (5.6)](LPP/Growth/FlatShape.lean)、[换标后的接入宽度](LPP/Growth/Reach.lean)、[管内独立平移](LPP/Growth/Boost.lean)及[支撑引理推论](LPP/Growth/FreeLimit.lean)给出[宽度幂律](LPP/Growth/Width.lean)。[Proposition 5.2](LPP/Growth/Proposition.lean)同时给出 (5.4) 的四个界。 |
| pp. 70–71 | Proved | [首次达到给定宽度的高度及 (6.1)–(6.3)](LPP/Slab/Scale.lean)、[相邻标签的尺度比较 (6.4)](LPP/Slab/Nearby.lean)和 [Lemma 6.1 的 Λ 比较](LPP/Slab/NearbyLambda.lean)。 |
| pp. 71–73 | Proved | [Lemma 6.2](LPP/Slab/Row.lean)给出式 (6.5) 的行最大值尾界。[两行比较](LPP/Slab/Rows.lean)后以 [3ʲ 加权的类概率上确界](LPP/Slab/Iteration.lean)控制全部后续跳转。 |
| pp. 73–74 | Proved | [Lemma 6.3 的 (6.6)](LPP/Slab/EntranceTail.lean)同时覆盖所有恢复路径，包括首次进入目标行的顶点。[式 (6.7)](LPP/Slab/Layer.lean)控制层上的中心化增量。[记录高度](LPP/Slab/Record.lean)已实现 (6.8) 和较小高度的选取。 |
| pp. 74–76 | Proved | [Lemma 6.4](LPP/Slab/LowRecord.lean) 的 (6.9) 对任意连续起点区间成立。先在[同一个较短高度](LPP/Slab/OneHeight.lean)求低分概率，再选[较短记录](LPP/Slab/RepeatScale.lean)，用[正关联](LPP/Slab/Stack.lean)同时控制各段、离开管道的路径和最后一段。 |
| pp. 76–77 | Proved | [Lemma 6.5](LPP/Slab/Mean.lean) 同时给出 (6.10) 和 (6.11)。[选取共同高度](LPP/Slab/CompareHeight.lean)证明 (6.12)，再用[换标签后的尺度下界](LPP/Slab/TiltLoss.lean)控制导数。[式 (6.13)](LPP/Slab/Outside.lean)的指数和常数与 D 无关。 |
| pp. 78–79 | Proved | [Lemma 6.6](LPP/Slab/High.lean) 的[单个端点下界 (6.14)](LPP/Slab/HighScore.lean)和[同时连接下界](LPP/Slab/HighConnections.lean)。用 Lemma 5.1 控制固定端点的极限分布，用[正关联拼接两侧的树和中间段](LPP/Slab/TreePair.lean)。[管道内事件](LPP/Slab/HighTubeLocal.lean)递增且只依赖管道内的有限个权重。 |
| pp. 79–82 | Proved | [Proposition 6.7](LPP/Record/Proposition.lean) 给出 (6.15) 的两条估计，指数对记录参数一致。取两份共享上层权重的环境，用[局部交换变号](LPP/Record/ExchangeSign.lean)证明[方差上界](LPP/Record/Variance.lean)。[好层计数](LPP/Record/Good.lean)、[紧集逼近和 Harris 正关联](LPP/Record/RaiseMean.lean)给出[协方差下界](LPP/Record/Gain.lean)，再用[有限区间上的 Bessel 不等式](LPP/Record/BesselSum.lean)求和。 |
| pp. 82–83 | Proved | [尺度比 (6.16)](LPP/Frequency/ScaleRatios.lean)、[记录指标 (6.17)](LPP/Frequency/Index.lean) 与 Lemma 6.8 的[宽度比 (6.18)](LPP/Frequency/Ratio.lean)、[对数间距界](LPP/Frequency/Gap.lean)和[区间计数 (6.19)](LPP/Frequency/Count.lean)。并列最大值均计入记录。 |
| pp. 83–84 | Proved | Lemma 6.9 的[任意正整数高度幂界 (6.20)](LPP/Frequency/Power.lean)与[记录下方的计数 (6.21)](LPP/Frequency/RecordCount.lean)。[次水平集扩张](LPP/Frequency/Expansion.lean)和[有间隔的记录选取](LPP/Frequency/Accumulate.lean)给出[宽度的幂下界](LPP/Frequency/WidthPower.lean)。 |
| p. 84 | Proved | Lemma 6.10 的[次线性界 (6.22)、接触唯一性和局部 Hölder 连续性](LPP/Contact/Unique.lean)。[两条形状截线的严格凹性](LPP/Contact/Strict.lean)由导数严格递减推出。对两个最大化问题交叉代入接触点，得到[截距导数与速度 (6.23)](LPP/Contact/Intercept.lean)。 |
| p. 85 | Proved | Lemma 6.11 的[较小记录高度选取 (6.24)](LPP/Frequency/Selection.lean)与[长位移的代价上界 (6.25)](LPP/Frequency/LongCost.lean)。[推前测度](LPP/Nearby/Measure.lean)在闭区间上的值等于两端接触点之差。[次水平集与区间质量 (6.26)](LPP/Nearby/UpperMass.lean)对紧标号区间一致。 |
| pp. 85–87 | Proved | [Lemma 6.12](LPP/Nearby/Lemma.lean) 的同一列标号满足[速度分离 (6.27)](LPP/Nearby/Separation.lean)和[宽度界 (6.28)](LPP/Nearby/Width.lean)。[邻域内的记录和质量估计](LPP/Nearby/Zone.lean)配合 mathlib 的 [Vitali 覆盖定理](LPP/Nearby/Cover.lean)，在每个候选区间选出一个同时控制所有小半径的标号。 |
| pp. 87–88 | Proved | [移动坐标与直径](LPP/Layer/Basic.lean)、[路径计分](LPP/Layer/Score.lean)、[层核](LPP/Layer/Kernel.lean)和[相邻区间的独立性](LPP/Layer/Counted.lean)。[换坐标](LPP/Layer/Geometry.lean)时由定义得到 $i-ρ(s-i)=(1+ρ)(Wx+c_*)$。第 88 页原式常数项少乘了 $1+ρ$。 |
| pp. 88–91 | Proved | Proposition 7.1 的[所有路径上界 (7.1)](LPP/Layer/UpperVariable.lean)、[指定点对](LPP/Layer/Prescribed.lean)、[所有点对的通信与两端空间估计 (7.2)](LPP/Layer/Uniform.lean)、[固定半径的随机乘子](LPP/Layer/Fixed.lean)和[测地线及高分路径的约束](LPP/Layer/Confinement.lean)。证明用了[(7.3)](LPP/Layer/Tail.lean)、[方向选择](LPP/Layer/Direction.lean)、[平稳增量](LPP/Layer/StationaryWindowVariable.lean)和[反向路径穿越窗口](LPP/Layer/Mesh.lean)。 |
| pp. 91–93 | Proved | [价格和最大值](LPP/Priced/Basic.lean)只在可达点对上取最大。全表不可达时 $Y=-∞$，其[实线部分](LPP/Priced/Law.lean)是零测度。[条件期望](LPP/Priced/Conditional.lean)处理与计分层独立的随机价格。已证[低分事件 (7.8)](LPP/LowScore/Proposition.lean)、[分布函数对数凹性](LPP/Priced/Concavity.lean)和[相邻割线的比较](LPP/Priced/Secants.lean)。 |
| pp. 91–94 | Proved | Lemma 7.2 的[密度界](LPP/Priced/Density.lean)、[条件概率 (7.6)](LPP/Priced/Strip.lean)和[两窗口内的振幅 (7.7)](LPP/Priced/Oscillation.lean)。上界结合[固定层数的平滑估计](LPP/BlockDensity/Prices.lean)、[中心区间](LPP/Priced/Central.lean)和[远负尾](LPP/Priced/Far.lean)。[下界](LPP/Priced/Lower.lean)利用相邻割线直接比较区间概率，再用 [Stieltjes 测度](LPP/Priced/Increments.lean)推广至 Borel 集。 |
| pp. 94–95 | Proved | 管道问题的[单块越界概率](LPP/LocalKernel/Barrier.lean)、[两端重新定价](LPP/LocalKernel/Prices.lean)、[成功块的替换](LPP/LocalKernel/Replacement.lean)和[分块长度及求和](LPP/LocalKernel/Schedule.lean)。 |
| pp. 94–95 | Proved | [Corollary 7.3 的条件密度 (7.9)](LPP/LocalKernel/Corollary.lean) 允许价格由管道外权重决定。 |
| pp. 95–96 | Proved | [多条不交高分路径](LPP/HighPaths/Tail.lean)、[祖先计数](LPP/Ancestors/Estimate.lean)、[相遇时间 (7.10)](LPP/Ancestors/Time.lean) 和[多项式界 (7.11)](LPP/Ancestors/Polynomial.lean)。[可加矩形计数](LPP/Rectangles/Count.lean)和[概率界 (7.12)](LPP/Rectangles/Probability.lean)。 |
| pp. 97–98 | Proved | [引理 7.5 两种坐标下的 (7.14)](LPP/Deficit/Clip.lean)。[固定点对的负均值](LPP/Deficit/Pair.lean)用[平移点对分离](LPP/Deficit/Separate.lean)、[不交计分层的独立性](LPP/Deficit/Independent.lean)、[随机游走的一阶矩比较](LPP/Deficit/Parabola.lean)和[共同端点的期望上界](LPP/Deficit/Compare.lean)。 |
| pp. 98–99 | Proved | [近最优路径的正则性](LPP/Alternation/Probability.lean)、[两次相遇之间交换路径](LPP/Alternation/Grid.lean)、[端点分组](LPP/Alternation/Blocks.lean)和[给定标记管道后的联合概率](LPP/Comparison/Product.lean)。 |
| pp. 98–100 | Proved | [引理 7.6](LPP/Alternation/Proposition.lean) 统一控制给定割层上近最优路径交替的概率。[引理 7.7](LPP/Separation/Independent.lean) 用 [Sauer–Shelah 计数](LPP/Approximation/Count.lean)、[列表覆盖](LPP/Approximation/PathNet.lean)和[固定列表的指数界](LPP/Deficit/ListMoving.lean)得到两独立数组的路径分离。 |
| pp. 100–102 | Proved | [引理 7.8](LPP/Separation/Proposition.lean)证明两独立数组与同一数组中顶点不交的情形。[推论 7.9](LPP/Tubes/Corollary.lean)给出确定性的有限管道对。 |
| pp. 102–104 | Proved | [分段相加 (8.1)](LPP/Reward/Add.lean)、[两尺度比较 (8.2)](LPP/RewardScale/Basic.lean)、[换高度 (8.3)](LPP/RewardScale/Change.lean)、[区间长度 (8.4)](LPP/RewardScale/Length.lean)、[单片核心的正概率](LPP/Reward/Positive.lean)和[拼接后的得分下界](LPP/Reward/Join.lean)。 |
| pp. 104–105 | Proved | [引理 8.1](LPP/Reward/Proposition.lean)（含 (8.5)–(8.7)）。[外部检验](LPP/Reward/Outside.lean)只读取相应区间核心以外的权重。[同一次重采样](LPP/Reward/Trial.lean)适用于两个通过检验的外部配置。 |
| pp. 105–109 | Proved | [命题 8.2](LPP/RouteScale/Final.lean)包括[分段界 (8.8)](LPP/ConnectionScale/Proposition.lean)、[单段定价 (8.9)](LPP/Connection/Proposition.lean)、[末段定价](LPP/Targets/Requested.lean)及[按目标区间相加](LPP/Targets/Conditional.lean)。外部检验与端点价格和目标集无关。 |
| pp. 109–113 | Proved | [位移测度与 (4.6)](LPP/SeparationLaw/Dij.lean)、[固定输入与独立权重](LPP/SeparationLaw/Input.lean)、[整段偏差](LPP/SeparationPosition/Coarse.lean)、[倾斜测地线比较 (9.2)](LPP/SeparationPosition/Mesh.lean)、[所有起点的检验](LPP/Annulus/Box.lean)和[引理 9.1](LPP/Deviation/Lemma.lean)。三段路径共用例外记录集合。 |
| pp. 113–114 | Proved | [主层与细层网格](LPP/ReportGrid/Proposition.lean)及[后代单元的求和分解](LPP/ReportGrid/Partition.lean)。[盒子嵌套](LPP/ReportGrid/Nested.lean)使用文中半径间的大小条件。 |
| pp. 114–115 | Proved | [截断损失](LPP/ReportAges/Retained.lean)、[递增的报告 σ-代数](LPP/Reports/Observation.lean)和[实际两种测度下的积分等式](LPP/Reports/Laws.lean)。[密度及上界 (9.5)–(9.7)](LPP/Reports/Density.lean)、[细化恒等式 (9.8) 与归一化](LPP/Reports/Refinement.lean)、[严格比较 (9.9)](LPP/StrictCut/Proposition.lean)均已核查。严格比较对所有满足 T ≤ n^β 的有效网格同时成立，其中 0 ≤ β < 1。 |
| pp. 116–119 | Proved | [带标记步的路径上界](LPP/Walk/Line.lean)、[路径短段与反向计分](LPP/Walk/Turn.lean)、[单端点](LPP/Walk/Short.lean)及[双端点连接](LPP/Walk/Bridges.lean)。[分片合成](LPP/TestPieces/Regular.lean)以每片的上下界为条件。[异常尺度计数](LPP/TestLayers/Selected.lean)已转到两种实际测度，[单片概率估计](LPP/PieceTest/Tail.lean)与[两种测度下的 (10.1)](LPP/PieceTest/Regularity.lean)也已完成。 |
| pp. 119–120 | Proved | [旧实现的正质量检验](LPP/Old/Transfer.lean)适用于两个实验。[边界估计 (10.2)](LPP/BoundaryData/Bounds.lean)使用 (10.1) 和选中路径的位置界，[任意重填下的 (10.3)](LPP/BoundaryData/Proposition.lean)通过首次和末次接触点比较。[联合报告检验](LPP/BoxChecks/Proposition.lean)在任一足够大的子带上的异常概率和截断位移质量均为 $O(n^{-10})$，常数在细带指数之前选取。 |
| pp. 120–122 | Proved | [三个辅助条件的联合概率至少 9/10](LPP/InnerBox/Probability.lean)、[切面窗口迫使相遇](LPP/InnerBox/Proposition.lean)。存在合格填充时，任意填充均有[共同贡献的下界](LPP/InnerBox/Beta.lean)和[上界](LPP/InnerBox/Upper.lean)。 |
| pp. 122–124 | Proved | [截断半径选择](LPP/ReportRadius/Choice.lean)、[上半区检验与管道密度界](LPP/Finer/Proposition.lean)、[超鞅尾界](LPP/ReportMartingale/Tail.lean)和[普通密度上界的失败频率](LPP/ReportMartingale/Proposition.lean)。[逐层读出](LPP/ReportMartingale/Read.lean)使用实际的网格顺序。 |
| pp. 124–126 | Proved | [前缀分段求和 (10.4)](LPP/CommonPrefix/Sum.lean)及[最优路径必经奖励区间](LPP/CommonPrefix/Force.lean)以各段的得分和窗口条件为前提。[平移对齐](LPP/CommonPrefix/Align.lean)比较同一填充下的两次计算。 |
| pp. 126–128 | Proved | [前缀路径比较](LPP/CommonPrefix/Proposition.lean)允许对后代盒内的权重任意填充。[后缀判定 (10.5)](LPP/TerminalRoute/Proposition.lean)和[后缀分布界 (10.6)](LPP/TerminalRoute/Proposition.lean)将旧报告与新抽样连接起来。 |
| pp. 128–131 | Proved | [前后缀统一选参](LPP/PlanChoice/Proposition.lean)、[七段联合概率](LPP/PrefixTests/Joint.lean)、[通过检验的单报告下界](LPP/PrefixTests/Lower.lean)和[两份通过检验的报告的共同测度](LPP/PrefixTests/Proposition.lean)。共同质量下界与分箱宽度无关。[中央正则性检验](LPP/CentralChecks/Proposition.lean)和[分离层检验](LPP/PrefixFrequency/Proposition.lean)分别控制失败频率。 |
| pp. 115–131 | Proved | [Lemma 10.1](LPP/OverlapLemma/Proposition.lean) 在同一组实际网格上同时给出两带通过频率、普通密度上下界和固定跳级后的共同质量下界。[结论中的各项条件](LPP/OverlapLemma/Basic.lean)与[报告检验](LPP/Passing/Uniform.lean)分别记录主带和细带的常数。主带常数在选取 $ζ$ 前固定。 |
| pp. 131–134 | Proved | [密度比超鞅](LPP/ReportRatio/Super.lean)、[细尺度停止后的测度比较 (11.2)](LPP/ReportRatio/Most.lean)、[耦合检验的可测性和逐层条件分布](LPP/OrderedTests/Control.lean)、[多次耦合](LPP/ReportCoupling/Proposition.lean)和[首份报告比较](LPP/InitialRatio/Proposition.lean)已接通。[填零误差](LPP/RecoveryBox/Output.lean)和[位移误差](LPP/RecoveryError/Proposition.lean)给出恢复剖面的界。[命题 11.1](LPP/RecoveryBox/Proposition.lean)已证明，含任意有界 Lipschitz 测试、任意两个不同终点和紧斜率区间上一致的常数。 |
| pp. 114–115、131–133 | Proved | [密度比](LPP/Overlap/Ratio.lean)保留奇异质量损失，含严格损失例子。[可测最大耦合](LPP/Overlap/Common.lean)和[条件分解](LPP/Overlap/Reports.lean)处理匹配、失败后的独立残差和细化报告。共同质量下界和迭代见 [Lemma 10.1](LPP/OverlapLemma/Proposition.lean) 与[报告耦合](LPP/ReportCoupling/Proposition.lean)。 |
| pp. 134–135、171 | Proved | [方差率和正性](LPP/ProfileRate/Proposition.lean)给出 $V(k)/k\to D(d)=d^2+2\delta(d)>d^2$、在紧区间上一致的幂次误差、(11.3) 和 $D$ 的局部 Hölder 连续性。常数测试只需首份报告的质量估计。 |
| pp. 135–138 | Proved | [命题 11.2](LPP/BlockMaximum/Proposition.lean)给出对任意确定偏移量一致的布朗最大值比较 (11.4)。[块内取偏移量最大的点](LPP/BlockMaximum/Partition.lean)，对平稳剖面和布朗路径共用[八阶矩误差](LPP/BlockMaximum/Reduction.lean)。已代入[平稳场分部积分](LPP/SelectedCoordinates/Proposition.lean)和[高斯插值](LPP/GaussianMax/Proposition.lean)。 |
| pp. 138–140 | Proved | [邻近斜率的宽度和接触比例](LPP/NeighborWidth/Proposition.lean)给出 (11.6)–(11.8)、倍增和选高估计。[成对尾界](LPP/StartLaw/Pair.lean)和[最大化起点尾界](LPP/StartLaw/Tail.lean)给出 (11.9)–(11.10)。 |
| pp. 140–142 | Proved | [截断平稳最大值](LPP/Truncated/Proposition.lean)、[同一路径比较两个方差率及 (12.2)](LPP/FixedSlope/Approximation.lean)、[高斯投影](LPP/GaussianProjection/Proposition.lean)、[卷积导数和三点不等式](LPP/GaussianCurvature/Proposition.lean)、[中心曲率下界](LPP/GaussianCurvature/Center.lean)。 |
| pp. 143–144 | Proved | [两尺度差商比较](LPP/DualRatio/Cancel.lean)与[命题 12.1](LPP/DualRatio/Proposition.lean)。在紧区间上，$b''$ 和 $-f''$ 局部 Hölder 连续并有一致正下界及有限上界。所有正整数高度满足 $W_T(d)\asymp T^{2/3}$、$A^d_T\asymp T^{1/3}$。 |
| pp. 3、144、170–171 | Proved | [两个尺度及仿射归一化](LPP/Landscape/Scales.lean)、[四个原始指标的多线性插值](LPP/Landscape/Interpolation.lean)、紧开拓扑下的连续性、格点取值及 $N=2n$ 的对角公式。正时长有理[有限支撑算子](LPP/Landscape/Finite.lean)的连续性与常数平移成立，中间单调性需要合成下界。 |
| pp. 144–146 | Proved | [短区间上界与直径控制](LPP/TightGrid/Proposition.lean)、[连接下界](LPP/TightConnections/Proposition.lean)、[格点模连续性](LPP/TightGrid/Modulus.lean)、[连续插值场的局部估计](LPP/TightWindow/Uniform.lean)与[整场紧性](LPP/TightWindow/Proposition.lean)。另见 [KPZ 的可选验证](kpz-reuse.md)。 |
| pp. 146–147 | Proved | T1 的[平移与反转](LPP/FieldLimit/Symmetry.lean)、[独立性](LPP/FieldIndep/Proposition.lean)和[极限合成与取到最大值](LPP/LimitCut/Proposition.lean)。后者利用闭集概率界和收敛列，无需引入新的 Skorokhod 表示假设。 |
| pp. 147–150 | Proved | T2 的[给定端点尾界](LPP/ParabolicPoint/Proposition.lean)与[单位矩形尾界](LPP/ParabolicBox/Proposition.lean)，T4 的[条带重采样](LPP/StripGrid/Proposition.lean)及[耦合极限](LPP/StripLaw/Profiles.lean)。[同一实际子列极限的 T1、T2、T4](LPP/Landscape/Limits.lean)已合并。 |
| pp. 150–152 | Proved | [布朗初态极限](LPP/Drift/Convergence.lean)与[输出弱收敛](LPP/Drift/Weak.lean)给出[增量平衡](LPP/Drift/Equilibrium.lean)。[均值传递](LPP/OutputMean/Proposition.lean)给出 $hm^2/4$。已证明 [Theorem 13.1](LPP/Landscape/Tightness.lean)，对每个固定的内部方向，(B) 推出实际插值场紧性以及每个子列极限的 T1–T4。 |
| pp. 144、153 | Proved | [归一化单点尾界](LPP/ParabolicBox/Single.lean)经 T1 换元给出 T2。在 T1、T2 下，[两个正向等式等价于 T3](LPP/Landscape/BrownianTests.lean)。由[局部函数版 T4](LPP/StripLaw/Completion.lean)可用[条件分布与独立随机化](LPP/StripLaw/Lift.lean)构造整场副本。[等价性](LPP/Landscape/LocalTests.lean)无文献前提。[识别定理与逆命题](LPP/PaperLimits.lean)使用指定文献输入。 |
| pp. 153–154、158 | Proved | [演化半群](LPP/Evolution/Semigroup.lean)、[增长估计与次线性保持](LPP/Evolution/Support.lean)、[不变测度](LPP/ProfileMeasure/Proposition.lean)和[联合对称性的弱极限传递](LPP/ProfileMeasure/Limit.lean)。[参照场联合反转](LPP/ExpJoint/Proposition.lean)已由 [Burke 布朗极限](LPP/Burke/InputLimit.lean)和[最大值及插值的联合极限](LPP/ExpJoint/Weak.lean)推出。[伴随恒等式 (14.1) 与参照场 T1–T4](LPP/Replacement/Reference.lean)均已接通。 |
| pp. 154–156 | Proved | [DOV 尺度和抛物修正界](LPP/LandscapeBounds/Basic.lean)推出[参照场 T2](LPP/LandscapeBounds/Proposition.lean)和[退出概率上界](LPP/LandscapeBounds/Exit.lean)。[DV 指数格点耦合](LPP/DV/Basic.lean)推出[插值一致收敛](LPP/DV/Interpolation.lean)、[场律弱收敛与 T1](LPP/DV/Limits.lean)。[Burke 的偶数步反转](LPP/Burke/Lattice.lean)已证明。 |
| pp. 159、166 | Proved | [局部化界 (14.2)](LPP/HeightChange/Proposition.lean)与[截断一致性](LPP/LocalChange/Exact.lean)。[布朗障碍替换 (14.6)](LPP/BarrierTransfer/Asymptotic.lean)对局部事件给出含五分之六次幂的上界。 |
| pp. 159–161 | Proved | [截断尾界和指数矩](LPP/LocalChange/Controls.lean)与[斜率变换 (14.3)](LPP/SlopeTransform/Proposition.lean)。[傅里叶比较](LPP/FourierBox/Proposition.lean)给出 [Lemma 14.2](LPP/EdgeTests/Proposition.lean)，并有[任意局部副本的版本](LPP/EdgeTests/Local.lean)。 |
| pp. 162–165 | Proved | [有限次替换](LPP/Switching/Proposition.lean)和[显式误差界](LPP/Switching/Finite.lean)推出 [Lemma 14.3](LPP/ScaledTests/Finite.lean)。允许区间长度和测试点数随 $δ$ 按任意固定多项式增长。 |
| pp. 165–168 | Proved | [长度公式 (14.5)](LPP/BarrierLength/Proposition.lean)、[三条布朗运动的有序概率](LPP/ThreeBrownian/Proposition.lean)、[近障碍的误差](LPP/BarrierLength/Near.lean)与[缩放](LPP/ScaledTests/Law.lean)给出[单步替换的一致小量估计](LPP/ScaledTests/Proposition.lean)。 |
| pp. 168–170 | Proved | [望远镜求和](LPP/Replacement/Proposition.lean)和[柱集恢复](LPP/Cylinder/Proposition.lean)把单步 $o(δ)$ 转成联合测度相等，此处的单步估计已在项目内证明。 |
| pp. 169–171 | Proved | 从[联合测度相等](LPP/Wedge/Disintegration.lean)与[布朗满支撑](LPP/BrownianSupport/Proposition.lean)推出次线性初态的律相等，继而由[有限支撑逼近](LPP/Wedge/Convergence.lean)和[算子条件](LPP/Landscape/Characterization.lean)应用 DZ25 Theorem 1.3。[有理点恢复](LPP/Landscape/Identification.lean)推出整场同律。 |
| pp. 3、153–171 | Conditional | [Theorem 14.1 和 Theorem 1.1](LPP/Landscape/Universality.lean) 已消去局部比较、参照场伴随恒等式和所有子列极限的表示等稿内前提。[Paper.theorem1_1](LPP/Paper.lean) 明确 Airy 和 GUE 的归一化。[Paper.universal](LPP/PaperExamples.lean) 使极限律的选择不依赖于权重分布。 |

## 三组外部输入

**Conditional。** [文献核对](external-audit.md)列出具体版本、坐标和概率空间解释。[Paper.lean](LPP/Paper.lean) 中的 `DOV22`、`DV26`、`DZ25` 都是命题定义，通过定理参数使用。

- DOV22 给出[按第 2 页定义的 Airy sheet 极限](LPP/AiryNormalization/Proposition.lean)、[参照场的存在唯一性](LPP/Landscape/Reference.lean)和[对称性与全局尾界](LPP/LandscapeBounds/Basic.lean)。
- DV26 给出指数模型和参照场的[可数窗口耦合](LPP/DVWindow/Basic.lean)以及[单点律](LPP/Landscape/Identification.lean)。窗口检验与序列形式的[等价性](LPP/DVWindow/Equivalence.lean)在库内证明。单点律中标准 GUE Tracy–Widom 的含义按原稿第 3 页[矩阵边缘极限](LPP/GUENormalization/Proposition.lean)展开。
- [DZInput](LPP/Landscape/Characterization.lean) 从有理时刻算子的四项条件给出共同表示。由有限支撑测试推出这些条件及从该表示识别场律的步骤已在库中证明。

三篇论文本身的证明未收入。GUE 单点输入采用稿件的标准归一化，DV26 的单点定理没有重述矩阵密度。未另设有限维随机矩阵恒等式或 TW94 假设。

## 复现与检查

**Numerical。** 本机使用 Lean 4.36.0 和 [Lake 清单](lake-manifest.json) 固定的 mathlib 版本。上一次完整审计时，`LPP/` 下的 2,391 个本项目模块共 201,369 行，[移植的 8 个模块](LPP/Vendor/README.md)共 2,166 行。行数含注释和空行，均不计入口与审计脚本。源代码行数不代表论文的完成比例。

在本目录运行以下 PowerShell 命令。脚本优先使用本目录已安装的 Windows 工具链，也可以使用 PATH 中的 Lake。新环境需先有与 [lean-toolchain](lean-toolchain) 匹配的 Lean 或 elan，可加 `-Cache` 下载本项目实际导入的 mathlib 编译缓存。

```powershell
.\Verify-Lean.ps1
```

也可在匹配的工具链环境中直接运行。

```sh
lake build
lake env lean Audit.lean
```

**Numerical · 上一次完整验证。** [脚本](Verify-Lean.ps1)核对所有源模块均在[入口](LPP.lean)中，然后运行编译与[公理检查](Audit.lean)。下列数字来自完整验证通过的快照（本机日志 `.tools/verify-goal103.log`）。按来源模块检查了 2,400 个模块中的 22,947 个声明和其中的 18,342 个定理条目，包含 Lean 自动生成的辅助声明。允许的公理只有 `propext`、`Classical.choice`、`Quot.sound`。没有使用 `sorry`、`admit` 或自定义公理。公理检查不会消除命题的前提，因此脚本还打印了平稳极限、形状正则性、方向极限、方差率、两项主定理和 GUE 推论的完整签名。

**Numerical · 内核复核。** 同次运行使用 `.\Verify-Lean.ps1 -Replay`。[Replay.lean](Replay.lean) 只从工程外部导入依赖，按模块顺序把本地声明与移植声明重新送入 Lean 内核。2,400 个模块全部完成，计 22,912 个声明。Lean 的 `Kernel.Environment.replay` 排除了 32 个 `_unsafe_rec` 和 3 个 `ctorIdx._impl`，均为编译器生成的运行时实现。公理审计的总数包含这 35 个条目。复核使用同一个 Lean 内核，不构成第二种证明系统的独立验证。
