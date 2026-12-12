# Positivity from a bound on the perpendicular predictor

Use the model and notation of [the corner comparison](corner.md). In particular $A_n=B(-ne_1,0)-n\mu_1$, $V_k=B(0,ke_2)-k\mu_2$, $h_n=\mathbb E[A_n\mid\mathcal H]$, $j_k=\mathbb E[V_k\mid\mathcal H]$, $b_n=\|h_n\|_2$ and $d_k=\|j_k\|_2$ with $\mathcal H=\sigma(I_j:j\geq0)$. Set $s(n)=\|A_n\|_2=\sqrt{v(n)}$ and $\lambda=(1-t_*)/t_*$. All sums with index $r$ below are over positive dyadic integers.

## Theorem 1. Conditional on the corner estimate

Suppose that for some finite $C$ and $0\leq\gamma<1/3$,
$$
 d_{2^j}\leq C 2^{\gamma j}\qquad(j\geq0)\,.
 \tag{PP1}
$$
Then the reversed natural Maxwell–Woodroofe series converges, $v(n)/n\to\sigma_B^2\in(0,\infty)$ and
$$
 n^{-1/2}S_{\lfloor n\cdot\rfloor}\ \Longrightarrow\ \sigma_B W
 \qquad\text{in }D[0,1]
$$
for standard Brownian motion $W$. Here $S_n=B(0,ne_1)-n\mu_1$.

We use the author inputs [01, Theorem 1 and Corollary 2](../main/results/01-moments/proof.md), [the corner note, Theorem 3, (DC12)](../main/notes/corner/REPORT.md) and only the strict-exponent limsup bound [04, Theorem 1, (P2)](../main/results/04-spread/proof.md). The summability and the possibly degenerate limit follow from [the corner comparison, Theorem 1](corner.md) and [the implication note, Theorem 1](implication.md). For positivity we require a second comparison, now in terms of $s$ instead of $b$. We use the disjoint certification argument of [04, Step 2, (P10)](../main/results/04-spread/proof.md) at two different thresholds. When the limiting variance is zero, the second comparison permits a backward iteration across scales.

## Proof

**Step 1. A characteristic sum, proved using 01 and (DC12).** For $k=\lfloor\lambda n\rfloor$ put
$$
 Z_n=A_n+V_k,\qquad L=\lceil n^{3/4}\log(2n)\rceil\,.
$$
We will show that there are constants $C,C_1\geq1$, independent of $0<\delta<1/8$, such that for all sufficiently large $n$ depending on $\delta$,
$$
 \begin{aligned}
 \|Z_n\|_2\leq C n^{3/10}
 &+ C \sum_{n^{3/10}\leq r\leq C_1 L}\sqrt{L/r}\ s(r)\\
 &+ C \sum_{r\leq C_1\delta n}(n/r)^{1/4}s(r)\,.
 \end{aligned}
 \tag{PP2}
$$

Translate the starting point to the origin and write $Z(x)=B((x,0),(x+n,k))-n\mu_1-k\mu_2$, so $Z(0)$ has the law of $Z_n$. For integers $i\geq0$ define
$$
 \begin{aligned}
 R_x(i)&=L((x,0),(x+i,k-1))+\omega_{(x+i,k-1)}-\mu_1 i-\mu_2 k,\\
 F_x(i)&=B((x+n,k),(x+i,k))-\mu_1(i-n),\\
 U_x&=\max_{|i-n|\leq\delta n}R_x(i),\qquad
 Q_x=\max_{|i-n|\leq\delta n}\{R_x(i)-F_x(i)\}\,.
 \end{aligned}
$$
Here $L(u,v)$ denotes passage time, while the scalar $L$ is the window size. The same fixed-cone argument as in [the corner comparison, Step 1](corner.md), now at entrance to row $k$, gives $\|Q_x-Z(x)\|_2\leq1$ for large $n$ depending on $\delta$. More explicitly, the direction fraction at an entrance outside the window differs from $t_*$ by a fixed positive amount, and (DC12) restricts the entrance level to $O(n)$ except with arbitrarily small inverse-power probability. A union bound over those levels and the $O(n)$ fourth norms give the assertion.

Except on a set of probability $O(n^{-20})$ the ordinary maximum over all $i\geq0$ is attained within $L$ of $n$, and
$$
 R_x(i)-R_x(n)\leq-c(i-n)^2/n\qquad(L<|i-n|\leq\delta n)\,.
 \tag{PP3}
