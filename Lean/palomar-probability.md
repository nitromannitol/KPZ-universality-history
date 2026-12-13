# Palomar 上可用于 Zongrui 稿的概率论代码

**实施更新。** 下文是立项时的筛选记录。目前已将 FPP-Geodesics、kls-lean、rhone-theory 的八个模块移植到本项目并编译通过。实际调用情况见[来源与修改](LPP/Vendor/README.md)及[验证进度](STATUS.md)。

[概率论索引](palomar-index.html) · [外部依赖清单](dependencies.md) · [Barraquand 单独评估](qssep-reuse.md) · [173 页稿](../work/zongrui/Strong%20universality%20LPP%20173pgs.pdf)

**Heuristic · 第一个试点选第 35 页。** [FPP-Geodesics](https://palomar-registry.org/entry?id=PALOMAR-2026-12-05-000015&version=1) 已经把可数积紧性、极限的平移不变性、边缘律和一致可积下的期望收敛写在同一文件里。可先在“环境和增量的联合律”上做这个试点，再处理 §3 的更新规则和 Busemann 识别。每次只补一个接口，能较早测出移植到本地工具链的代价。

**Numerical · 取样口径。** 2026-12-13 按 [Palomar 的公开接口](https://palomar-registry.org/llms.txt) 读取版本号 2626 的全部 [math.PR](https://palomar-registry.org/?arxiv=math.PR) 及 [MSC 60](https://palomar-registry.org/?msc=60) 活跃条目。两组分别为 264 和 250 条，重合 227 条。按 ID 去重再排除 Barraquand 的 QSSEPtoKPZ，余 **286 条、207 个源码仓库**。索引标出 15 个值得查阅的版本。另按关键词补查分类外条目。下文的源码链接固定在登记提交。按 [Palomar 的核验口径](https://palomar-registry.org/about)，登记主定理和同仓库辅助引理必须区分。已核对下列候选的源码，未在本机编译或独立审稿。

## 1. 优先试用的 10 个文件

**Numerical · 共 2,984 行。** 下表按递归导入去重，计入注释、空行，排除 mathlib。四个仓库的这组文件只需 mathlib 和表内文件。Lean 的版本分别为 4.35.0-rc2、4.35.0、4.35.0 和 4.35.0-rc3。这个数字衡量检查和移植的范围，不代表节省的证明行数。

| 仓库 | 文件 / 行 | 页码 | 优先看的定理 |
|---|---:|---|---|
| [FPP-Geodesics](https://palomar-registry.org/entry?id=PALOMAR-2026-12-05-000015&version=1) | 4 / 1,436 | 35、39 | [WeakLimit](https://github.com/nitromannitol/FPP-Geodesics/blob/796f93a52d38cbcef246be9a5d7f184f5e4290c2/AhlbergHoffman/Infra/WeakLimit.lean#L98)、[非遍历 Birkhoff](https://github.com/nitromannitol/FPP-Geodesics/blob/796f93a52d38cbcef246be9a5d7f184f5e4290c2/AhlbergHoffman/Infra/Ergodic/Birkhoff.lean#L211) 及其极大引理、[Harris](https://github.com/nitromannitol/FPP-Geodesics/blob/796f93a52d38cbcef246be9a5d7f184f5e4290c2/AhlbergHoffman/Strict/Percolation/Harris/HarrisInequality.lean#L424) |
| [kls-lean](https://palomar-registry.org/entry?id=PALOMAR-2026-11-01-000014&version=2) | 1 / 403 | 38 | [一维 prekopaLeindler](https://github.com/human-ai-mathematics/kls-lean/blob/e60bc39b18ef691263c66e2dba8d64726f18060d/formalization/FunctionalInequalities/Probability/Line/BrunnMinkowski.lean#L324) |
| [walsh-integral-lean](https://palomar-registry.org/entry?id=PALOMAR-2026-12-06-000002&version=2) | 2 / 836 | 124、138 | [Rio.eLpNorm_sum_sq_le](https://github.com/chenle02/walsh-integral-lean/blob/d8ee80d92ae89eb7533151e4485bcf719633fde5/WalshIntegral/Rio.lean#L472) 和 [GaussianStein](https://github.com/chenle02/walsh-integral-lean/blob/d8ee80d92ae89eb7533151e4485bcf719633fde5/WalshIntegral/GaussianStein.lean#L132) |
| [rhone-theory](https://palomar-registry.org/entry?id=PALOMAR-2026-12-13-000031&version=1) | 3 / 309 | 64–65、132–133、151–152 | [指数尾转指数矩](https://github.com/cenozoic-works/rhone-theory/blob/b059873472abec1005974318e6ded1e480df9f8c/Rhone/Probability/ExponentialMomentFromTail.lean#L20)、[共同子测度转全变差界](https://github.com/cenozoic-works/rhone-theory/blob/b059873472abec1005974318e6ded1e480df9f8c/Rhone/Probability/ProbabilityTotalVariation.lean#L88)、[耦合去截断](https://github.com/cenozoic-works/rhone-theory/blob/b059873472abec1005974318e6ded1e480df9f8c/Rhone/Probability/WeakConvergence/WeakApproximationByCoupling.lean#L71) |

**Conditional · 第 35 页。** 给定逐坐标一致紧性，用 `exists_subseq_tendsto_pi` 抽出联合弱收敛子列。若平移是连续映射，且对任意可测事件的平移误差有趋零的一致上界，用 [map_eq_self_of_tendsto](https://github.com/nitromannitol/FPP-Geodesics/blob/796f93a52d38cbcef246be9a5d7f184f5e4290c2/AhlbergHoffman/Infra/WeakLimit.lean#L145) 得平移不变性。用 [map_eq_of_tendsto](https://github.com/nitromannitol/FPP-Geodesics/blob/796f93a52d38cbcef246be9a5d7f184f5e4290c2/AhlbergHoffman/Infra/WeakLimit.lean#L169) 保留原权重边缘律，用[一致可积版本](https://github.com/nitromannitol/FPP-Geodesics/blob/796f93a52d38cbcef246be9a5d7f184f5e4290c2/AhlbergHoffman/Infra/WeakLimit.lean#L228)传递连续函数的期望。闭约束若仅以趋于 1 的概率成立，应直接用 Portmanteau，文件中的 `ae_forall_mem_of_tendsto` 要求最终概率等于 1。[Birkhoff 的几乎处处版](https://github.com/nitromannitol/FPP-Geodesics/blob/796f93a52d38cbcef246be9a5d7f184f5e4290c2/AhlbergHoffman/Infra/Ergodic/Birkhoff.lean#L211-L221)和 [$L^1$ 版](https://github.com/nitromannitol/FPP-Geodesics/blob/796f93a52d38cbcef246be9a5d7f184f5e4290c2/AhlbergHoffman/Infra/Ergodic/Birkhoff.lean#L361)给出相对于单一平移不变信息的条件期望。还须按原稿用 cocycle 证明极限对所有平移不变。

**Conditional · 第 38–39 页。** KLS 的一维 Prékopa–Leindler 允许非负可测截面取零，正适合指标函数乘密度。验证逐点插值后逐坐标积分即可。这里使用的是通用积分不等式，原稿对 CDF 的对数凹假设不足以直接调用 KLS 的对数凹分布主定理。Harris 的 `infinitePi_harris` 允许任意线序坐标的独立乘积，只需将事件写成两个可测上集。

**Conditional · 第 124 页。** 令 $d_k$ 是模 $\ell_0$ 的一个类内的中心化指示量，$|d_k|\le1$，对前一期信息条件均值为零，且下一期可测。对实数 $p\ge2$，Rio 给出 $\|\sum d_k\|_p^2\le (p-1)\sum\|d_k\|_p^2\le pJ$。取固定 $\delta>0$ 及 $p=\delta^2J/(4\ell_0^2)$。当 $J\ge 8\ell_0^2/\delta^2$ 时，对每类用 Markov 不等式，再对 $\ell_0$ 类取并，得

$$
\mathbb P\!\left(\left|\sum_{i}d_i\right|>\delta J\right)
\le\ell_0\,2^{-\delta^2 J/(4\ell_0^2)} .
$$

这里总和按所有类计算，每类项数至多 $J$。小 $J$ 可增大常数。这个推论足够代替该处 Azuma 的调用，适应性和条件中心化仍要由报告的定义证明。

**Conditional · 第 138 页。** 条件于 $Y$，把 $Y^*$ 写成独立标准高斯增量的线性像。对光滑最大值的一阶偏导使用 GaussianStein 的一维公式，再对增量求和。另有 [Sharp-W2](https://palomar-registry.org/entry?id=PALOMAR-2026-10-08-000001&version=1) 的多维 [standardLabels_stein](https://github.com/yuhaolei-ctrl/Sharp-W2-to-W2-Propagation-of-Chaos/blob/84dbe881384ad2f0358857b025ef6fd824ebc9a1/SharpWasserstein/GaussianStein.lean#L73)，直接容许有界的函数和坐标偏导。两种写法均不需要协方差可逆。非高斯的平稳剖面一侧仍需文中的 (4.8) 和 (11.1)。

**Conditional · 第 151–152 页。** `weak_of_coupled_approximations` 允许每一项使用不同概率空间。先证固定窗口内最大值的弱收敛，再对任意 $\delta,\eta>0$ 找一个共同窗口，使离散端最终及极限端的误差超过 $\delta$ 的概率都小于等于 $\eta$。期望收敛可另用 [WeakMomentConvergence](https://github.com/cenozoic-works/rhone-theory/blob/b059873472abec1005974318e6ded1e480df9f8c/Rhone/Probability/WeakConvergence/WeakMomentConvergence.lean#L115)，要求非负连续函数及最终一致二阶矩界，有符号量分正负部。

## 2. 第 5 节的两次换测度

**Heuristic · 优先试 kls-lean 自带的多元 Itô 公式。** [IsVectorItoVersion.itoFormula](https://github.com/human-ai-mathematics/kls-lean/blob/e60bc39b18ef691263c66e2dba8d64726f18060d/formalization/vendor/LevyStochCalc/LevyStochCalc/Brownian/VectorItoFormula.lean#L361-L405) 给出有限维过程的漂移、随机积分和二阶项。假设包含系数有界、一二阶导数有界及 Hessian 一致连续，结论对固定终点几乎处处成立。递归导入 LevyStochCalc 和 BrownianMotion 共 126 个文件、35,675 行。可把时间加为漂移 1、扩散 0 的坐标，先固定 $t_0<1$，对平滑热核及其对数做光滑截断，再用连续性处理同时成立和局部化。含时函数需要相应的额外光滑性。Barraquand 的随机积分和这个库采用不同定义，建议先用一个体系贯通，避免先证明两套积分等价。

**Conditional · 第 64–65 页的两个具体常数。** 给定原稿的 $P_A(D_1>u)\le p^{-1/2}e^{-u/8}$ 及 $D_1$ 的非负可测性，Rhone 的 [integrable_exp_mul_of_tail](https://github.com/cenozoic-works/rhone-theory/blob/b059873472abec1005974318e6ded1e480df9f8c/Rhone/Probability/ExponentialMomentFromTail.lean#L20) 对任意 $0<b<1/8$ 给出
$$
E_A e^{bD_1}\le 1+p^{-1/2}\frac{b}{1/8-b}.
$$
取 $s=1/8$。代入 $b=s^2/2=1/128$，得 Novikov 所需的期望至多 $1+p^{-1/2}/15$。再用原稿的 $Z_1=p^s\exp(s(1-s)D_1/2)$，代入 $b=s(1-s)=7/64$，得 $E_A Z_1^2\le p^{1/4}(1+7p^{-1/2})$。这些推论以原稿的能量尾界和终端等式为前提。

**Conditional · 换测度的边界。** [lean-stochastic-calculus](https://palomar-registry.org/entry?id=PALOMAR-2026-09-30-000029&version=1) 的 [NovikovCondition.martingale_stopAt_doleansDade](https://github.com/savarin/lean-stochastic-calculus/blob/bde839683ba3cf1bf149355a40e9de9522babe92/StochasticCalculus/Novikov.lean#L1044) 可在验证右连续滤过、局部二次变差、连续性和适应性后处理第二次密度的鞅性质。[GirsanovFiltered](https://github.com/savarin/lean-stochastic-calculus/blob/bde839683ba3cf1bf149355a40e9de9522babe92/StochasticCalculus/GirsanovFiltered.lean#L265) 给一维 pre-Brownian 结论。原稿多维密度的括号含 $\int\|v_t\|^2dt$，逐坐标套用只会出现 $\int v_{t,i}^2dt$，故还需对联合增量另作识别。第一次密度 $1_A/p$ 还可能在正概率集上为零。

**Heuristic · 其他参考。** [WeakPathwiseIto](https://palomar-registry.org/entry?id=PALOMAR-2026-12-03-000043&version=1) 有[多维确定性路径换元](https://github.com/catskillsresearch/ananova-cont-2026/blob/50e76da7bbf23007bc7d0b94812af3c77b07c072/WeakPathwiseIto/Smooth/FollmerItoFormula.lean#L275)，需接上 Brownian 二次变差与积分的鞅性质。[Green54](https://palomar-registry.org/entry?id=PALOMAR-2026-11-28-000082&version=1) 提供离散高斯桥思路，但其 [TwoGaussians](https://github.com/yooeonwoo/green-open-problem-54-lean/blob/412f44609e13bbad6ef1d34ff022446d562326f6/GreenOpenProblem54/Proof.lean#L2656) 需要光滑凸 Lipschitz 势。第 64 页的一般条件事件没有给出这样的势。另见[本地离散草案](support-lemma.md)。

## 3. 还值得移植的代码

**Conditional · 按各行注明的输入。**

| 原稿页码 | 固定提交中的 Lean 证明 | 复用范围 |
|---|---|---|
| 29–30、147 | [Critical2DKPZ](https://palomar-registry.org/entry?id=PALOMAR-2026-10-28-000014&version=1) 的 [CoordinateConditioning](https://github.com/scottnarmstrong/Critical2DKPZ/blob/f1c98dacb2a83737096bd976019dfa2c5986ee5a/Critical2DKPZ/Gaussian/CoordinateConditioning.lean#L55) | 独立乘积下不交坐标块的联合独立性，给定坐标子集时重抽其余坐标计算条件期望。允许一般坐标律。需自行验证分块和边界层处理。 |
| 29–30 及后续尾估计 | [FPP-variance](https://palomar-registry.org/entry?id=PALOMAR-2026-11-01-000017&version=1) 的 [IsOs](https://github.com/nitromannitol/FPP-variance/blob/cfe58d1d241d86bd831c2e1b3c61273200fb780b/CurvatureVariance/Infra/Os/Maximum.lean#L63) 和 [BLM 集中](https://github.com/nitromannitol/FPP-variance/blob/cfe58d1d241d86bd831c2e1b3c61273200fb780b/IsotropicVariance/Infra/Concentration/Corollary3.lean#L46) | 从伸展指数矩得到矩界、最大值与和的估计。按反对角线分组并证明单组改变量至多 1 后，BLM 可给可和尾界。指数中的常数与原稿有差别。 |
| 35、147 | [DOZZ](https://palomar-registry.org/entry?id=PALOMAR-2026-10-11-000008&version=1) 的 [CountableLimit](https://github.com/scottnarmstrong/DOZZ/blob/5d770d1a6d69fac6dbb63060e8a89861bf3ee330/DOZZ/Brownian/Coupling/CountableLimit.lean#L83) | 可数积空间由各边缘紧性得到联合紧性。共同闭约束可随弱极限保留。四变量连续场仍需另证紧性。 |
| 42–43 | FPP-Geodesics 的 [WeightedBK.measure_disjEv_le](https://github.com/nitromannitol/FPP-Geodesics/blob/796f93a52d38cbcef246be9a5d7f184f5e4290c2/AhlbergHoffman/R413/WeightedBK/Basic.lean#L281) | 另加 6 个文件、1,614 行。对无原子的独立同分布顶点权重取 $1-\omega$，把 $\sum_{S}\omega>b$ 写成 $\sum_{S}(1-\omega)<|S|-b$。可得有限路径族的不交出现乘积界。配对取并 (3.14) 另证。 |
| 132–133 | Rhone 的 [共同质量](https://github.com/cenozoic-works/rhone-theory/blob/b059873472abec1005974318e6ded1e480df9f8c/Rhone/Probability/ProbabilityTotalVariation.lean#L88)、[剩余核](https://github.com/cenozoic-works/rhone-theory/blob/b059873472abec1005974318e6ded1e480df9f8c/Rhone/Probability/MarkovMinorizationEntropy.lean#L68) 和 [BicausalOT](https://palomar-registry.org/entry?id=PALOMAR-2026-08-31-000011&version=1) 的 [可测选择](https://github.com/MaxWellApexLab/BicausalOT-palomar/blob/3fe500ff64a75d7ab71b474d0c656d5471f62992/BicausalOT/DescriptiveSetTheory/MeasurableSelection.lean#L243) | 给出共同子测度 $\xi$ 后可得 $d_{\rm TV}\le 1-\xi(E)$。现成的剩余核引理要求固定的共同参考分布。本稿的共同部分依赖观测对，且要求失败后的残差独立。 |
| 142 | [Sharp-W2 的 GaussianCovariance](https://github.com/yuhaolei-ctrl/Sharp-W2-to-W2-Propagation-of-Chaos/blob/84dbe881384ad2f0358857b025ef6fd824ebc9a1/SharpWasserstein/GaussianCovariance.lean#L65) 与 [Critical2DKPZ 的 GaussianSmoothing](https://github.com/scottnarmstrong/Critical2DKPZ/blob/f1c98dacb2a83737096bd976019dfa2c5986ee5a/Critical2DKPZ/Ehrhard/GaussianSmoothing.lean#L108) | 高斯线性像由协方差确定。对可测、取值在 $[0,1]$ 的函数可用高斯卷积求导。须先对有界的右导数做归一化，不能把无界的 $H_r$ 直接传入。 |
| 166 | [Lyasoff2016](https://palomar-registry.org/entry?id=PALOMAR-2026-11-19-000018&version=1) 的 [cameronMartin_path_functional](https://github.com/catskillsresearch/lyasoff2016/blob/2c80684d62f4c38762b01519a0cc983d11951bb2/Lyasoff2016/CameronMartin.lean#L226)，另有 [lean-malliavin](https://palomar-registry.org/entry?id=PALOMAR-2026-08-31-000018&version=1) 的[抽象平移公式](https://github.com/savarin/lean-malliavin/blob/a1a6ccc6eedbdf15fc3aebf9146d1fddfa0c8272/Malliavin/CameronMartinTheorem.lean#L856) | 对方差率 2 的过程先除以 $\sqrt2$，按常斜率区间分别变测度，利用独立增量拼接两侧。原稿区间上密度为 $\exp(\frac12\int m\,dB-\frac14\int m^2dt)$。 |
| 167 | [MarkovProcess](https://palomar-registry.org/entry?id=PALOMAR-2026-09-15-000007&version=1) 的 [FellerStoppingRestart](https://github.com/scottnarmstrong/MarkovProcess/blob/dbade0d12c4f84179441a9df7d7147df7a8bcaa0/MarkovProcess/Trajectory/FellerStoppingRestart.lean#L42) | 给定保守 Feller 半群及位移矩条件，可在规范路径空间使用强 Markov 性。需建立三条路径的联合核。只求上界另可试[终点符号函数方案](qssep-reuse.md#3-第-167-页可以尝试只用有界停时)。 |

## 4. 两个值得单独试写的引理

**Heuristic · 第 42 页的配对并。** 对有限个递增测试对 $(A_j(X_{S_j}),B_j(Y_{T_j}))$，假设每对自己的坐标集不交。起初 $X=Y$，之后逐坐标将 $Y$ 换成独立副本。固定其余坐标后，事件“至少一对同时通过”在当前坐标的切片形如 $\{X_i\in U\}\cup\{Y_i\in V\}$，其中 $U,V$ 为可测上集。因为每个测试对至多用当前坐标的一份，所有涉及 $X_i$ 的项可合成 $U$，另一侧同理。线序中的上集嵌套。设两者概率为 $p,q$，则替换前为 $\max(p,q)$，替换后为 $p+q-pq$，不会下降。对位串取正见证，对有限路径取严格分数测试，可尝试据此直接证明 (3.14)。推到可数路径需递增穷竭。该推导未做 Lean 验证。

**Heuristic · 第 132 页选取共同部分。** 给定历史参数上的两个概率核 $\kappa_1,\kappa_2$，取 $\lambda=\kappa_1+\kappa_2$。先试 mathlib 的 [Kernel.measurable_rnDeriv](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Probability/Kernel/RadonNikodym.lean#L236) 和 [withDensity_rnDeriv_eq](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Probability/Kernel/RadonNikodym.lean#L607)。以两个导数的最小值为密度得到共同核。逐个历史按哪个导数较小分成两块，可证它支配每个共同子测度。另一路可用 BicausalOT 对[具有给定边缘的耦合集合的闭性](https://github.com/MaxWellApexLab/BicausalOT-palomar/blob/3fe500ff64a75d7ab71b474d0c656d5471f62992/BicausalOT/DescriptiveSetTheory/CouplingsUHC.lean#L143)和可测选择。两条路线都要先由 Lemma 10.1(iii) 给出所需的正质量下界，再构造条件分解及独立残差，保留 $a=0<b$ 的情形。

## 5. 尚未覆盖的输入

**Heuristic · 工程结论。** 优先在 AEPLean 的 4.36.0 上试最小的一组源文件，核对导入、许可、定理参数和 `#print axioms`，再评估多元随机微积分。按此次登记目录和关键词检索，尚未找到可直接覆盖 DOV22、DV26、DZ25 的 Lean 输入。[Critical2DKPZ](https://palomar-registry.org/entry?id=PALOMAR-2026-10-28-000014&version=1) 研究二维临界聚合物，[Lee–Yin 的边缘普适性](https://palomar-registry.org/entry?id=PALOMAR-2026-11-22-000004&version=1) 比较实对称 Wigner 矩阵与 GOE。这些结论均无法给出第 171 页所需的 directed landscape 单点 GUE 律。保留[原依赖表](dependencies.md#1-三组-kpz-文献输入)的边界。
