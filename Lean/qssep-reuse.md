# Barraquand 的 QSSEPtoKPZ 对 Zongrui 稿有什么用

[返回评估](README.md) · [外部依赖](dependencies.md) · [173 页稿](../work/zongrui/Strong%20universality%20LPP%20173pgs.pdf) · 2026-12-13

**Heuristic · 建议先试 Doob 极大不等式。** 它直接服务第 135、141、151 页，还可以处理第 159、166 页的 Brownian 振幅。第二步用停时定理试做第 167 页的三路径估计。第 147 页若只需要子列表示，直接用 `skorokhod_subseq`。如已引入 AEPLean 的 Atlas 全序列版本，先复用那个版本，避免维护两套证明。

**Numerical · 核对范围。** [Palomar 登记](https://palomar-registry.org/entry?id=PALOMAR-2026-11-19-000020&version=1)对应[提交 786dab5](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/lakefile.toml)。本地检查的 `581e96d` 与它只差 README。[工具链](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/lean-toolchain)为 Lean 4.35.0，Lake 只直接依赖 mathlib v4.35.0。AEPLean 使用 4.36.0。本次核对了源码、定理签名和导入关系，未在本地编译，也未给 LPP 增加软件依赖。

## 1. 要移植多少源码

**Numerical · 逐个入口统计。** `QSSEPtoKPZ/` 下共 235 个 Lean 文件、62,587 行。表中每行包含入口自身及递归导入的本仓库文件，计注释和空行，排除 mathlib。各行有重叠。

| 模块，省略 `QSSEPtoKPZ.` | 文件 | 行 | 对应原稿 |
|---|---:|---:|---|
| [Martingales.Doob](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Martingales/Doob.lean#L99) | 3 | 803 | §§11–14，离散及连续时间的极大不等式 |
| [LimitPoints.Skorokhod](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/LimitPoints/Skorokhod.lean#L241) | 2 | 483 | §13，弱收敛后抽取几乎处处收敛的共同实现 |
| [WhiteNoise.Isonormal](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/WhiteNoise/Isonormal.lean#L299) | 1 | 335 | §12，有限维高斯正交分解 |
| [Martingales.Stopping](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Martingales/Stopping.lean#L406) | 6 | 2,152 | §§5、14，首次到达、有界停时取样和停后鞅 |
| [ItoIntegral.Basic](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/ItoIntegral/Basic.lean#L59) | 10 | 3,645 | §5，构造平方可积随机积分，等距与括号 |
| [ItoIntegral.Product](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/ItoIntegral/Product.lean#L205) | 25 | 9,525 | §5，局部化后的乘积公式 |
| [WhiteNoise.Levy](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/WhiteNoise/Levy.lean#L163) | 10 | 3,414 | §5，用确定线性括号识别实值鞅的增量 |

**Numerical · 合并后的规模。** 前三项共 **6 个文件、1,621 行**。加上停时共 **9 个文件、2,970 行**。单独选乘积公式和 Lévy 刻画，去重后共 29 个文件、10,787 行。以上数字衡量需要检查的源码量，不能直接从全稿的工作量估算中扣除。

## 2. 原稿中可以直接调用的部分

**Conditional · 以下以相应模块能在选定的 mathlib 版本编译、且满足其签名为条件。**

- **第 135、141 页。** [离散 Doob](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Martingales/Doob.lean#L99-L148) 给出非负下鞅和一般实值鞅的 $L^2$ 极大不等式，平方估计的常数为 4。第 135 页可对 $|M_k|^4$ 使用前者，得到 $\mathbb E\max_{k\le n}|M_k|^8\le 4\mathbb E|M_n|^8$。要用条件 Jensen 验证下鞅并给出高斯八阶矩。第 141 页对双边过程的两个半轴分别用后者，再用 Cauchy–Schwarz。Lean 结论使用非负扩展实数积分，需要转成文中的实值期望。
- **第 151、159、166 页。** [连续 Doob](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Martingales/Doob.lean#L272) 同时给出上确界的几乎处处可测性。可在二进区间证明 Brownian 运动的次线性增长。对方差率为 2 的 $B$，由独立增量和高斯矩母函数验证 $M_t=\exp(\theta(B_t-B_0)-\theta^2t)$ 满足 [IsCL2Mart](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Martingales/Defs.lean#L68-L72)。对正负两个方向用 [measure_exists_ge_le](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Martingales/Doob.lean#L334)，取 $\theta=u/(4T)$，由振幅至多是相对起点的最大绝对位移的两倍，得到 $\mathbb P(\operatorname{osc}_{[0,T]} B>u)\le 2e^{-u^2/(16T)}$，适用于 $u,T>0$。漂移项单独估计。这样可以省去这两处反射原理的调用。
- **第 147 页。** [skorokhod_subseq](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/LimitPoints/Skorokhod.lean#L241-L251) 只要求可分、可度量的 Borel 空间，不要求完备。取场和可数个截断变量 $(M_N,(C_{N,R})_{R\ge2})$ 的联合律，先证联合紧性并得到弱收敛子列，再调用此引理。第 151 页若要求整列依分布收敛，需要对每个子列再抽子列，或用 [Atlas 的整列版](dependencies.md#5-lean-软件依赖和本地复用)。第 51 页给定同一权重环境的条件耦合仍需分解定理。
- **第 142 页。** [exists_isonormal](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/WhiteNoise/Isonormal.lean#L299-L306) 在可分实 Hilbert 空间上构造协方差等于内积的高斯族 $W$。取 $\mathbb R^{2a}$ 的标准基 $(e_j)_{-a\le j<a}$，令 $h_i$ 是从 0 到 $i$ 的有向基向量和，$i<0$ 时取 $-\sum_{j=i}^{-1}e_j$。置 $u=(2a)^{-1/2}\sum_j e_j$。由 $\langle h_i,u\rangle=i/\sqrt{2a}$ 得 $G=W(u)$ 与残差向量 $(W(h_i-iu/\sqrt{2a}))_i$ 正交。要从联合高斯性推出整向量独立，再与独立的层间权重取乘积。库中线性等式对每组固定参数几乎处处成立，此处只需取有限次交。若已构造好文中的 Brownian 增量，直接做有限维投影也可省去这个模块。

## 3. 第 167 页可以尝试只用有界停时

**Heuristic · 本次提出的替代方案，尚未在 Lean 中验证。** 原稿只需要每侧三条路径保持弱序的概率上界。下述方法用库中的有界停时取样，避开强 Markov 性、碰撞后立刻穿越和行列式密度。库里没有这条三路径结论。

**Conditional · 给定三条独立、连续、方差率为 2 的 Brownian 运动。** 设 $d=13\eta>0$。把起点 $(-d,0,d)$ 扩至 $(-D,0,D)$，取 $D=2d$，保持各自的增量。原路径在 $[0,1]$ 保持弱序蕴含新路径在同一区间保持严格次序。记新路径为 $X_i$，$\tau$ 为首次相邻碰撞时间与 1 的最小值。

1. 令 $A(x)=\operatorname{sgn}(x_2-x_1)+\operatorname{sgn}(x_3-x_2)-\operatorname{sgn}(x_3-x_1)$。对 $0\le t<1$，记 $g_t(y)=2\Phi(y/(2\sqrt{1-t}))-1$，其中 $\Phi$ 为标准正态分布函数。用 $g_t$ 替换 $A$ 中三个符号函数，在 $X(t)$ 处求值得 $M_t$，并取 $M_1=A(X(1))$。
2. 每对路径的未来增量差都独立于三条路径在确定时刻 $t$ 的共同过去，方差为 $4(1-t)$，故 $M_t=\mathbb E[A(X(1))\mid\mathcal F_t]$。由 $|M_t|\le 3$ 和终点几乎必然无平局，$M$ 是几乎处处连续的平方可积鞅。
3. 对 $\max(X_1-X_2,X_2-X_3)$ 用 [isStoppingTime_hitTime](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Martingales/Stopping.lean#L120)，阈值取 0。若 $\tau<1$，碰撞使一项为零，另两项抵消，故 $M_\tau=0$。若 $\tau=1$，除去终点平局的零测集，$M_\tau=1$。由 [IsCL2Mart.condExp_stopped](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Martingales/Stopping.lean#L406-L415) 在 $0,\tau$ 取样，严格保持次序的概率等于 $M_0$。
4. 记标准正态密度为 $\varphi$。因 $|\varphi'(t)|\le D/\sqrt{2\pi}$ 对 $t\in[0,D]$ 成立，

$$
M_0=4\Phi(D/2)-2\Phi(D)-1
=2\int_0^{D/2}(\varphi(t)-\varphi(t+D/2))\,dt
\le \frac{D^3}{2\sqrt{2\pi}}.
$$

**Conditional · 应用范围。** 在原稿 Brownian 替换后的左右两侧独立条件下，相乘给出 $O(\eta^6)$。换回原测度仍需 (14.6)。Lean 试点须给出共同滤过下的条件正态公式、终点几乎处处连续性、首次碰撞的等号，以及把停时转到 `nullAug`。取连续路径空间可满足 `isStoppingTime_hitTime` 对每条路径连续的要求。

## 4. 第 5 节的随机微积分能省下哪些工作

**Conditional · 第 64–65 页，按原稿的两次换测度。** 仓库在 [DEVIATIONS.md](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/DEVIATIONS.md#L8) 中明确限定了随机微积分的范围。下表以在每个 $t_0<1$ 和适当的有界停时上先工作为条件。

| 证明环节 | 库里的入口 | 还要证明 |
|---|---|---|
| $N$ 维 Brownian 驱动 | [IsBrownianFamily](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Definitions.lean#L80) 与 [exists_isBrownianFamily](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/FiniteSystems/BrownianFamily.lean#L273) | 现成构造的指标是 $\mathbb Z\times\mathrm{Fin}\,2$，需限制到 $N$ 个坐标，核对共同滤过。方差率为 1。§13 的方差率为 2 的双边运动可优先沿用 AEPLean。 |
| 积分、等距、括号、停时截断 | [IsItoIntegrable](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/ItoIntegral/Basic.lean#L59)、[lintegral_stochInt_sq 及 hasBracket_stochInt](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/ItoIntegral/Basic.lean#L638-L677)、[stochInt_indicator_stoppingTime](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/ItoIntegral/Stopping.lean#L122) | 逐一证明被积函数联合可测且能在能量范数下用初等过程逼近。处理局部解拼接和 $t\uparrow1$ 的收敛。 |
| 两次乘积中漂移与括号抵消 | [IsItoProcessUpTo.mul](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/ItoIntegral/Product.lean#L205-L221) | 停时有确定上界，两个过程适应且每条路径连续。停止前须同时控制过程、漂移和扩散系数平方和。需处理只停止乘积中一个因子的情况，并证明换测度后的鞅性质。 |
| 识别新测度下的 Brownian 律 | [levy_setIntegral](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/WhiteNoise/Levy.lean#L163-L168) | 逐个线性投影先证明为平方可积真鞅，括号为 $\|\xi\|^2t$。再由条件特征函数得到向量增量的正态性与独立性。 |

**Heuristic · 是否走原路线。** 随机积分本身有相当完整的起点。剩下的重点是反向热方程的光滑正解、多元 $C^{1,2}$ Itô 公式、$\log L$ 与指数过程、能量尾界、两次换测度和终端一致可积性。优先比较[离散方案](support-lemma.md)需要额外证明的有限维估计，再决定是否移植乘积公式。

## 5. 适合参考的证明和保留的外部依赖

**Conditional · 按本稿所需的状态空间和量词。**

- 第 35 页可参考 [limPt_lintegral_le_of_tendsto](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/LimitPoints/Prop71Fatou.lean#L40-L62)。在弱收敛和沿收敛点列的下极限不等式下，它把非负函数积分的统一上界传给极限。整份文件会引入 90 个文件、25,945 行，宜只摘出通用引理。第 152 页要另证一致可积性。
- 第 146–147 页可借鉴 [isCompact_pathCptModulus](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Tightness/PathCompact.lean#L136)。原定理在 $C([0,T],\mathbb R)$ 上。LPP 需要在四变量区域 $\{s<t\}$ 的每个紧集 $K_R$ 上证明等度连续，再拼合各限制。[aldous_modulus](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ/blob/786dab5c28d5213ac0718f1f2e212dfda9954339/QSSEPtoKPZ/Martingales/Aldous.lean#L87) 要求适应的一参数实值过程及停时增量估计。
- 在本仓库中没有找到 §§9–11 所需的条件密度对的共同子测度和迭代耦合，也没有找到可直接交付的 Airy sheet、指数 LPP 到 directed landscape 的环境耦合、KPZ fixed point 刻画或 GUE Tracy–Widom 识别。仍保留[三组 KPZ 文献输入](dependencies.md#1-三组-kpz-文献输入)。

**Heuristic · 最小验收。** 先在原版本检查下列入口，再对齐 AEPLean 所用版本，用第 141 页两侧离散最大值的期望界作为第一个应用测试。若要复制源码，保留 Apache-2.0 许可与来源，记录修改。[仓库说明](https://github.com/guillaumebarraquand/1particleQSSEPtoKPZ#layout)区分了供 comparator 使用的含 `sorry` 的命题文件与 `Solution.lean` 的证明。这里直接导入所需模块，并检查签名中的显式假设。以下为待执行的核验代码。

~~~lean
import QSSEPtoKPZ.Martingales.Doob
import QSSEPtoKPZ.Martingales.Stopping
import QSSEPtoKPZ.LimitPoints.Skorokhod
import QSSEPtoKPZ.WhiteNoise.Isonormal

#check QSSEPtoKPZ.lintegral_iSup_sq_le_of_martingale
#check QSSEPtoKPZ.IsCL2Mart.condExp_stopped
#check QSSEPtoKPZ.skorokhod_subseq
#check QSSEPtoKPZ.exists_isonormal
#print axioms QSSEPtoKPZ.lintegral_iSup_sq_le_of_martingale
#print axioms QSSEPtoKPZ.IsCL2Mart.condExp_stopped
#print axioms QSSEPtoKPZ.skorokhod_subseq
#print axioms QSSEPtoKPZ.exists_isonormal
~~~
