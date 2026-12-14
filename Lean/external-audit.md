# 三组文献输入与归一化核对

核对范围为 173 页稿件 pp. 2–3、154–155、170–171 和当前 Lean 定义。以下页码均按所链接的 arXiv 版本。结论针对稿件指定的标准 Airy sheet 和标准 GUE Tracy–Widom 律。把两个名字换成任意概率测度后，文献不保证相应前提成立。

| 文献 | Lean 条目 | 核对结论 |
|---|---|---|
| DOV22 | [`IsLandscape`、`DOVInput`](LPP/Landscape/Reference.lean#L60)、[`Bounds`](LPP/LandscapeBounds/Basic.lean#L74) | 与原定义、存在唯一性、对称性和全局界相符。尺度和时间坐标须作下述转换。 |
| DV26 | [`Coupled`、`Input`](LPP/DV/Basic.lean#L33)、[`DVOnePoint`](LPP/Landscape/Identification.lean#L88) | v4 的全序列耦合足够。单点律依赖“标准 GUE Tracy–Widom”的含义，DV26 未重述矩阵密度。 |
| DZ25 | [`OperatorLaws`、`DZInput`](LPP/Landscape/Characterization.lean#L31)、[`DZRepresentation`](LPP/Landscape/Identification.lean#L55) | 专门化后的前提足以应用 Theorem 1.3。共同表示可给出所需耦合。 |

## DV26 的旋转格点与收敛

1. **坐标和权重。** [DV26 v4，p. 122，§16 开头](https://arxiv.org/pdf/2104.08210v4#page=122) 使用偶格 $E^2=\{(u,\ell)\in\mathbb Z^2:u+\ell\text{ 为偶数}\}$ 和独立均值一指数权重。[站点](LPP/Paths/Basic.lean#L22) $(i,\ell-i)$ 映到 $(2i-\ell,\ell)$，逆映射给出 $i=(u+\ell)/2$。两种步分别映到 $(1,1)$ 和 $(-1,1)$。重标号后各个 $n$ 的边缘律正是 `iid (expMeasure 1)`。正整数序列可令第零项复制第一项。`Coupled` 未要求不同 $n$ 的环境独立。
2. **端点。** 该页定义的每一非平凡跳跃只取得其到点的权重，非偶格到点贡献零。固定可达格点对，删掉链中所有非偶格中间点，光锥条件由三角不等式保持。每个剩余跳跃满足 $|\Delta u|\le\Delta\ell$ 和相同奇偶性，可用各 $(\Delta\ell\pm\Delta u)/2$ 步细分。额外权重非负。反向每一最近邻路径本身也是链。故分数恰等于 [`arrival`](LPP/Paths/Basic.lean#L172)，不含起点、含终点。原文 [Corollary 16.1 的证明](https://arxiv.org/pdf/2104.08210v4#page=123) 中的取整和起点误差用于从另一种格点模型获得旋转模型。在这里直接限制旋转模型，无须再估计该误差。
3. **中心化。** 上述推论取 $K_n(x,s)=(2n^{2/3}x,ns)$。在偶格上其逆像正是 $x=(i-\ell/2)/n^{2/3}$、$s=\ell/n$。若终层为 $k$，则
   \[
   \frac{d_X}{2n^{1/3}}-n^{2/3}(t-s)
   =\frac{\mathrm{arrival}-2(k-\ell)}{2n^{1/3}}.
   \]
   交换时空顺序后，左端的坐标对应 [`Approaches k (1/2) 1`](LPP/FieldLimit/Approximation.lean#L24)，右端对应 [`TightGrid.value_eq`](LPP/TightGrid/Basic.lean#L61) 取 $\alpha=2,d=0,b=2$ 和 [`Layer.K`](LPP/Layer/Kernel.lean#L19)。`grid` 对不可达或非正时长给零，`Converges` 两项均要求最终可达且时长为正，故该默认值不会进入极限。
4. **拓扑。** [Lemma 16.2(i)，p. 124](https://arxiv.org/pdf/2104.08210v4#page=124) 明确耦合所有正整数尺度的指数环境并给出几乎必然闭图收敛。只引用 Corollary 16.1 的分布收敛不足以直接写出这条样本结论。(ii) 为更强条件抽取子列，此处无须 (ii)。[Definition 6.6、Proposition 6.7，pp. 52–53](https://arxiv.org/pdf/2104.08210v4#page=52) 将极限在同时间异空间处延拓为 $-\infty$，并给出在两个时空点不重合处的扩展实连续性。[Lemma 7.2，p. 55](https://arxiv.org/pdf/2104.08210v4#page=55) 将闭图收敛换成经 $a\mapsto a/(1+|a|)$ 压缩的紧集一致收敛。因此严格有序极限给通常实收敛，同时间不同位置给 `atBot`。空间时间同时重合不在结论内。这里用到闭图，单有下图收敛不能保证两侧。
5. **量词和可测性。** [`Windows`](LPP/DVWindow/Basic.lean#L52) 只检验整数半径 $m$ 内的可达格点。时差至少 $1/(m+1)$ 时，极限在这块紧集上有限有界，可将压缩值的一致收敛还原成通常实值一致收敛。若空间差至少 $1/(m+1)$ 且时差非负，在同一有界闭集内，时差为零的截面压缩值恒为 $-1$。对每个整数 $r\ge0$，由连续性及紧性，可取薄层 $0\le t-s\le1/(l+1)$ 使压缩值与 $-r$ 的压缩值保持严格间隔。由紧集一致收敛，格点分数最终都不超过 $-r$。这说明同一个概率一事件给出全部可数测试。

   已在 Lean 内证明 [`measurableSet_windows`](LPP/DVWindow/Basic.lean#L62)、[从任意概率空间推前及 `WindowInput.input`](LPP/DVWindow/Proposition.lean#L62)，以及 [反向蕴涵和 `measurableSet_converges`](LPP/DVWindow/Equivalence.lean#L73)。故任选 $k(n)\to\infty$ 和移动端点时无需逐序列取零测集。原论文的扩展实闭图定理及其旋转格点解释仍在文献边界。后续的[线性插值收敛](LPP/DV/Interpolation.lean#L52)由内部证明给出。

## DOV22 的场、对称性与尾界

[Definition 10.1，pp. 53–54](https://arxiv.org/pdf/1812.00309v7#page=53) 和 [Theorem 10.9，p. 60](https://arxiv.org/pdf/1812.00309v7#page=60) 对应 `IsLandscape` 和 `DOVInput`。时间长 $h$ 等于原文尺度的三次方，故切片为 $h^{1/3}S(h^{-2/3}x,h^{-2/3}y)$。内部使用时间在前的连续函数空间和紧开拓扑。原文要求开区间互不相交、在同一概率一事件上对所有实参数取最大值，与 `independent` 及 `Composition` 的 `IsGreatest` 相符。

[原文 Lemma 10.2，pp. 54–55](https://arxiv.org/pdf/1812.00309v7#page=54) 给出整场分布对称性。[`shift`](LPP/FieldLimit/Transform.lean#L22) 合并平移时间与空间。`reverse` 交换端点且时间空间均取反。[`skew`](LPP/LandscapeBounds/Basic.lean#L53) 只取时间 $0,1$，改变量为 $(x-y-c)^2-(x-y)^2$。`rescale` 取原文 $q=h^{-1/3}$。

[Corollary 10.7，p. 59](https://arxiv.org/pdf/1812.00309v7#page=59) 令 $U=2+\sqrt{x^2+s^2+y^2+t^2}$、$w=t-s$，对应的惩罚为 $w^{1/3}\log^{4/3}(2U/w)\log^{2/3}U$。若原文公共随机常数不超过 $a$，则 `bounded M a` 成立。其失败事件可测，因为成功集为固定端点的闭条件之交。原文给出所有 $a>0$ 的同阶尾界。**版本注意**：[DV26 式 (6.8)](https://arxiv.org/pdf/2104.08210v4#page=53) 转引时首个对数使用 $U^{3/2}$，单靠该较弱版本不能直接得到此处的 `penalty`。应直接引用 DOV22 v7。

## DZ25 的算子

- [DZ25 式 (2)](https://arxiv.org/pdf/2412.13032v3#page=2) 和 [§2.1](https://arxiv.org/pdf/2412.13032v3#page=11) 的初态空间要求上半连续、不恒为 $-\infty$、两端的二次增长上极限非正。[`NW`](LPP/Landscape/Finite.lean#L37) 为非空有限有理支撑及有理高度，支撑外为负无穷，可数。正时长输出为有限多个连续函数的最大值。`OperatorLaws.bounded` 保证其几乎必然属于该空间。必要时在公共零测集上改用确定性恒等算子，保留所需的分布与单调性。连续函数的紧开拓扑收敛推出该文局部下图拓扑收敛，因有界横坐标内可一致比较，下图压缩高度在远处至多为 $e^{-|x|}$。[`measurableSet_op_hits`](LPP/Landscape/Operators.lean#L35) 也给出开集命中测试。
- [式 (6)，p. 4](https://arxiv.org/pdf/2412.13032v3#page=4) 将单个初态的分布写为标准场作用。[Theorem 1.3，p. 5](https://arxiv.org/pdf/2412.13032v3#page=5) 只要求每个输入的整个输出函数边缘律。`marginal` 在有理正时长使用这一点，`initial` 给零时长恒等。`independent` 保留同一区间全部输入，开区间不交的前提覆盖原定理的闭区间不交情形，零时长算子是确定性的。`monotone` 包括首两个时间相等的情形。`shift` 包括任意有理加常数。[`operator_laws`](LPP/Landscape/Characterization.lean#L49) 证明这些专门化前提。
- 该定理式 (7) 以同一个场同时表示所有算子。把原随机场和所得标准场取联合律即得 `DZRepresentation`。即使只以算子族的联合律表述，也可先用零高度单点输入在稠密有理点恢复原场的律，再取对角耦合。[`ext_of_profiles` 和 `DZRepresentation.eq`](LPP/Landscape/Identification.lean#L47) 已处理场的识别。此处没有从各输入各自的边缘律直接推断联合律。

## 稿件 pp. 2–3 的归一化

**Airy sheet。** [DOV22 Theorem 1.3，pp. 3–4](https://arxiv.org/pdf/1812.00309v7#page=3) 与 [`scaled_apply`](LPP/AiryNormalization/Scaling.lean#L67) 的横向系数均为 $2n^{-1/3}$，中心为 $2\sqrt n+2(y-x)n^{1/6}$，高度乘 $n^{1/6}$。[`Bn_isGreatest`](LPP/AiryNormalization/Maximum.lean#L26) 允许分割点重合，反向端点作零延拓，紧集上最终不触及反向情形。[`IsAiry`](LPP/AiryNormalization/Proposition.lean#L48) 采用方差率一的[双侧布朗运动](LPP/TwoSided/Basic.lean#L45)的有限乘积，线序反转保律。DOV 的紧集耦合误差趋零给出此弱极限。[DV26 Definition 3.3，p. 31](https://arxiv.org/pdf/2104.08210v4#page=31) 也指向 DOV 的同一 Airy sheet。

**GUE。** [矩阵坐标](LPP/GUENormalization/Basic.lean#L27) 对角实数、上三角复数及下三角共轭。[`trace_sq`](LPP/GUENormalization/Trace.lean#L34) 使每个非对角实坐标计两次，[`law_apply`](LPP/GUENormalization/Law.lean#L44) 的密度正比于 $\exp(-n\operatorname{Tr}(H^2)/2)$。因而对角方差 $1/n$，非对角每个实部和虚部的方差 $1/(2n)$。[`IsGUE`](LPP/GUENormalization/Proposition.lean#L59) 取全体正整数维度的 $n^{2/3}(\lambda_{\max}(H)-2)$ 弱极限。令 $G=\sqrt n H$、$Y=G/\sqrt2$，则
\[
n^{2/3}(\lambda_{\max}(H)-2)
=n^{1/6}(\lambda_{\max}(G)-2\sqrt n)
=\sqrt2\,n^{1/6}(\lambda_{\max}(Y)-\sqrt{2n}).
\]
最右式正是 [Tracy–Widom 的边缘坐标](https://arxiv.org/pdf/hep-th/9211141#page=3)，也见[两位作者对 $F_\beta$ 尺度的说明，p. 4](https://arxiv.org/pdf/solv-int/9509007#page=4)。这两处只用于审核术语和系数。

[DV26 Theorem 6.8，p. 53](https://arxiv.org/pdf/2104.08210v4#page=53) 在时间差一、空间差零时给标准 GUE Tracy–Widom 律，正好是 `DVOnePoint` 的 [`diagonal`](LPP/Landscape/Identification.lean#L88)。按以上矩阵极限展开该标准律即可使用此结论。**文献边界**是 DV26 只写标准律名称，未逐字给出 Hermitian 密度或有限维同律证明。有限维的布朗最后通过时间与 GUE 最大特征值同律见 [DOV22 p. 10 的文献回顾](https://arxiv.org/pdf/1812.00309v7#page=10)，该处归于 Baryshnikov 和 Gravner、Tracy、Widom。此处无需另加有限维同律假设。

[`alpha`、`beta`](LPP/Landscape/Scales.lean#L27) 分别为 $(D^2/(2\lambda))^{1/3}$ 和 $(2D/\lambda^2)^{1/3}$。[`interpolant_diagonal`](LPP/Landscape/Interpolation.lean#L119) 使用第 $2n$ 层的第 $n$ 站，中心为 $2nf(1/2)$，分母为 $\alpha(2n)^{1/3}$，与矩阵维度参数没有额外倍数关系。

**使用限制。** 原始 `DOVInput airy` 和 `DVOnePoint reference GUE` 只表达相对给定测度的性质。[最终定理](LPP/Paper.lean)同时使用 `IsAiry airy` 与 `IsGUE GUE` 指明稿件 pp. 2–3 的两个极限。定义极限及其唯一性不会自行证明极限存在。三组文献结果仍作为显式输入，以上核对不构成对原论文证明的形式化。
