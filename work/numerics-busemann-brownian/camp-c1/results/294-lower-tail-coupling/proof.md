# Coupling stationary differences up to an exponential length

Take the real i.i.d. laws of [117](../117-limits/proof.md), so $\mathbb E|\omega|^r<\infty$ for some $r>5$ and the top atom mass is below the critical value. Suppose that for some $a>0$,
$$
                     \mathbb P(\omega>u)\le C e^{-c u^a}
                          \qquad(u\ge1).                       \tag{TC1}
$$
In particular this includes arbitrary negative tails of the stated moment order when the upper support is bounded. For a large integer $U$ take the two stationary fields of [117](../117-limits/proof.md) in the original weights and the same weights clipped at $\pm U$, with the **same slope** $d$. Use subscripts $U$ for the latter field and shape data. Compact uniformity below refers to labels $d$, with arbitrary fixed compact ranges.

**Theorem.** For $2<p<r-1$ there are $c,\eta>0$ such that, writing $E_U=\exp(cU^\eta)$,
$$
 \begin{split}
       |b_U(d)-b(d)|&\le C/E_U,\\
       \sup_{|x|_1\le E_U}
          \|B_U^d(0,x)-B^d(0,x)\|_p&\le C U^{1-r/p}.
 \end{split}                                                   \tag{TC2}
$$
The supremum is over lattice displacements outside the norm. In particular there is a finite $D$ such that
$$
 \begin{split}
  \left\|\max_{|j|\le k}|Z_j^d|\right\|_p
       +\sqrt{k q_k^d}
       +\sum_{i=1}^2\left\|
          \max_{0\le j\le k}|B^d(0,j e_i)-j\mu_i(d)|\right\|_p
                      &\le C\sqrt k\,\log^D(2+k),\\
       |f'(v')-f'(v)|&\le C\sqrt{|v'-v|}\,
                           \log^{D'}(2/|v'-v|).
 \end{split}                                                   \tag{TC3}
$$
Here $k\ge1$ and $v,v'$ are distinct in a compact interior interval. $Z_j^d=B^d((-j,j),0)-dj$ and $q_k^d$ is the spatial mass of 117. The first line improves the factor in (AC2) of [292](../292-separate-clip/proof.md) for the indicated tail class.

## 1. A finite score in moment norm

Take $m,B$ as in [293](../293-negative-interior/proof.md). At a prescribed output of an affine evolution of duration $t$, let $D_t$ be the original score minus the score after clipping at $U$, using the same affine slope. There are $\zeta,c_1,c_2>0$ with
$$
     \|D_t\|_p\le C U^{1-r/p},\qquad
           1\le t\le 4T,\quad T=\lfloor\exp(c_1 U^\zeta)\rfloor .
                                                               \tag{TC4}
$$
Indeed use the event of (NI1) including the exclusion of upper values above $B$. By (TC1) the exception is bounded by $C(t+1)^{C_0}\exp(-c_2 U^\zeta)$ at some $\zeta>0$, independent of the output. We include in the good event all the tests from 293 and the same defect count in the last $4m$ layers of the backward cone. Use the same bounds for absolute path costs at duration less than $l$ with the right hand side $Cl$ by using the square of side $C l$. These extra requirements have the same exceptional probability.

Here is a refinement for the terminal window. Let $K$ count all defects $W<-B$ in this deterministic cone of duration $\min(4m,t)$, so $K\le N$ on the good event. Let $F$ sum $(-B-W)^+$ over the last $\min(K,t)$ layers of the same cone, including the output. We claim on this event
$$
                    0\le-D_t\le(F-U/2)^+.                    \tag{TC5}
$$
Indeed the $U$ scores dominate. Unless $D_t=0$, a chosen $U$ optimizer contains a site of $W<-U$, necessarily in the final $2m$ layers by (NI1). At duration $t>4m$ retain the path up to a time $c$ between $t-4m$ and $t-3m$ at distance greater than $3l$ from all defect times in this cone, possible by $O(Nl)=o(m)$. There is no change of score on this retained piece. Otherwise take $c=0$ with the free affine input.

Take the $B$ optimum from this start to the output with these boundary conditions. Its value is at least that of the $U$ optimizer on this piece plus $U-B$. As in [293 §3](../293-negative-interior/proof.md), surround each defect time on this piece by a time interval of radius $l$, truncating at the free start and the output, and merge overlapping intervals. Perform the same detours with $K+1$ choices. Every component has length at least $l$, unless it is the entire evolution from a free input of shorter duration. With retained endpoints the required balance of the $B$ optimum follows exactly as there, since the entire prescribed portion has length at least $3m$ and balanced endpoints in the $U$ environment. With a free input and duration at least $l$ use the free balance test. In the component touching the output, the alternatives are distinct at every defect time **except possibly in the last $K$ layers**. They suffice to avoid all defects outside those layers. If the entire free duration is less than $l$ and at least $K$, take $K+1$ paths from the output in reverse order with respectively $0,\ldots,K$ reverse moves left in the first $K$ steps, then a common pattern, for example all stays. This gives the same separation and costs $O(l)$ including the affine input. If $t<K$ keep the $B$ optimizer unchanged, since the final layers already cover it.

