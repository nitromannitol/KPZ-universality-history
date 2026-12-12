# Frequency bounds from the marked profile scores

Use the signed antidiagonal gaps $Z_i$ of [Theorem 6](antidiagonal.md), and assume the linear horizontal variance bound (M10) of [Theorem 34](marked.md). Write $w_A(\theta)$ for the spectral density of $(Z_i)_{i\in\mathbb Z}$ with respect to $d\theta/(2\pi)$ on $[-\pi,\pi]$, given for example by (I7) of [Theorem 33](isometry.md). We use the terminal index $K_{s,r}(i)$ and its seam $L_r$ defined in [Theorem 19](seams.md). For dyadic $r$ and integer $b$, write $a_r(b)=b+\lfloor t r\rfloor$ and $L_{r,b}=L_r(a_r(b))$.

## Theorem 35. Uncertainty given the exterior

Author proof conditional on (M10), [Theorem 28](quadratic.md) and [Theorem 34](marked.md). There are $0<\epsilon<1/2$ and $C<\infty$ such that
$$
 \begin{split}
 w_A(\theta)&\geq C^{-1}|\theta|^{1/2-\epsilon}
            \quad\text{for a.e. }-\pi\leq\theta\leq\pi,\\
 \mathbb E\left[
 \operatorname{Var}\left(\sum_{i=1}^n Z_i\,\middle|\,Z_i:\ i\leq0\text{ or }i>n\right)^{-1}\right]
      &\leq C n^{-1/2-\epsilon}\qquad(n\geq9).
 \end{split}
 \tag{M15}
$$
In particular the expected conditional variance is at least $C^{-1} n^{1/2+\epsilon}$, even when all exterior increments are observed.

**Step 1. One weighted step of the seam construction, proved under (M10).** Fix a finite sequence $(c_b)$, with $\widehat c(\theta)=\sum_b c_b e^{i b\theta}$. The sequence can be complex by linearity. Use the tags
$$
 g_j=\sum_b c_b\left[
   \mathbf1_{\{j\leq a_r(b)\}}
   -\mathbf1_{\{K_{r,2r}(j)\leq a_{2r}(b)\}}\right]
$$
at level $r$. They are measurable given $\mathcal F_r$ and have finite deterministic support since $j\leq K_{r,2r}(j)\leq j+r$. Denote the score in (M14) for these tags by $D_r(c)$. For any bounded smooth test $F$ of finitely many gaps with bounded derivatives, or any finite linear combination of the gaps, the step argument of (S6) gives
$$
 \mathbb E[D_r(c)F(Z)]
  =\sum_b c_b\,\mathbb E[
       \partial_{L_{r,b}}F(Z)-\partial_{L_{2r,b}} F(Z)] .
 \tag{M16}
$$
Indeed taking the difference of two adjacent terminal tags pulled back along the maximizing paths gives the gap derivative, using monotonicity of the maps of the starting columns. The score bound (M14) holds for complex tags by applying it to both real and imaginary parts.

Fix $r/2\leq s<r$ and put
$$
 \ell=\big|K_{s,2r}(0)-K_{s,r}(0)-
             (\lfloor2tr\rfloor-\lfloor tr\rfloor)\big|,\qquad
 P=P_{p_s(0)} .
$$
By translating each initial column to zero, as in (S8), and then using Parseval,
$$
 \begin{split}
 &\sum_i \mathbb E\big[(P_{p_s(i)}+r^{-10})|g_{K_{s,r}(i)}|^2\big]\\
 &\qquad=
 \int_{-\pi}^{\pi}|\widehat c(\theta)|^2\,
  \mathbb E\left[(P+r^{-10})\left|\sum_{j=0}^{\ell-1}e^{i j\theta}\right|^2\right]
  \frac{d\theta}{2\pi}.
 \end{split}
 \tag{M17}
$$
To see this, after translation the two cutoffs in the index $b$ differ by $\ell$, using composition of the arrival maps. The sum over $b$ is an interval sum of the coefficients of length $\ell$, up to sign. As $i$ ranges through all integers these intervals range over every translation. Parseval gives (M17), including $\ell=0$.

By (Q1) with $p=2$, the first entrance on row $m$ from zero has centered displacement of $L^{5/2}$ norm at most $C m^{2/3}\log^6(2m)$. For level $l$ choose $m=\lfloor(1-t)l\rfloor$. At first entrance on row $m$ the total number of steps differs from $l$ by at most the absolute centered displacement plus $C_t$. Moving on the same path to level $l$ changes the horizontal coordinate by at most that many units. Bounded $l$ cost only a constant. Thus
$$
 \|K_{0,l}(0)-tl\|_{5/2}\leq C(1+l)^{2/3}\log^6(2+l),\qquad
 \|\ell\|_{5/2}\leq C r^{2/3}\log^6(2r)
