# The quadratic terminal cost and endpoint tails

We strengthen [Theorem 27](segments.md) to a quadratic cost for the *actual* terminal displacement and to weak moments at the indicated endpoints. Keep the notation $R_x^m(j)$, $U_x^m$, $K_m,J_m,H_m,F_m$, $p,s_m,a_m,g_m$ from that note. For a random variable $V$ write
$$
 \|V\|_{p,\infty}=\sup_{u>0}u\,\mathbb P\{|V|>u\}^{1/p}.
$$
Use the same first hypothesis there. In the second hypothesis one may now assume just
$\|M_n\|_{p,\infty}\leq C\sqrt n$, $2<p\leq3$.

## Theorem 28. Endpoint bounds

Author claim under the stated assumptions. Set $\alpha=3p/2$ and $\gamma=3p/4$. Then
$$
 \begin{aligned}
 \|K_m-\rho m\|_{\alpha,\infty}+
 \|J_m-\rho m\|_{\alpha,\infty}&\leq C s_m,\\
 \|H_m\|_{\gamma,\infty}+
 \|F_m(K_m)\|_{\gamma,\infty}+
 \|F_m(J_m)\|_{\gamma,\infty}&\leq C a_m.
 \end{aligned}
 \tag{Q1}
$$
There is a fixed $\kappa>0$ such that for every integer $a$, $0<d\leq m$,
$$
 \mathbb P\left\{
 \begin{array}{c}
 \exists x\in[a,a+d]\cap\mathbb Z,\ j\geq x,\ e=j-x-\rho m:\\
 d\leq |e|\leq m,\qquad R_x^m(j)\geq-\kappa e^2/m
 \end{array}\right\}
 \leq C (d/s_m)^{-\alpha}.
 \tag{Q2}
$$
The constraint $|e|\leq m$ matters. A quadratic loss would eventually exceed the linear shape cost at arbitrarily remote columns. All conclusions of (T1) follow from (Q1).

### Step 1. Inputs and a terminal estimate, proved conditionally

Use (T3) and (T4), with the latter in weak $p$ norm for case 2. Indeed (T3) there follows by taking any strictly intermediate moment between 2 and $p$ for the profile assumption. Write $P_m(d)$ for the left side of (Q2) and $T_m(d)$ for the sum of the two probabilities of $|K_m-\rho m|\geq d$, $|J_m-\rho m|\geq d$. We will prove by induction, with one large constant $L$,
$$
 P_m(d)\leq \tfrac18 L(d/s_m)^{-\alpha}\quad (0<d\leq m),\qquad
 T_m(d)\leq L(d/s_m)^{-\alpha}\quad(d>0).
 \tag{Q3}
$$
All constants below, other than $L$, are independent of $L\geq 8$. They may depend on the fixed parameters of the model and on $p$.

Suppose for one of the two columns $I_m=J_m,K_m$ that its part of the second bound holds through $d=m$. Then for $y\geq1$,
$$
 \mathbb P\{|F_m(I_m)|\geq y a_m\}
 \leq C(1+L^{1/4})y^{-\gamma}.
 \tag{Q4}
$$
For the central interval $|I_m-\rho m|\leq s_m$ with displacement at most $m$, use the weak $p$ profile bound at radius $\min(s_m,m)+1$. For dyadic annuli $D\leq|I_m-\rho m|<2D$ starting at $D=s_m$ through $m$, put $X=D/s_m$. Each probability is bounded by
$$
 \min\{L X^{-\alpha},\ C X^{p/2} y^{-p}\}.
$$
Sum the second bound below $X=(L y^p)^{1/(2p)}$ and the first above. The two geometric sums are $O(L^{1/4}y^{-3p/4})$. For displacements beyond $m$ use the tails smaller than every power proved in Step 5 of Theorem 27, directly from [09](../../results/09-labels/proof.md) and the ordinary concentration. The norm of $F_m(I_m)$ on these events is bounded uniformly in every finite power by Cauchy–Schwarz on dyadic annuli and the linear bound on all norms of a profile maximum by the unit moments. This proves (Q4).

From (T3) at $\gamma<3$ and
$$
 U_0^m-F_m(J_m)\leq H_m\leq U_0^m-F_m(K_m)
$$
we get
$$
 \mathbb P\{|H_m|\geq y a_m\}\leq C(1+L^{1/4})y^{-\gamma}\qquad(y>0)
 \tag{Q5}
$$
under (Q3) at that height. The lower tail alone follows using just the bound for $J_m$.

### Step 2. Estimates to use at a smaller height, proved conditionally