The constructed path loses $O(Nl)=o(U)$ at most from the $B$ optimum in that environment. Its further loss going to the original array is at most $F$. Concatenation with the retained portion proves (TC5) because $U-B-o(U)\ge U/2$.

We have $\mathbb E F^r\le C$ even without the good event. On $K=k\ge1$ at most $(k+1)^2$ sites are summed. Bound the $r$th power by $(k+1)^{2r-2}$ times the sum of individual powers on these deterministic layers. A nonzero summand requires exactly $k-1$ defects in the rest of the cone, independent of this site's value. Their probability is at most $(C m^2 B^{-r})^{k-1}$ by the tuple bound. Hence the sum of expectations over $k$ is bounded by
$$
          \mathbb E |W|^r
             \sum_{k\ge1}(k+1)^{2r}(C m^2 B^{-r})^{k-1}
                 \le C.
$$
By (TC5) the good part of $\mathbb E |D_t|^p$ is at most $C U^{p-r}$. On the exception use Hölder at order $r$ and, for instance, the bound $\|D_t\|_r\le C(t+1)^2$ obtained by summing absolute changes throughout the cone. Taking $c_1$ sufficiently small makes this part exponentially small in $U^\zeta$, proving (TC4).

For either law the expected score at station zero differs from $t b(d)$ with its own $b$ by at most $C\sqrt{t\log(2t)}$ by (SQ1) of [134](../134-ordinary/proof.md). Indeed compare all starts on the first line to their shapes, and the maximum of the deterministic values to the contact rounded to the nearest lattice displacement. This rounding costs $O(1)$ by uniform interiority and concavity. At $t=T$, (TC4) yields the first assertion in (TC2) on choosing $E_U=T^{\epsilon_0}$ up to a bounded factor for sufficiently small $\epsilon_0>0$. This also bounds $|f_U-f|$ on compact interior intervals by duality, since supporting slopes there are uniformly bounded by [115](../115-tail/proof.md).

## 2. From scores to the stationary differences

On the given common array use one affine starting line at time $-2T$ for both evolutions. Use lattice station-time coordinates $(i,t)$ for physical sites $(-i,i-t)$, with heights $B^d((-i,i-t),0)$. For every axis edge joining sites at times in $[-T,T]$, the stationary difference differs from its affine approximation in $p$-norm by at most $C T^{-\kappa_p}$ for some $\kappa_p>0$, for either law. This is the uniform approximation at the actual age of that edge in [153](../153-spread/proof.md), since $p<r-1$ and the representation uses identical last layers. For a displacement $x$ with $|x|_1\le E_U$ join zero to $x$ by $|x|_1$ axis edges, reversing signs where necessary. For $\epsilon_0<1$ all their times are in the required range for large $U$. Summing the approximation errors costs at most $C E_U T^{-\kappa_p}$. **The affine differences themselves telescope** to the two absolute scores at the endpoints. Each happens at a duration between $T$ and $3T$ from the line. Thus (TC4) bounds the remaining comparison by $2C U^{1-r/p}$. Taking $\epsilon_0<\min(1/4,\kappa_p/2)$ proves (TC2) with $\eta=\zeta$, $c=c_1\epsilon_0$.

## 3. Rates

Take $U$ the next sufficiently large integer at least $(c^{-1}\log(2+2k))^{1/\eta}$. The bounded-law gamma comparison (BL1) of [93](../93-bounded/proof.md) bounds the centered clipped axis scores at length $k$ in $p$-norm by $C_p U\sqrt k$. The endpoint means are uniformly bounded on the label compact and the shift there is $O(U)$. For the gamma variable use the centered sum of $k$ independent mean-one exponentials multiplied by the stated scale, whose $p$-norm bound follows for instance by expansion at a larger even integer moment. The centered antidiagonal sum has the same estimate by an axis decomposition. Now apply (TC2) at the indicated length, also subtracting means by centering the comparison. This gives (TC3) for single increments, taking $D=1/\eta$ or larger. The dyadic maximum inequality using stationary differences gives the maximal estimates, since the cost ratios are bounded by $C2^{j(1/p-1/2)}$ at level $j$. The mass estimate follows by $(k+1)q_k^d\le\mathbb E|Z_k^d|^2$ from (U2).

Finally take $A(w)=C\sqrt w\log^D(2+w)$ for large $w$, increasing the coefficient and extending by a matching multiple of $\sqrt w$ at smaller arguments as in 287. This passes (VQ1)–(VQ2) of [273](../273-variable-quantile/proof.md) on any slight enlargement. Apply (VQ7) there and the inversion in [287 §3](../287-stationary-width-rates/proof.md), giving the second line of (TC3), for example with $D'=2D$. $\square$

The polylogarithmic cost in this proof comes from the upper estimate on spatial sums for the bounded law at the chosen cutoff. While (TC2) gives a coupling at many lengths for each cutoff, it gives no control yet over the dependence of the limiting diffusivity on the lower cutoff.
