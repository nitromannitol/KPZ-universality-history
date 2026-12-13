# Separate control of the two tails at the characteristic scale

Use the general law of [117](../117-limits/proof.md) and **(UM1)** on an open interval as in [231](../231-one-layer-tilt/proof.md). Work on compact sets with room for enlargement, using some $5<r<6$ with a finite absolute moment of order $r$. Write $W_{t_*}=k$, $A=\sqrt k$, and write $\tau,u_1,u_2$ for the displaced age and two marks under $\nu_k$. Ordinary weights are retained even at these sites. Use $S=t_* L$, $1\le L\le k^{\chi_0}$, at some sufficiently small fixed $\chi_0>0$. We can decrease $\chi_0$ a finite number of times. Write $\mathcal C(S,B)$ for the sites $(i,-s)$ with $0\le s\le S$ and $|i+vs|\le B k$.

**Theorem.** For $U\ge1$ and $B\ge1$ the probability and mass of an ordinary background weight above $U$ in $\mathcal C(S,B)$ are bounded by
$$
             C S B\,\mathbb E\big[(k+|\omega|^2)
                                             \mathbf1_{\{\omega>U\}}\big].
                                                               \tag{ST1}
$$
For $U\ge k^{1/2-\chi_0}$ the mass of $\tau\le S$ and $\max(u_1,u_2)>U$ obeys the same bound with $B=1$, plus $O(k^{-c})$ for some $c>0$. Further,
$$
       \nu_k\{\min(u_1,u_2)<-k^{1/2-\chi_0}\}\le C k^{-c}.
                                                               \tag{ST2}
$$
For fixed $J$, except on probability and mass $C_J k^{-c}$, throughout $\mathcal C(S,k^{\chi_0})$ there are no two distinct sites at maximum-norm lattice distance at most $J$ both below $-k^{1/2-\chi_0}$. This latter assertion holds on the original array, and with the used marks substituted when present there.

## 1. Background weights

Since $t_*\le C k^2$ by [139](../139-one-moment/proof.md) and $p>4$ in (LT1), take $\chi_0$ small enough that $(S+1)^{2/p}\le C k$. Summing (LT1) proves (ST1). In the product case use the number of sites.

Put $R=k^{1/2-\chi_0}$. First restrict to $\tau\le t_* k^{\chi_0}$ in the displaced estimate, at cost $O(k^{-c})$ by [184, (NP2)](../184-natural-position/proof.md) with a sufficiently small parameter. For any two distinct specified background sites, the mass at **each given source age** of both weights below $-R$ is at most $C\mathbb P(\omega<-R)^2$. In fact condition those two weights on the event. If one or both are on the source layer, handle the at most four source positions with either of the tested weights unused simply by integrating the full kernel, of mass $\operatorname{Var}\omega$. At other source positions require the unused weights to be above $-b$ as in [131 §1](../131-large-marks/proof.md) for a fixed factor. They remain ordinary and unused. For the retained positions the deterministic (LM8) and the shell sum in 131 are unchanged, just as in (BT5) of [190](../190-both-tails/proof.md). Earlier or later specified layers can have arbitrary values in this calculation, since the parent heights and continuation can be given independently of the ordinary draws on the source layer. In particular the conditioning does not require independence from the parent heights.

Summing over pairs of sites in the indicated region and the allowed ages costs at most
$$
                  C_J k^{5+3\chi_0}R^{-2r}=O(k^{-c})
$$
for $\chi_0$ small enough since $r>5$. This also covers the product estimate. Fixed enlargements of the region cost only constant factors.

## 2. A very negative mark forces an additional exceptional variable

By (NP2) retain ages at least one and at most $t_* k^{\chi_0}$ and source positions $x$ satisfying $|x+v\tau|\le 2 k^{1+\chi_0}$ at a polynomially small mass cost. On the source layer the two marks have the common base $A_{x+1}=\max(h_x,h_{x+1})$ as in (LM1) of 131, and their outgoing paths are ordinary. Suppose $\min(u_1,u_2)<-R$. At least one mark below $-R/2$ must have a maximizing path that takes an **outside** child, station $x$ for the left mark or $x+2$ for the right mark. Indeed if the other mark is at least $-R/2$, using child $x+1$ from the lower mark would be strictly improvable. If both are below $-R/2$, the required paths cannot both use child $x+1$ since success forces their respective distinct marks.

For a path from the left mark using $x$, the predecessor $x-1$ of this child gives the alternative height $A_x+W_{x-1}$, and $A_x\ge h_x$. For the right mark using $x+2$ the alternative is $A_{x+2}+W_{x+2}$ with $A_{x+2}\ge h_{x+1}$. Thus
$$
       |h_{x+1}-h_x|>R/5
                    \quad\text{or}\quad
                     \min(W_{x-1},W_{x+2})<-R/5.
$$
Choose $p$ in $(4,r-1)$. This has probability $C R^{-p}$ or less at the specified position by 117. The integral of the kernel $K$ over $\min(u_1,u_2)<-R$ is bounded by $C R^{2-r}$ by dyadic shells in the largest absolute argument. At fixed position and age the additional event uses only the ordinary array. Dropping success after imposing that event and summing gives the upper bound
$$
                         C k^{3+2\chi_0} R^{2-r-p}=O(k^{-c})
$$
since $r+p>9$. This proves (ST2), including the previously omitted positions and ages. It also justifies the pair assertion after substitution.

Finally with $\min(u_1,u_2)\ge -U$ on the positive-mark event, on each shell
$$
         2^a U<\max(u_1,u_2)\le 2^{a+1}U,\qquad a\ge0,
