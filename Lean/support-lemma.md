# Lemma 5.1 的依赖能否降到有限概率和 CLT

[返回评估](README.md) · [外部输入](dependencies.md) · [原稿第 63–65 页](../work/zongrui/Strong%20universality%20LPP%20173pgs.pdf#page=63)

**Heuristic · 备选证明草案。** 以下是针对形式化成本提出的改写，尚无 Lean 验证或独立审稿。只尝试替换第 64–65 页的连续时间变测度。第 63 页的确定性半凸估计仍须证明。§§13–14 的 Brownian 运动不受影响。

## 1. 目标与两个极限的顺序

**Conditional · 假设第 63 页的半凸估计成立。** 对第 $j$ 个最大值，记维数为 $N=N_j\ge1$，线性系数都属于 $[0,\varepsilon_j]$，且 $\varepsilon_j\log(2+N_j)\to0$。令 $Y_j:\mathbb R^N\to\mathbb R$ 表示把各权重换成 $F^{-1}(\Phi(x_i))$ 后的仿射最大值。条件 (B) 保证 $Y_j$ 连续。设 $G_N$ 服从标准高斯律 $\gamma_N$，且 $Y_j(G_N)$ 依分布收敛到非常数随机变量 $Y$。

反设 $q=\operatorname{ess\,sup}Y<\infty$。固定 $s=1/8$，取 $r<q$ 使 $\mathbb P(Y<r)>0$。第 63 页给出对所有 $R\ge1$ 和 $x,y\in(-\infty,R]^N$，有

$$
Y_j((1-s)x+sy)\le (1-s)Y_j(x)+sY_j(y)+K\varepsilon_j(1+R^2)\|x-y\|_2^2,
$$

其中 $K$ 与 $j,N,R$ 无关。下文先固定 $j$ 让每个坐标所用的比特数 $m$ 趋于无穷，最后才令 $j\to\infty$。这样只需固定维数的中心极限定理。

## 2. 在同一空间构造两个符号串

**Conditional · 有限步估计。** 对长度 $Nm$ 的串 $X$，令 $S_m(X)\in\mathbb R^N$ 的第 $k$ 个坐标为第 $k$ 块连续 $m$ 项之和除以 $\sqrt m$。记 $p_m$ 为独立公平符号串在 $Y_j(S_m(X))<r$ 上的概率。两次使用开集的 Portmanteau 不等式，先对 $j$ 选取充分大的下界，再对每个这样的 $j$ 选取充分大的 $m$，得 $p_m\ge p_0>0$，其中 $p_0$ 可取 $\mathbb P(Y<r)/4$。

在 $P_m$ 下逐位生成 $W,B\in\{-1,1\}^{Nm}$。令 $W$ 服从公平串给定上述事件的条件律，令 $B$ 服从原公平串的律。给定两串截至第 $i-1$ 位的历史 $\mathcal F_{i-1}$，取 $W_i$ 的偏置 $a_i$ 为条件串按自身前缀确定的下一位均值。用同一个新均匀数，分别按阈值 $(1+a_i)/2$ 和 $1/2$ 生成 $W_i$ 和 $B_i$。于是

$$
P_m(W_i\ne B_i\mid\mathcal F_{i-1})=|a_i|/2,\qquad
E_{P_m}(W_i B_i\mid\mathcal F_{i-1})=1-|a_i|.
$$

写 $D=\sum_{i=1}^{Nm} a_i^2$。逐项相乘条件概率可得 $\prod_i(1+a_iW_i)=1/p_m$，在 $P_m$ 下几乎处处成立。在零概率分支把负幂设为零。单步计算给出

$$
E_{P_m}[(1+a_iW_i)^{-1/2}\mid\mathcal F_{i-1}]
=\frac{\sqrt{1+a_i}+\sqrt{1-a_i}}2
\le e^{-a_i^2/8}.
$$

最后一个不等式可由平方后使用 $\sqrt{1-a_i^2}\le 1-a_i^2/2$ 得到。逐步条件化得 $E_{P_m}e^{D/8}\le p_m^{-1/2}$。特别地，$D$ 的前两阶矩有只依赖 $p_0$ 的界。

把 $W_i-B_i$ 写成 $a_i$ 与鞅差之和。每块漂移和除以 $\sqrt m$ 后的平方至多为块内的 $\sum a_i^2$，鞅差的条件二阶矩至多 $2|a_i|$。用正交性和 Cauchy–Schwarz 得

$$
E_{P_m}\|S_m(W)-S_m(B)\|_2^2
\le 2E_{P_m}D+4\sqrt{N E_{P_m}D/m}.
$$

## 3. 让中间点重新趋于高斯

**Conditional · 离散变测度。** 取 $\lambda_i=s a_i/(1-s|a_i|)$，有 $|\lambda_i|\le |a_i|/7$。定义

$$
Z=\prod_{i=1}^{Nm}(1-\lambda_i B_i),\qquad dQ_m=Z\,dP_m,\qquad C_i=(1-s)B_i+sW_i.
$$

每个因子的条件均值为一，故 $E_{P_m}Z=1$。因子的条件四阶矩为 $1+6\lambda_i^2+\lambda_i^4\le e^{6\lambda_i^2}$。迭代得 $E_{P_m}[Z^4e^{-6\sum_i\lambda_i^2}]\le1$。由 Cauchy–Schwarz 和 $6/49<1/8$，

$$
E_{P_m} Z^2\le (E_{P_m}e^{6D/49})^{1/2}\le p_m^{-1/4}.
$$

因此 $E_{Q_m}D$ 也有只依赖 $p_0$ 的界。给定过去，变测度只将当前位的联合律乘以 $1-\lambda_i B_i$。所选的 $\lambda_i$ 恰好给出

$$
E_{Q_m}[C_i\mid\mathcal F_{i-1}]=sa_i-\lambda_i(1-s|a_i|)=0.
$$

此时 $B_i$ 的条件均值为 $-\lambda_i$。用只依赖过去、当前 $B_i$ 和额外独立随机数的核，把它耦合到条件公平的符号 $\xi_i$，使条件失配概率为 $|\lambda_i|/2$。该核可通过把概率较大一侧多出的 $|\lambda_i|/2$ 质量翻转来实现。依序扩张后，给定包括先前 $\xi$ 的历史，未来两串的条件律不变，$\xi_i$ 仍条件公平。因此 $\xi$ 是独立公平串。

由 $Q_m(W_i\ne B_i\mid\mathcal F_{i-1})\le (1+1/7)|a_i|/2$ 和上述耦合，$C_i-\xi_i$ 是条件二阶矩至多 $4|a_i|$ 的鞅差。再次按块用正交性得

$$
E_{Q_m}\|S_m(C)-S_m(\xi)\|_2^2\le 4\sqrt{N E_{Q_m}D/m}\longrightarrow0.
$$

固定 $N$，由独立块的 CLT 及依概率趋零的误差可知 $Q_m$ 下 $S_m(C)\Rightarrow G_N$。

## 4. 只传递尾概率

**Conditional · 极限步骤。** 取 $U>q$ 和 $h>0$ 充分接近 $q$ 和 $0$，使 $t=(1-s)U+sr+h<q$。记 $B_m=S_m(B)$、$W_m=S_m(W)$。在 $P_m$ 下有 $Y_j(W_m)<r$。令 $E_R$ 为 $B_m,W_m$ 中至少一个坐标大于等于 $R$ 的事件。用半凸估计、Markov 不等式及 $Z$ 的二阶矩界得

$$
Q_m\{Y_j(S_m(C))>t\}
\le p_0^{-1/8}
\left(
P_m\{Y_j(B_m)\ge U\}+P_m(E_R)
+\frac{K\varepsilon_j(1+R^2)}{h}E_{P_m}\|W_m-B_m\|_2^2
\right)^{1/2}.
$$

条件律的定义给出 $P_m(E_R)\le(1+p_0^{-1})P_m(\max_i B_{m,i}\ge R)$。先令 $m\to\infty$，左侧用开集下界，右侧用闭集上界。得到

$$
\mathbb P\{Y_j(G_N)>t\}
\le p_0^{-1/8}
\left(
\mathbb P\{Y_j(G_N)\ge U\}
+(1+p_0^{-1})N e^{-R^2/2}
+K'(p_0)\varepsilon_j(1+R^2)/h
\right)^{1/2}.
$$

可将 $\varepsilon_j$ 增大 $1/(j\log(2+N_j))$ 保证其为正。对充分大的 $j$，取 $R^2=4\log((2+N_j)/\varepsilon_j)$。由于 $\varepsilon_j\log(2+N_j)\to0$，最后两项趋于零。第一项由 $U>q$ 和闭集上界趋于零。再用开集下界得 $\mathbb P(Y>t)=0$，与 $t<q$ 矛盾。

**Heuristic · Lean 验收重点。** 首先在任意固定长度的符号串上验证两次条件耦合、指数矩与 $Z$ 的二阶矩。再单独验证固定维数的块 CLT 和两次 Portmanteau 推论。只有这两部分和第 63 页的半凸估计都完成，才可在 Lemma 5.1 的依赖表中删去该处的随机积分输入。