$$
Indeed, by (M3) the value $R_x(n)$ is bounded below by $-C\sqrt n\log(2n)$ outside this error. This uses the mean approximation at $(n,k-1)$ and local Lipschitz continuity of the shape at the characteristic. For the upper bound the path defining the ordinary reward, with its last vertical step appended, has passage value at most $L((x,0),(x+i,k))$. By the support inequality in 01 the deficit of $g(i,k)$ is at least $(1-t_*)^2(i-k/\lambda)^2/(i+k)$. Apply (M3) and a union bound up to a large fixed multiple of $n$, then sum exponentially small tails beyond that multiple using the linear deficit. Since $|n-k/\lambda|$ is bounded, the deficit dominates the errors when $|i-n|>L$. These estimates also ensure the unrestricted maximum exists almost surely.

**Step 2. Controlling the ordinary maximum, proved.** Choose a dyadic $D$ with $4L\leq D<8L$. For all real $u,w$ we have
$$
 \mathbb P(U_0>u,U_D>w)
 \leq \mathbb P(U_0>u)\mathbb P(U_D>w)+O(n^{-20})\,.
 \tag{PP4}
$$
In fact by Step 1, except on a set of the indicated probability, the two unrestricted optimal endpoints lie within the respective windows of radius $L$ and are distinct. For large $n$, $L\leq\delta n$, so these paths also attain the truncated maxima. If these unrestricted paths met, then their tails after the meeting would both maximize reward with the same linear penalty on the terminal column. Distinct finite paths from the meeting point have different counted vertex sets, hence ties have probability zero by continuity and a countable union. Thus the witnesses are disjoint.

For completeness, in a finite system of independent fair bits let $E\square F$ denote disjoint certification by sets of ones for two increasing events. In the zero section at the last bit this event is $E_0\square F_0$. Its one section is contained in the union of $E_1\square F_0$ and $E_0\square F_1$, whose intersection contains $E_0\square F_0$. Induction bounds its probability by
$$
 \tfrac12\{\mathbb P(E_1)\mathbb P(F_0)+\mathbb P(E_0)\mathbb P(F_1)\}
 \leq\mathbb P(E)\mathbb P(F)
$$
because each section probability increases with the bit. Truncate the binary digits of the uniform weights from below in the finite rectangles for the truncated maxima. The two disjoint paths with strict threshold inequalities supply disjoint witnesses for sufficiently many digits. Passing to the limit proves (PP4).

Each truncated maximum is bounded in absolute value by $Cn$. Integrating (PP4) over thresholds in $[-Cn,Cn]^2$ gives $\operatorname{Cov}(U_0,U_D)\leq C n^{-18}$. Since the two have the same law,
$$
 \begin{aligned}
 \|U_0-\mathbb E U_0\|_2
 &\leq \|U_0-U_D\|_2+C n^{-9}\\
 &\leq 2\|U_0-Z(0)\|_2+2s(D)+C n^{-9}\,.
 \end{aligned}
$$
The last inequality uses additivity, since $Z(0)-Z(D)$ is a difference of two centered horizontal sums of length $D$. Centering $Z(0)-U_0$ and using $\mathbb E Z(0)=0$ now gives
$$
 \|Z_n\|_2\leq C(1+s(D)+\|Q_0-U_0\|_2)\,.
 \tag{PP5}
$$

**Step 3. Using the size of the required deviation, proved.** Define $M_l=\max_{i\geq0,\ |i-n|\leq l}|F_0(i)|$. Exactly as in [the corner comparison, (PC5)](corner.md), (PP3) gives
$$
 \|Q_0-U_0\|_2\leq C+\|M_L\|_2+
 \sum_{l=L,2L,4L,\ldots,\ l<\delta n}
 \|M_{2l}\mathbf1_{\{M_{2l}\geq c l^2/n\}}\|_2\,.
 \tag{PP6}
$$
In particular only large fluctuations enter the annular terms.

For each integer $m\in[1,2\delta n]$ consider an interval of length $2m$ centered at the reference column $n$ on row $k$. Round its length up to the next power of two by extending to the right. Every increment between the reference column and an endpoint in this interval is a difference of two prefix sums. Given a dyadic cutoff $r_0\leq m$, each prefix uses at most one aligned block at each dyadic length $r$ from $r_0$ up to $4m$, and a remainder contained in one block of length $r_0$. The $L^2$ norm of the maximum absolute centered block sum at length $r$ is at most $2\sqrt{m/r}\,s(r)$ by summing second moments. By nonnegativity, a centered remainder has absolute value at most the uncentered sum on its containing block plus $\mu_1 r_0$. By [the corner comparison, Lemma 2(a)](corner.md), each such remainder is bounded by $C_2 r_0$ simultaneously outside a set of probability $C_B m r_0^{-B}$ for each fixed $B>0$, by union over containing blocks. The constant $C_2$ is independent of $B$. In the uses below $r_0\geq c' n^{3/10}$, so the exceptional contribution in $L^2$ is bounded by $C n^{-2}$ using $B=80$, the fourth norm $O(n)$ and Hölder.