$$
we have $K\le\mathbb P(\omega>2^a U)$ and (LM8) gives an expected area at most $C(2^a U)^2$ for this entire age. Sum over shells, using the geometric sum bounded by $C\mathbb E[\omega^2\mathbf1_{\{\omega>U\}}]$, then over ages up to $S$. Use (ST2) for the omitted part when $U\ge R$. This completes the proof. $\square$

## 3. A quantitative set of scales

Here is a consequence of [230](../230-mean-intensity/proof.md) and its proof. There is $\zeta>0$ sufficiently small with the following property. Uniformly for $d$ on our compact, outside $o(n)$ integers $l\in[n/2,n]$ the estimates below hold for every
$$
       |e-d|\le n^\zeta 2^{-l},\qquad
            n^{-\zeta}2^l\le\sqrt k\le n^\zeta 2^l .           \tag{ST3}
$$
Use label $e$ for all quantities with these parameters, and put $M=\log_2 k$. Then
$$
       t_* k\,\mathbb E\left[(1+|\omega|^2/k)
                 \mathbf1_{\{\omega>\sqrt k M^{-\zeta}\}}\right]
                                        \le M^{-c_0}            \tag{ST4}
$$
for some $c_0>0$. Also, with some $0<\chi<\zeta$ and $c_1>0$, except for probability and mass $C M^{-c_1}$,
$$
 \begin{split}
    &W_i(-s)\le \sqrt k M^{-\chi}(1+|i+vs|/k)^{1/2}
                          \quad(0\le s\le t_* M^\chi,\ i\in\mathbb Z),\\
    &\max(|u_1|,|u_2|)\le\sqrt k M^{-\chi}
                             \quad\text{if }\tau\le t_* M^\chi .
 \end{split}                                                 \tag{ST5}
$$
All the probability and mass conclusions are uniform bounds for each parameter choice separately. The omitted indices $l$ may depend on $n,d$. In addition, with the polynomial error $C_J k^{-c}$, on the same time range no pair at distance at most $J$ has both negative parts larger than $R$ times their respective widening factors $(1+|i+vs|/k)^{1/2}$, on the ordinary array and after substitution. Indeed the same proof as §1 on dyadic shells with $B\le 1+|i+vs|/k<2B$ costs at most $C_J k^{5+3\chi_0} R^{-2r}$ times the convergent sum of $B^{1-r}$, since a neighbor has comparable factor. For substitution use (ST2).

To prove the assertions, first for any $0<a<1$ we have
$$
   \#\{j_0\le j\le C_2 n:I_j(d,1)> n^{-a}\}=o(n)             \tag{ST6}
$$
for every fixed $C_2$. In fact in the last inequality proving (MI4) of 230, for any fixed $\eta>0$ use the same proof with each $I_i(d,1)$ replaced on the left by $\min(I_i(d,1),n^{-a})$. The cost at an uncovered index is at most $n^{-a}$, and at a covered one the same bound by a multiple of $I_j(d,C_1)$ holds. Thus with $N=\log_2 k'$ for the terminal length $k'$ in that argument and $Q=\log_2 t_*(d,k')$, the count on the band is at most
$$
                O_\eta(1)+\eta N+O_\eta(N (k')^{-\epsilon})
                                         +C_\eta n^a.
$$
Cover the interval of indices $[\eta n,C_2 n]$ by a bounded number depending on $\eta,C_2$ of these bands as in 230 §2. Their $N$ sum to at most $C n$ with $C$ independent of $\eta$ by the geometric covering with fixed $g$. Send $n$ to infinity first and then $\eta$ to zero. This proves (ST6).

Take $x=2^l n^{-3\zeta}$ and $j_l=\lfloor\log_2(x^2/m(d,1/x))\rfloor$. These indices increase by at least two for consecutive $l$ at fixed $n$, and lie between $j_0$ and $C_2 n$ for large $n$. Thus by (ST6) with $a=3/4$, outside $o(n)$ of the indices we have
$$
                    x^4\,\mathbb P(\omega>x)/m(d,1/x)
                                       \le C n^{-3/4}
$$
using (G2) and $A_{j_l}(d)\le x$. In (ST3) we have $M\asymp n$, $\sqrt k M^{-\zeta}\ge x$ for large $n$, and $|e-d|\le 1/x$. By (UM2) at $e$,
$$
       \frac{k^2}{m(e,1/\sqrt k)}
        \le C(\sqrt k/x)^{4+\beta}\frac{x^4}{m(d,1/x)}
        \le C n^{4\zeta(4+\beta)}\frac{x^4}{m(d,1/x)} .
$$
Here $m(e,2/x)\ge m(d,1/x)$. Choose $\zeta$ with $4\zeta(4+\beta)<1/8$. In (ST4) the cost through $\omega\le n^{1/8}\sqrt k$ is at most $C n^{-3/4+1/8+1/4}$. The larger tail costs $C n^{-(2+\alpha)/8}$ by (PP1) of [145](../145-power-passage/proof.md) and summation. This proves (ST4), for example with $c_0=1/5$.

For (ST5) split into the indicated dyadic shells. From (ST1) and (ST4) the cost at $B$ is at most $C M^{\chi-c_0} B$. By (PP1) it is also at most $C M^{(1+4+\alpha)\chi}B^{-\alpha/2}$ when $\sqrt B M^{-\chi}\ge1$. Sum the first bound for $B\le M^{c_0/2}$ and the second above, choosing $\chi$ sufficiently small for a strictly negative exponent in both sums. The marks use (ST1)–(ST2) and (ST4) directly. This proves (ST5). $\square$
