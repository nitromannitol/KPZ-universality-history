# The ordinary scale from a single stationary first moment

Take the uniform model at any horizontal mean $a>1/2$ with the notation of [the covariance estimates](variation.md). In particular $S(i,n)$ is the centered horizontal sum of length $n$ at $i$, $v(n)$ is its variance and $\Lambda(n)$ is the scale in [20, (PF1)](../../results/20-profile/proof.md). Constants are uniform on a fixed compact interval of means in $(1/2,\infty)$. The claims have author status pending check.

**Theorem 1.** Proved. There is a finite $C$ such that for every integer $n\geq1$,
$$
 \Lambda(n)\leq C\exp(C\sqrt{\log(2n)})\,\mathbb E|S(0,n)|.
 \tag{MF1}
$$
For every finite $p\geq1$, there is a constant $C_p$ such that
$$
 \max_{1\leq k\leq n}\|S(0,k)\|_p
 \leq C_p \exp(C\sqrt{\log(2n)})\,\mathbb E|S(0,n)|.
 \tag{MF2}
$$
Also, increasing $C$ if necessary, for all $1\leq m\leq n$,
$$
 \begin{aligned}
 \frac{|2 C(m,n)+v(m)|}{v(n)}
     &\leq C\frac{m}{n}\exp(C\sqrt{\log(2n)}),\\
 \frac{n}{v(n)}\sum_{j=n}^{2n}|\operatorname{Cov}(I_0,I_j)|
     &\leq C\exp(C\sqrt{\log(2n)}).
 \end{aligned}
 \tag{MF3}
$$
In particular $v(n+1)/v(n)\to1$.

The method of comparing a short sum to its translate by several periods is from [the period argument in the nondegeneracy report](../nondegeneracy/period.md). Here the two sums couple to independent copies by [the resampling estimate (VX3)](tube.md). For the remaining dependence on shorter lengths we use [20, Step 6 of Theorem 1](../../results/20-profile/proof.md) with an iteration ratio depending on the tested length.

## Proof

**Step 1. Removing the shorter first moments, proved.** For $m\geq1$ let $H(m):=\mathbb E\max_{0\leq i\leq m}(-S(0,i))$, using $S(0,0)=0$. By [20, (PF11)](../../results/20-profile/proof.md), $H(m)\asymp\Lambda(m)$. For fixed $n$ put
$$
 M:=\max_{1\leq i\leq2n}\mathbb E|S(0,i)|,\qquad
 r:=\lceil\exp(\sqrt{\log(2n)})\rceil .
$$
For $1\leq k\leq n$ choose, when $k/r\geq w_1$, the last dyadic height $h$ with $w:=w_h\leq k/r$. We have $w\geq c k/r$ by [19, (TU6)](../../results/19-tilts/basic.md) and $w_h\to\infty$ by [20, Step 1](../../results/20-profile/proof.md). Apply the averaging inequality preceding (PF14) in 20. Since $k+w\leq2n$, it gives
$$
 H(k)\leq 2 A_h+\frac{k+w}{w}M
       \leq C_0 H(\lfloor k/r\rfloor)+C_0 r M .
$$
The second bound uses $A_h\leq C H(w_h)$ from (PF4) and (PF11), and monotonicity of $H$. When $k/r<w_1$ use $H(k)\leq k\,\mathbb E|S(0,1)|\leq C r M$ since $w_1$ is uniformly bounded. Starting at $n$, at most $1+\log n/\log r$ iterations suffice. Thus for a fixed $C_1$,
$$
 \Lambda(n)\leq C_1 e^{C_1\sqrt{\log(2n)}} M .
 \tag{MF4}
$$

**Step 2. Comparison over several periods, proved.** Fix $1\leq i\leq2n$ and an integer $R\geq16$. By additivity and stationarity,
$$
 \mathbb E|S(0,i)-S(Rn,i)|
 =\mathbb E|S(0,Rn)-S(i,Rn)|
 \leq 2R\,\mathbb E|S(0,n)|.
$$
Take $D=\lfloor Rn/4\rfloor$. The two length $i$ intervals have distance greater than $2D$ and $2n\leq D$. By [the independent coupling (VX3)](tube.md) with maximum length $2n$ and by (PF2), they couple to independent copies $Y,Y'$ with
$$
 \mathbb E\left[|Y-S(0,i)|+|Y'-S(Rn,i)|\right]
 \leq C_2\Lambda(n)R^{\beta-1}.
$$
Here $\beta<1$ is the exponent of (PF2). Since both are centered, conditional Jensen gives $\mathbb E|S(0,i)|=\mathbb E|Y|\leq\mathbb E|Y-Y'|$. Thus
$$
 M\leq 2R\,\mathbb E|S(0,n)|+C_2\Lambda(n)R^{\beta-1}.
 \tag{MF5}
$$
Choose $R=\lceil16\exp(C_3\sqrt{\log(2n)})\rceil$ with $C_3$ large enough that
$$
 C_1C_2 e^{C_1\sqrt{\log(2n)}} R^{\beta-1}\leq1/2 .
$$
Combining (MF4) and (MF5) and absorbing this contribution proves (MF1).

**Step 3. Consequences, proved.** Equations (PF2) and (PF3) of 20 give the left side of (MF2) bounded by $C_p\Lambda(n)$. For (MF3) use (MF1), Cauchy–Schwarz and [the two estimates (VC1)](variation.md). The variance is positive since the first weight contributes an independent uniform to the uncentered sum. With $m=1$ the first numerator is $|v(n+1)-v(n)|$, proving the limit.

## What remains

The factor in (MF1) is smaller than every positive power of $n$ up to a constant. Its boundedness is open here. Equations (MF1)–(MF3) do not bound $v(n)/n$ or decide the all-length lower covariance estimate [05, (B4)](../../results/05-slab/proof.md).
