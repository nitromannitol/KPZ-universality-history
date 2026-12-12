# Coalescence from one length with a power improvement

Use the i.i.d. uniform model at the selected $t=t_*$ of [01, Corollary 2](../../results/01-moments/proof.md), the smallest maximizer of $f(t)+(t-1/2)^2$. Use $B$, $\mu=\nabla g(t,1-t)$, $v(N)=\operatorname{Var}B(0,Ne_1)$, $b=(1,-1)$, $\gamma_x(j)$ and $p_j$ as in [the basin theorem](../../results/11-basins/occupancy.md) and [our conditional endpoint](critical.md). Write
$$
 q_j(N)=P\{\gamma_0(j)\ne\gamma_{Nb}(j)\}\qquad (N\geq1)
$$
for the two-start probability, so $p_j=q_j(1)$. This $q$ differs from the three-start probability in [11](../../results/11-basins/proof.md). Here $P$ denotes the product law on the full weight field.

**Theorem 5. Author proof pending check.** There is a fixed $0<\eta<1/100$ with the following properties.

1. For every sufficiently large integer $N$ and real $V$ such that
$$
 N^{3/5}\leq V\leq N^{13/10},\qquad v(N)\leq V,\qquad
 T=\lfloor N^{1-\eta} V\rfloor,
$$
we have
$$
 q_T(N)\leq N^{-\eta}\,. \tag{DP1}
$$
In particular the two horizontal starts $0,Ne_1$ have the same first entrance on row $T+1$ except on probability at most $N^{-\eta}$. If $K_r$ is the first entrance column from zero on row $r$ and $\rho=t/(1-t)$, then
$$
 P\{|K_{T+1}-\rho(T+1)|\geq N/2\}\geq (1-N^{-\eta})/2\,. \tag{DP2}
$$
2. For every $\beta\in[2/3,6/5]$ and $C_0<\infty$, if $v(n)\leq C_0n^\beta$ at every positive integer $n$, then
$$
 p_T\leq C(\beta,C_0)T^{-1/(1+\beta)-\eta}\qquad(T\geq1)\,. \tag{DP3}
$$
In particular a linear upper bound at the selected label gives a conditional power strictly larger than $1/2$.

The proof uses the author records [the basin estimate, (BA13)–(BA18)](../../results/11-basins/occupancy.md) and [the disjoint tests, Steps 2–5](../sign/power.md), including [the growth and mean estimate, (SP2)](../sign/separation.md), [the box bound, (BX3) and (BX11)](../sign/boxes.md) and [the path count, (GS3)–(GS9)](../sign/greedy.md). We need a version of those tests for starting fields weighted by a density growing as a small power. The score is the one in (DCr5)–(DCr6) of [our conditional endpoint](critical.md), restricted to vertices with an outgoing vertical step.

## A rare event at the observed entrances

**Step 1. An entrance law with a biased initial field, author proof.** Write
$$
 R_m(j)=L(0,(j,m-1))+\omega_{(j,m-1)}-\mu_1 j-\mu_2 m,\quad
 C_m=R_m(K_m),\qquad \Theta^m\omega=\theta_{(K_m,m)}\omega
$$
where $L$ omits the last vertex and $\theta_x$ brings $x$ to the origin. The notation $\Theta$ here uses first entrances on horizontal rows. It composes by uniqueness of continuation.