$$
by two applications and stationarity. Hölder with exponents $5,5/4$ and (M13) now bound the expectation in (M17) by
$$
 C r^{-\gamma_0/5}
       \min\{r^{4/3}\log^{12}(2r),\,|\theta|^{-2}\}.
$$
Here $|\sum_{j<\ell}e^{ij\theta}|\leq\min(\ell,\pi/|\theta|)$. Combining (M14) and (M17), choose $\delta=\gamma_0/10$ to obtain
$$
 \mathbb E|D_r(c)|^2
 \leq C\int_{-\pi}^{\pi}|\widehat c(\theta)|^2\,
       r^{-1-\delta}\min\{r^{4/3},|\theta|^{-2}\}\,\frac{d\theta}{2\pi}.
 \tag{M18}
$$
This absorbs all logarithms in the constants.

**Step 2. The full score, proved under (M10).** The scores are orthogonal on distinct dyadic steps, since each depends only on levels at least $r/2$ and is centered given the levels at least $r$. Sum (M18) over dyadic $r\geq8$, splitting at $|\theta|^{-3/2}$. The two geometric sums give an $L^2$ limit $D(c)$ with
$$
 \mathbb E|D(c)|^2\leq C\int_{-\pi}^{\pi}
      |\widehat c(\theta)|^2 |\theta|^{-1/2+\epsilon}\frac{d\theta}{2\pi},
 \qquad \epsilon=3\delta/2 .
 \tag{M19}
$$
For each fixed test,
$$
 \mathbb E[D(c)F(Z)]=\sum_b c_b\,\mathbb E[\partial_{L_{8,b}}F(Z)] .
 \tag{M20}
$$
In fact (M16) telescopes. The terminal derivative has expectation tending to zero since $L_{r,b}=i$ requires distinct level-$r$ arrivals for paths from $i$ and $i+1$, whose probability tends to zero by [11, (BA1)](../../results/11-basins/proof.md). Only finitely many coefficients and tested coordinates are involved.

**Step 3. The spectral bound, proved under (M10).** The sequence $\lambda_i=P\{L_{8,0}=i\}$ has finite support in $[\lfloor8t\rfloor-8,\lfloor8t\rfloor]$ and sums to one. For $F(Z)=\sum_j \overline{c_j} Z_j$, (M20) gives $\mathbb E[D(c)F]=\sum_{b,j}c_b\overline{c_j}\lambda_{j-b}$. Therefore
$$
 \left|\int |\widehat c|^2\widehat\lambda\,\frac{d\theta}{2\pi}\right|^2
 \leq C
 \left(\int |\widehat c|^2|\theta|^{-1/2+\epsilon}\frac{d\theta}{2\pi}\right)
 \left(\int |\widehat c|^2 w_A\,\frac{d\theta}{2\pi}\right)
$$
by (M19) and Cauchy–Schwarz. The density is even since the increments are real. Fejér kernels centered at common Lebesgue points may be used for $|\widehat c|^2$ as in [REPORT, (J6)](REPORT.md). This proves the spectral inequality of (M15) near zero by continuity and $\widehat\lambda(0)=1$. Away from zero use $w_A(\theta)\geq |1-e^{i\theta}|^2/12$ a.e., since each gap is a difference of two fresh weights plus a function of all higher levels, by (U1) of [Proposition 20](tworays.md).

**Step 4. Conditioning on both sides, proved under (M10).** Choose $c_b=1$ when $[b+\lfloor8t\rfloor-8,b+\lfloor8t\rfloor]$ is contained in $[1,n]$, and zero otherwise. These indices form an interval of $N=n-8$ consecutive integers. From (M19), splitting the integral at $1/N$ and using $|\widehat c|\leq\min(N,\pi/|\theta|)$, we have $\mathbb E D(c)^2\leq C N^{3/2-\epsilon}$. Let $X=\sum_{i=1}^n Z_i$ and let $\mathcal O$ observe all exterior gaps. Since every relevant $L_{8,b}$ belongs to $[1,n]$, (M20) applied to tests of $X$ times bounded smooth exterior cylinder tests gives
$$
 \mathbb E[D(c)\mid\mathcal O]=0,\qquad
 \mathbb E[D(c)X\mid\mathcal O]=N.
$$
Use truncation and the finite second moments of $D(c),X$ to justify the linear test of $X$, and density of smooth cylinder tests as in [Theorem 19, Step 5](seams.md). Conditional Cauchy–Schwarz yields $N^2\leq\mathbb E[D(c)^2\mid\mathcal O]\operatorname{Var}(X\mid\mathcal O)$. Take expectations after division by the conditional variance, necessarily positive almost surely. Since $N\geq n/9$ for $n\geq9$, this proves (M15). $\square$

## First gap

The second inequality gives a power lower bound on the part of a block sum not predictable even from exterior observations on both sides. A bound on the complementary predictable part of the required order does not follow. In particular the unconditional lower variance in [17](../../results/17-variance-power/proof.md) concerns a different variance.