Fix an integer $k\geq2$ to be chosen large. Take $m$ sufficiently large, $l=\lfloor m/k\rfloor$ or $\lceil m/k\rceil$, $s_m\leq D\leq C_0 m$, $C_0=2+2\rho$. Let $I$ be any deterministic interval of width at most $6D$ and set $X=D/s_m$. If (Q3) holds at height $l$, then
$$
 \mathbb P\left\{\sup_{x\in I\cap\mathbb Z}U_x^l>
          \frac{\kappa D^2}{20k m}\right\}
 \leq C_{k,\kappa}(1+L^{1/4})X^{-\alpha}.
 \tag{Q6}
$$
Use the bound by two conditional expectations in Step 3 of Theorem 27. For the first take (Q5) at $l$, using $D^2/m\geq a_m X^2$ and $a_l\leq a_m$. For the second use the weak $p$ version of (T4) and $D^2/m\geq g_m\sqrt D\, X^{3/2}$. These two comparisons both follow from $s_m^{3/2}\geq m g_m$. For a weak $r$ moment, $r>1$, the estimate for conditional expectations uses
$$
 \mathbb P\{|\mathbb E[V\mid\mathcal G]|>w\}
 \leq (2/w)\mathbb E[|V|\mathbf1_{\{|V|>w/2\}}]
 \leq C_r w^{-r}\|V\|_{r,\infty}^r .
$$
Since $2\gamma=3p/2=\alpha$ this proves (Q6).

Another estimate holds without using (Q3). Given $\delta>0$, we can first choose $\kappa>0$ sufficiently small and then $X_0$ sufficiently large so that whenever $X\geq X_0$,
$$
 \mathbb P\left\{\begin{array}{c}
 \exists x\in I\cap\mathbb Z,\ j\geq x:\\
 |j-x-\rho l|\geq D/(8k),\qquad R_x^l(j)\geq-5\kappa D^2/m
 \end{array}\right\}\leq\delta .
 \tag{Q7}
$$
In fact use the argument of (T5), with cells of width at most $D/(32k)$ and stationary exits from deterministic cell endpoints $b$. Failures where $|K_l^b-b-\rho l|>D/(16k)$ cost at most $C_k X^{-1}$ by (T3). Failures where the maximum of $|S(x,b)|$ in the cell exceeds $\kappa D^2/m$ cost at most $C_{k,\kappa}X^{-\alpha}$ by (T4). Crossing as in (T5) then gives a fixed-start displacement at least $D/(16k)$ in magnitude at reward at least $-6\kappa D^2/m$. Take the tilt $\lambda=\sqrt\kappa D/m$, small enough uniformly since $D\leq C_0 m$. The bound for the two tilted maxima there and (T3) give probability at most
$$
 C_k\,\frac{a_m+\kappa D^2/m}{(\sqrt\kappa D/m)D}
 \leq C_k(\kappa^{-1/2}X^{-2}+\sqrt\kappa)
$$
in each cell. Summing over a bounded number depending on $k$ proves (Q7).

Finally shrink $\kappa$, if necessary before fixing $X_0$, so that candidates in (Q7) with $|j-x-\rho l|>l$ have probability at most $C_k e^{-c_k m}$. Indeed $5\kappa D^2/m\leq 5\kappa C_0^2m$ and $l\geq m/(2k)$. For displacements at least $l$ the quadratic and far linear shape bounds give a cost at least $c(j-x+l)$, so this follows from (M3) and summation over the starts and endpoints.

### Step 3. The deterministic splitting rule, proved

Split the rows into $k$ successive slabs of heights $l_i=\lfloor m/k\rfloor$ or $\lceil m/k\rceil$. For a candidate path for (Q2) let $e_i$ be its horizontal displacement in slab $i$ minus $\rho l_i$, from one first entrance to the next. Let $R_i$ be its actual centered reward in that slab, so $\sum_i R_i\geq-\kappa(\sum_i e_i)^2/m$. Since the complete displacement satisfies $|\sum_i e_i|\leq m$, monotonicity of the columns gives
$$
 d\leq D_*=\max_{1\leq j\leq k}\left|\sum_{i=1}^j e_i\right|\leq C_0 m.
$$
Group by the dyadic value $D=d,2d,4d,\ldots$ with $D\leq D_*<2D$. The initial column of each slab lies in the deterministic interval of radius $3D$ around $a+\rho(l_1+\cdots+l_{i-1})$. Assume every slab maximum from its interval is at most $\kappa D^2/(20k m)$. Therefore every $R_i\geq-5\kappa D^2/m$, by subtracting the other positive rewards.

Let $A=\{i: |e_i|\geq D/(8k)\}$, $w_i=l_i/m$ and $b=\sum_{i\notin A}w_i$. Since $w_i\geq1/(2k)$, $\sum_{i\notin A}|e_i|\leq bD/4$. In particular $A$ is nonempty. We claim that at least one $i\in A$ satisfies
$$
 R_i\geq-\kappa e_i^2/l_i .
 \tag{Q8}