Let $H$ be a large positive integer. For any probability law $P'$ with
$$
 \frac{dP'}{dP}\leq H^{1/100},\qquad
 \sup_{H\leq r\leq 6H}\mathbb E_{P'}|C_r|\leq H^{9/10}, \tag{DP4}
$$
let
$$
 Q'f=H^{-1}\sum_{r=H}^{2H-1}\mathbb E_{P'} f(\Theta^r\omega)\,.
$$
We claim there are fixed $c_1,c_2>0$ and an event $E_H$ measurable in weights at sites with both coordinates nonnegative such that
$$
 P(E_H)\leq H^{-c_1},\qquad Q'(E_H)\geq c_2\,. \tag{DP5}
$$
All constants and the lower threshold on $H$ are independent of $P'$.

We give the changes to the proof of [the path estimate, (GS3)](../sign/greedy.md). Apply it with $T'=H$ or $2H$, for each $m\leq H^{1/20}$ and $A\geq D_m+e_m$ such that (GS2) holds with the fixed constant there. Here $U_m=\max_j R_m(j)$, $D_m=\mathbb E_P|U_m|$, $a_m(j)=-\mathbb E_P R_m(j)$, $e_m=\min_j a_m(j)$, $j_m$ is the least minimizer and $w_m(A)$ counts columns with $a_m(j)\leq2A$. The one-slab probabilities and simultaneous path counts in Steps 1 and 2 of that proof use only $P$. For the comparison in its Step 3, each set of consecutive segments has length count $N'\asymp T'/m\geq c (T')^{19/20}$. Use (GS8) and (GS9) under $P'$ as follows.