For $m=L$ choose the smallest dyadic $r_0\geq n^{3/10}$. This gives
$$
 \|M_L\|_2\leq C n^{3/10}
    + C\sum_{n^{3/10}\leq r\leq4L}\sqrt{L/r}\,s(r)\,.
$$
For $m=2l$ in the annular sum, choose the largest dyadic $r_0\leq c' l^2/n$ with $c'>0$ sufficiently small that both remainders together cost at most $c l^2/(2n)$. On the good event and when $M_{2l}\geq c l^2/n$, at least half of $M_{2l}$ must be accounted for by blocks of length at least $r_0$. Consequently the annular norm is bounded by
$$
 C n^{-2}+C\sum_{c'l^2/(2n)\leq r\leq8l}\sqrt{l/r}\,s(r)\,.
$$
For each $r$ the sum of the coefficients over $l\leq\sqrt{2nr/c'}$ is at most $C(n/r)^{1/4}$ by geometric summation. Also $r\leq8\delta n$. Combining with (PP5) and (PP6), and including $s(D)$ in the near sum, gives (PP2).

**Step 4. Backward iteration, proved under (PP1).** By [the corner comparison, Theorem 1](corner.md), (PP1) implies reversed natural summability and $b_n=O(n^{2/5})$. Suppose the limiting variance is zero. By [the implication note, Theorem 1, part 2](implication.md),
$$
 s(n)\leq\sum_{j\geq0}2^{-j/2} b_{2^j n}\,,\qquad
 b_n\leq d_{\lfloor\lambda n\rfloor}+\|Z_n\|_2\,.
 \tag{PP7}
$$
Thus $s(n)=O(n^{2/5})$. Choose $\max(33/100,\gamma)<a<1/3$. The estimate (PP1) gives $d_k=O(k^a)$ at all positive lengths by subadditivity and binary decomposition.

For a nonnegative function $f$ on positive dyadic integers, let $\mathcal T f(n)$ be the sum of the last two terms of (PP2) with $s$ replaced by $f$, if $n\geq N_0$, and zero otherwise. The constant $C$ is the one in (PP2). Define
$$
 \mathcal K f(n)=\sum_{j\geq0} 2^{-j/2}\mathcal T f(2^j n)\,.
$$
For both $x=a$ and $x=2/5$ the last term of (PP2) acting on $f_x(r)=r^x$ is at most $C_x\delta^{x-1/4} n^x$ since $x>1/4$. Its near sum is at most
$$
 C_x n^{3/8+(3/10)(x-1/2)}\sqrt{\log(2n)}=o(n^x)\,.
$$
The strict inequality of powers holds for $x>9/28$. Choose $\delta$ sufficiently small and then $N_0$ sufficiently large that (PP2) holds above $N_0$ and $\mathcal T f_x\leq \tfrac12(1-2^{x-1/2}) f_x$ for both exponents. Hence $\mathcal K f_x\leq f_x/2$.

Enlarge a constant for the finitely many omitted lengths. Equations (PP2) and (PP7) imply $s\leq C' f_a+\mathcal K s$ on dyadic integers. Iterating $m$ times and using $s\leq C'' f_{2/5}$ in the remainder gives
$$
 s(n)\leq 2C' n^a+2^{-m} C'' n^{2/5}\,.
$$
Let $m$ tend to infinity and extend to all positive integers by binary decomposition of the centered sums. This contradicts (P2) with exponent $2a<2/3$. $\square$

## Open estimate

The perpendicular bound (PP1) remains open. The argument proves that it would give reversed projective summability and positive diffusivity. It does not assert the strict exponent in (J1) for $b_n$ under (PP1).

## Corollary 2. Endpoint, conditional on the recorded author claim

Assume [the endpoint strengthening, Theorem 1, (CP1)](endpoint/proof.md) in addition to 01 and (DC12). Then Theorem 1 remains valid with $\gamma=1/3$ in (PP1).

**Proof, conditional on the stated inputs.** Take $a=1/3$ in Step 4. Both strict inequalities used for absorption still hold, and binary decomposition gives $d_k=O(k^{1/3})$. Zero limiting variance would force $v(n)=O(n^{2/3})$ at every length, contradicting (CP1). $\square$