$$
Indeed $\sum_{i\in A}|e_i|\geq D_*(1-b/4)$, so by Cauchy–Schwarz
$$
 \sum_{i\in A}e_i^2/l_i
 \geq \frac{D_*^2}{m}\frac{(1-b/4)^2}{1-b}
 \geq \frac{D_*^2}{m}(1+b/2).
$$
The total reward outside $A$ is at most $\kappa bD^2/(10m)$ since there are at most $2kb$ such slabs. If (Q8) failed at every index of $A$, the total reward would be strictly smaller than $-\kappa D_*^2/m$, a contradiction. When $A$ has just one index, its displacement also satisfies $|e_i|\geq D/2$.

### Step 4. Closing the induction, proved conditionally

Assume (Q3) at all smaller heights. For $d/s_m\geq X_0$ all the preceding estimates apply. For each dyadic $D$ the contribution of the exceptional events in (Q6) is at most $C_{k,\kappa}(1+L^{1/4})X^{-\alpha}$. The event of a displacement larger than $l_i$ in magnitude among the slabs of $A$ costs only $C_ke^{-c_k m}$ by Step 2. Thus the slab of (Q8) supplies the event of (Q2) at its smaller height.

If $|A|=1$, the one index satisfies $|e_i|\geq D/2$, and we use $P_{l_i}(D/2)$ over at most an absolute constant of intervals covering the possible starts. Since $s_{l_i}/s_m\leq(2/k)^{2/3}$, summing over $i$ costs at most
$$
 \tfrac18 L X^{-\alpha}\, C k\{2(2/k)^{2/3}\}^{\alpha}.
$$
A term with $D/2>l_i$ is absent. If $|A|\geq2$, use $P_{l_i}(D/(8k))$ over at most $C k$ intervals for one index satisfying (Q8), and (Q7) at a distinct index. The two events involve only weights in their respective deterministic slabs, hence are independent. Summing over both indices now costs at most $\tfrac18 L X^{-\alpha} C_k\delta$ with $C_k$ independent of $\kappa,\delta,L$. As before, omitted indices with too small a height are impossible after the exceptional events have been removed. Integer left endpoints of the covering intervals are allowed by starting each successive interval at the first uncovered integer.

Choose $k$ sufficiently large that the first coefficient $C k\{2(2/k)^{2/3}\}^{\alpha}$ is less than $(1-2^{-\alpha})/4$, possible since $\alpha>3/2$. Choose $\delta$ such that $C_k\delta$ in the second estimate satisfies the same bound. Now fix $\kappa$ and $X_0$ as in Step 2. Summing over $D$ yields
$$
 P_m(d)\leq \left(\tfrac1{16} L+C_{k,\kappa}(1+L^{1/4})\right)(d/s_m)^{-\alpha}.
$$
The exponential remainders are absorbed here. This is the desired bound for all sufficiently large $L$. The smaller values $d/s_m<X_0$ and bounded initial $m$ are immediate by increasing $L$.

For the ordinary exit at this height, use (Q2) from the just established first inequality of (Q3) together with (T3) at $\gamma$ for $U_0^m<-\kappa d^2/m$. Displacements beyond $m$ have the tails noted in Step 1. This yields the individual probability bound
$$
 \mathbb P(|J_m-\rho m|\geq d)\leq (\tfrac18 L+C_\kappa)(d/s_m)^{-\alpha}.
$$
Increase $L$ so that the coefficient is at most $L$. This proves (Q4) for $J_m$ and the lower tail in (Q5) at this height. If $d\leq |K_m-\rho m|\leq m$ and the event in (Q2) fails, then
$$
 H_m<-\kappa d^2/(2m)
 \quad\text{or}\quad
 |F_m(K_m)|\geq\kappa |K_m-\rho m|^2/(2m).
$$
The first event costs at most $C_\kappa(1+L^{1/4})(d/s_m)^{-\alpha}$. For the second, sum over dyadic annuli starting at $d$ through $m$ and use the weak $p$ version of (T4) at radius $2D+1$, at cost $C_\kappa(D/s_m)^{-3p/2}$ per annulus when $d\geq s_m$. Smaller $d$ are trivial. We obtain
$$
 T_m(d)\leq\left(\tfrac14 L+C_{k,\kappa}(1+L^{1/4})\right)(d/s_m)^{-\alpha}.
$$
This proves the second bound of (Q3) after a final increase of $L$, closing the induction. Equations (Q4) and (Q5) now give (Q1). $\square$

## What remains

The unconditional natural predictor bound is open. The first hypothesis alone yields a weak third moment for the two transverse distances at scale $m^{2/3}\ell_m^6$ and a weak moment $3/2$ for $H_m$ at scale $m^{1/3}\ell_m^4$. Whether the latter improves to a second moment at the same scale without strengthening the profile hypothesis is unresolved.