- The probability $O((T')^{-29})$ of failure of the simultaneous counts, together with that of a displacement above $C T'$ there, costs $o(1)$ in the expectations of the two left sides by the $O((T')^2)$ second-norm bounds in that proof, Cauchy–Schwarz and $dP'/dP\leq H^{1/100}$.
- The remainder in (GS9), restricted to the stated displacement bound, costs at most
$$
 C H^{1/100} N' T' ((T')^{2/3})^{21/20-4}\leq C N'
$$
in expectation by the same fourth-moment union over possible starts.
- The term $C\sqrt{T'}/A$ from telescoping in the last estimate of that proof is replaced by $2H^{9/10}/A\leq C N'$ by (DP4), since all its row indices lie between $H$ and $6H$ and $A\geq1/4$.

Thus the identical absorption of the $5/7$ power of the expected total displacement cost in (GS8)–(GS9) proves (GS3) for both entrance laws built from $P'$ in place of $P$. In particular, denoting them by $Q'_{T'}$, we have
$$
 Q'_{T'}\left[\left(\frac{|K_m-j_m|}{w_m(A)}\right)^{2/5}
 +\left(\frac{U_m^+}{A}\right)^{21/20}\right]\leq C\,.
$$

Use Steps 2–4 of [the disjoint tests](../sign/power.md), with $H$ in place of $T$. To specify exactly what is used, take the $c_3\log H$ or more dyadic heights $m\leq H^{1/20}$ with (PW6), dropping bounded heights. This smaller upper exponent changes only the constant by (SP2). Fix $K,L$ as in that proof, $s=m/K$, $l=m/L$, $h=m-s$, and an interval $I$ of $w_s(D_s+e_s)$ starts centered within one half at $j_l$. For a fixed sufficiently large constant $M$ use
$$
 Z_m=\max\left(-M,\min\left(M,\frac{\max_{x\in I} U_h(\theta_{(x,l)}\omega)}{D_m+e_m}\right)\right)\,.
$$
The deterministic width comparisons (PW7), moment bounds (PW8) and product expectation (PW10) are unchanged. For (PW9) use the preceding two entrance estimates and $Q'(f\circ\Theta^l)\leq Q'_H f+2Q'_{2H} f$ for $f\geq0$. The bounds (PW11)–(PW12) use just these moments and inclusion of the actual displaced start when it belongs to $I$. In the telescoping estimate after (PW12), (DP4) gives
$$
 |Q'(C_h\circ\Theta^l)|/(D_m+e_m)\leq C h H^{-1/10}\leq C H^{-1/20}.
$$
Consequently (PW13) applies with $Q'$ and some fixed positive lower bound $c_4$. These choices are independent of the starting density in (DP4).

Each such $I$ lies in the nonnegative columns for large $m$. In fact $D_j+e_j\leq C\sqrt{j\log(2j)}$, $w_j(D_j+e_j)\leq C j^{3/4}\log^{1/4}(2j)$ and $|j_j-\rho j|\leq C j^{3/4}\log^{1/4}(2j)$ by [15, Step 1](../../results/15-all-lengths/proof.md). Here $s,l$ are fixed positive multiples of $m$. Discard bounded heights again. As in Step 5 of the disjoint tests take a subset of at least $c_5\log H$ indices separated by a ratio of at least $2L$, so the rows $[l,l+h)$ of different tests are disjoint. Let $E_H$ be the event that the average of $Z_m-\mathbb E_P Z_m$ over these tests is at least $c_4/2$. The tests are bounded and independent under $P$. The exponential moment bound in that step and Markov's inequality give $P(E_H)\leq H^{-c_1}$ for some $c_1>0$. Since the average is bounded by $2M$ and has $Q'$-mean at least $c_4$, $Q'(E_H)\geq c_4/(4M)$. This proves (DP5).

## The basin score

**Step 2. Selecting starts, author proof.** Use $A_u,N_u$ for the interval and number of starts on level $-u$ reaching zero, as in [the basin proof](../../results/11-basins/proof.md). For every integer $d\geq1$,
$$
 q_u(d)=\mathbb E_P\min(N_u,d)\,. \tag{DP6}
$$
Indeed the last $\min(N_u,d)$ indices in a nonempty interval are precisely those whose translate by $d$ reaches a strictly later terminal column. Sum their indicators and translate the starting index to zero as in (BA3). The probabilities $q_u(d)$ are nonincreasing in $u$.

For large integer $T$ take $H=\lfloor c_6 T\rfloor$ with $0<c_6<(1-t)/100$ fixed. Put
$$
 I_T=[\lceil T/2\rceil,T]\cap\mathbb Z,\qquad
 J_T=[\lceil T/8\rceil,T]\cap\mathbb Z\,.
$$
For an integer $l\geq1$, an integer $n\geq l/c_0$ with the constant $c_0$ of (BA17) and a threshold $R>0$, use the gap $X_{u,i}$ in (BA17) with horizontal length $n$ and the test $F_u$ in (BA16). Select
$$
 H_u=\{i\in A_u:N_u\leq2l,\ |X_{u,i}|<R\},\qquad
 D=|I_T|^{-1}\sum_{u\in I_T}\mathbb E_P|H_u|\,.
$$
By (BA15)–(BA17)
$$
 D\geq |I_T|^{-1}\sum_{u\in I_T}\mathbb E_P[N_u\mathbf1_{\{N_u\leq2l\}}]
             -C v(n)/R^2\,. \tag{DP7}
$$
When $D>0$, take $P'$ to be the law of the field viewed from the selected starts,
$$
 \mathbb E_{P'} f=(D|I_T|)^{-1}\sum_{u\in I_T}
      \mathbb E_P\sum_{i\in H_u} f(\theta_{(i,-u-i)}\omega)\,.
$$
Its density relative to $P$ is at most $1/D$. Indeed replacing $H_u$ by $A_u$ for a nonnegative test yields precisely $\mathbb E_P f$ at each $u$ before normalization, counting over the possible terminals of a path from zero by translation.

**Step 3. Applying the rare test, author proof.** If $P'$ satisfies (DP4), then
$$
 D\leq C lR\sqrt{p_{\lceil T/8\rceil}/T}\ T^{-c_1/2}\,. \tag{DP8}
$$
To see this set $G=\sum_{u\in I_T} F_u$ and use the score
$$
 Z=\sum_{s\in J_T}\sum_{j\in A_s}(2\omega_x-1)
    \mathbf1_{\{\gamma_x(1)=x+e_2\}}
    \mathbf1_{E_H}(\theta_{x+e_2}\omega),\qquad x=(j,-s-j)\,.
$$
Both indicators and membership in $A_s$ are measurable strictly above level $-s$ by the positive-quadrant property in Step 1. Thus scores at different sites are orthogonal. After dropping the first indicator, translation over the starts in $A_s$ bounds $\mathbb E_P Z^2$ by $C T P(E_H)$. Since $G\leq T\mathbf1_{\{N_{\lceil T/8\rceil}>0\}}$, we obtain
$$
 \mathbb E_P[GZ]\leq C T\sqrt{T p_{\lceil T/8\rceil} H^{-c_1}}\,.
$$
Apply (BA7) and the derivative bound of (BA16)–(BA17). Each $i\in H_u$ contributes $1/(4lR)$ times the sum of $\omega_x(1-\omega_x)$ along its path at the scored sites. The coefficient at each site omits its weight, as required. All other contributions are nonnegative.

For each selected start, every entrance on the next rows $H,\ldots,2H-1$ uses an outgoing vertical step at a site of some $A_s$ with $s\in J_T$, unless the path takes more than $\lfloor T/4\rfloor$ steps to reach row $2H$ relative to its start. This exceptional probability under $P'$ is $o(1)$ by (DP4) and [09, (L1)](../../results/09-labels/proof.md), since the vertical fraction at that step would be less than $(1-t)/2$ for large $T$. For some fixed $\delta>0$, except with $P'$-probability $o(1)$, every up-right path of $\lfloor T/4\rfloor$ steps from zero has fewer than $c_2 H/4$ vertices with $\omega_x(1-\omega_x)<\delta$. Indeed the union bound over at most $2^T$ paths and $2^T$ subsets has exponential decay for sufficiently small $\delta$, which absorbs the density in (DP4). By (DP5) the expected number of scored entrances under $P'$ with this weight factor at least $\delta$ is therefore at least $c_2 H/2$. Substitution gives
$$
 \mathbb E_P[GZ]\geq c D T^2/(lR)\,,
$$
which proves (DP8).

## The two applications

**Step 4. One length, author proof.** Let $0<\epsilon<1/1000$ and take $T=\lfloor N^{1-\epsilon} V\rfloor$ with the stated range and upper bound $v(N)\leq V$. Suppose $q_T(N)>N^{-\epsilon}$. Use
$$
 l=\lceil N^{1+2\epsilon}\rceil,\quad
 n=N\lceil l/(c_0 N)\rceil,\qquad R=N^{3\epsilon}\sqrt V\,.
$$
Then $v(n)\leq C N^{4\epsilon}V$ by the triangle inequality. By (DP6), monotonicity, $P(N_u>2l)\leq1/(2l)$ and (DP7),
$$
 D\geq N^{-\epsilon}-N/(2l)-C N^{-2\epsilon}\geq N^{-\epsilon}/2
$$
for large $N$. Thus $dP'/dP\leq 2 N^\epsilon\leq H^{1/100}$.

We verify the other assumption in (DP4) by an estimate valid whenever $N\leq H$ and $H\leq C N^3$. Uniformly in $H\leq r\leq6H$,
$$
 \|C_r\|_{L^2(P)}\leq C\left(\sqrt{H\log(2H)}+
                  H\frac{\sqrt{v(N)}}N+N\right)\,. \tag{DP9}
$$
Indeed write $F(j)=B((\lfloor\rho r\rfloor,r),(j,r))-\mu_1(j-\lfloor\rho r\rfloor)$ and let $J$ maximize $R_r$. The first entrance $K_r$ maximizes $R_r-F$ by [03, (E6)](../../results/03-exits/proof.md), so
$$
 U_r-F(J)+F(K_r)\leq C_r\leq U_r\,.
$$
The second norm of $U_r$ is bounded by $C\sqrt{H\log(2H)}$ as in [the contact estimate, (MC2)](../moments/contact.md). Both $J,K_r$ have tails smaller than any inverse power of $x$ at $x\geq C H$, by the ordinary far estimate of [03, Step 1](../../results/03-exits/proof.md) and (L1) of 09 for the ray at step $x$. These tails permit restricting the maximum of $|F|$ to the columns $[0,C H]$ with bounded cost in second norm, by summing over larger $j$ using the fourth norm $O(j+H)$ from (M1). On the restricted interval the maximum over complete blocks of length $N$ from the anchor is bounded by the sum of at most $C H/N$ absolute centered block increments. The remaining increments have length at most $N$ and are bounded by the corresponding uncentered full blocks plus $C N$ by nonnegativity. Each full block exceeds $C N$ with probability smaller than every inverse power of $N$ by (L1), and $H\leq C N^3$ allows a union bound followed by Cauchy–Schwarz with the fourth moments. This gives (DP9).

Here $H\asymp N^{1-\epsilon}V$, so $H\geq c N^{1.599}$, $N\leq C H^{0.626}$ and $\sqrt V/N\leq N^{-0.35}\leq C H^{-0.35/2.3}$. Thus the right side of (DP9) is $O(H^{0.85})$. Multiplication by the density bound $H^{1/100}$ verifies (DP4) at all sufficiently large $N$. By (BA13),
$$
 p_{\lceil T/8\rceil}\leq C/N+C V\log^4(2T)/T\leq C N^{-1+2\epsilon}
$$
for large $N$. Hence (DP8) gives
$$
 N^{-\epsilon}/2\leq C N^{1+5\epsilon}\sqrt V
       \sqrt{N^{-1+2\epsilon}/T}\ T^{-c_1/2}
 \leq C N^{7\epsilon-c_1/2}\,,
$$
impossible when $\epsilon<c_1/16$. This proves (DP1) with any fixed such sufficiently small exponent. At level $N$ the ray from zero lies between $(0,N)$ and $(N,0)$. If the rays from these two sites meet within $T$ steps, planarity forces the ray from zero to have merged with them by that time. Their meeting is no higher than row $T$ since the rightmost start was on row zero. Thus the first entrances stated after (DP1) agree. Translation and a union bound for their centered displacements give (DP2).

**Step 5. All lengths, author proof under the hypothesis.** Put $a=1/(1+\beta)$ and fix one exponent $\epsilon$ for which Step 4 holds. Choose
$$
 N=\lfloor c T^a\rfloor,\qquad V=\max(1,C_0)N^\beta
$$
with $c>0$ sufficiently small depending on $C_0$, so $N^{1-\epsilon}V\leq T/2$. At large $T$ the bounds on $V$ in Step 4 hold. Thus $q_u(N)\leq C T^{-a\epsilon}$ for each integer $u\geq T/2$. With $s=\lceil T/2\rceil$ and $l_0=T^{a-\epsilon/5}$, (DP6) gives
$$
 P(N_u\geq l_0)\leq q_u(N)/l_0\leq C T^{-a-\epsilon/5}
 \qquad (u\geq s)
$$
since $l_0\leq N$ eventually and $a\geq5/11$.

For smaller widths take the average over $[s,2s)$ and use (BA18) with each dyadic $1\leq l\leq l_0$ and horizontal test length $n=\lceil l/c_0\rceil$. With $P_0=p_s\leq C T^{-a}$ by (BA14) and $L=\lceil C\log(2T)\rceil$ the resulting upper bound for the average probability is
$$
 C P_0\log^2(2T)/T
 +C (P_0^3/T)^{1/4}\sum_{l\leq l_0,\ l\ {\rm dyadic}}
                    ((1+L/l) l^\beta)^{1/4}
 \leq C T^{-a-\beta\epsilon/20}\,.
$$
Indeed the sum above $L$ is geometric, and below it polylogarithmic, so the total is at most $C l_0^{\beta/4}$. Also $a(1+\beta)=1$. Since every $u\in[s,2s)$ has $u\leq T$ and $P(N_u>0)=p_u\geq p_T$, these two bounds imply $p_T\leq C T^{-a-\epsilon/30}$. Enlarge the constant at bounded times. Taking $\eta=\epsilon/30$, using Step 4 also at this smaller exponent, proves both assertions of Theorem 5.

## Scope

The power gain in (DP1) is a one-length consequence. The pair bound (DP3) uses a variance upper bound at all lengths. Neither an unconditional exponent greater than $1/2$ for the pair probability nor any of the single-label covariance, predictor or Brownian assertions follows here.

