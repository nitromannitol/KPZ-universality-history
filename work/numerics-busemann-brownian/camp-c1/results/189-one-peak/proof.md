# A prescribed weight before a successful source

Take the stationary hypotheses of [178](../178-future-density/proof.md), in particular **(UM1)** on an open set in addition to [117](../117-limits/proof.md). The two terminal stations at time zero are $0,k$ with $k\ge1$. In the successful-source measure $\nu_k$ write $\tau$ for the age of the source, and $W_i(-s)$ for the ordinary weights. Use $A=A_T$, $W=W_T=A^2$ from [96, (G1)](../96-geometry/proof.md).

**Theorem.** Let $L\ge2$, $T$ integer and $T\ge C L^P$, $k\le L W$. For every Borel set $E\subset\mathbb R$,
$$
 \sum_{s=T}^{2T-1}\ 
   \sum_{|i+vs|\le L W}
       \nu_k\{\tau<s,\ W_i(-s)\in E\}
      \ \le\ C L^P T W\log(2T)\,\mathbb P(\omega\in E).      \tag{EP1}
$$
The constants are independent of $E$. The tested site is strictly earlier than the source. No sign restriction or upper cutoff is needed. Constants and the polynomial powers may be increased a finite number of times, with uniformity on compact subsets as above.

We evaluate the mass from the last $s$ layers by two ordered translations with one modified input weight. To use spatial averaging, we keep track of the station carrying the changed weight when translating the profile. First we give the increment bound needed for both endpoint conventions.

## 1. Moving just one kernel endpoint

Let $K_s(i,j)$ denote the centered score from $i$ at $-s$ to $j$ at zero, charging arrivals. For $T\le s<2T$, consider deterministic endpoints in the windows $|i+vs|,|j|\le (L+10)W$. All communicate for $T\ge C L^P$. A change of either endpoint by $l\ge1$ stations within these windows satisfies for some $q>2$
$$
                  \|K_s(i,j)-K_s(i',j')\|_q
                                  \le C L^P\sqrt l .        \tag{EP2}
$$
In this statement the other endpoint is held fixed, and there is no spatial maximum in the norm.

Use $p>4$ as in [161](../161-conditional-motion/proof.md). For the output endpoint with $l\le W_s$, take the dyadic bracket proof of (CM14) there. Use the first successful bracket at $D$, starting at $C L^P$ and continuing to the last dyadic value at most $c A_s$. On its success the increment is bounded in absolute value by $D l/A_s$ plus two absolute centered stationary increments at $d\pm D/A_s$. For these fixed stations their $p$th norms are $O(\sqrt l)$ by [160, (FM2)](../160-four-plus/proof.md). Beyond the first choice of $D$, the preceding failure probability is at most $C D^{-p}$ by (CM13). Hölder at order $2<q<\min(3,p/2)$ gives summable norms bounded by
$$
                 C\sqrt l\,D^{1-p/q}
$$
using $l/A_s\le\sqrt l$ and $(D^{-p})^{1/q-1/p}=D^{1-p/q}$. The first choice costs at most $C L^P\sqrt l$.

At the last failure use its probability $C T^{-p/2}$ and the bound $C T$ on both kernels when their magnitudes are at most this large. The resulting $q$th moment is bounded since $q<p/2$. For $u\ge C_0 T$ either kernel exceeds $u$ in absolute value with probability at most $C_\delta u^{2-r+\delta}$ for any small fixed $\delta>0$, where $r>5$ is the weight moment. Indeed apply (T2) of [115](../115-tail/proof.md) on a square of side $\lceil C_1u\rceil$ containing the endpoints, reversing to the required charge convention. The deterministic plane and shape at the actual displacement cost at most $C T$, and the allowed error in (T2) is $o(u)$. This gives an integrable $q$th moment on the omitted tail on taking $\delta$ small. For $l>W_s$ use the third-norm absolute kernel bound of 161 and (G2). For moving the initial endpoint use space-time reversal as in 161 §2. The changed charge adds at most two absolute endpoint weights to the increment, after the common endpoint weight cancels. This proves (EP2).

## 2. Input and output translation

Choose a median $a$ with $\mathbb P(\omega\le a),\mathbb P(\omega\ge a)>0$. It suffices to prove (EP1) for $E\subset[a,\infty)$ or $E\subset(-\infty,a)$ of positive probability. Fix $s,i$. Use stationary heights $h$ at time $-s-1$ and let
$$
              H_j=\max(h_{j-1},h_j)+W_j(-s).
$$
Use at $i$ a weight conditioned on $\omega\le a$ for the first case and on $\omega\ge a$ for the second. Let $H'$ replace just that weight by an independent $U$ with the conditional law on $E$. We call $H$ the reference input. Together with the ordinary earlier and later layers its law is dominated by a fixed multiple of the ordinary law. $H'_i\ge H_i$ in the first case and $H'_i\le H_i$ in the second. All other sites agree.

From $H'$ apply the $s$ ordinary layers giving heights $Q_j$ at time zero. For integers $m\ge0$ consider separately the following two families $F_m,G_m$ in the **same** realization.
* For output translation take $F_m=Q_m,\ G_m=Q_{k+m}$.
* For input translation take the two outputs at $0,k$ after using $(H'_{j+m})_j$ instead of $H'$ with the same $s$ layers.

For either family write $X_m=G_m-F_m-kd$ and for $l\ge1$ write $D^G_{m,l}=G_{m+l}-G_m-ld$ and similarly for $F$. In particular $X_0$ is common. Let $\gamma$ be the increasing-index ordered translation at the input from $H'_j$ to $H'_{j+1}$, and let $V_F,V_G$ be the total variations of the two unshifted output maps along this translation. All heights can use the same pin. Only differences under a common translation enter.

Let $q_{s,i}$ denote the conditional mass for $\tau<s$ in the left side of (EP1), dividing by $\mathbb P(\omega\in E)$. The ordinary output and input translations give the exact identity
$$
 q_{s,i}=
    \mathbb E\!\int_{\rm out} X\,dG
           -\mathbb E\!\int_{\rm in} X\,dG,                 \tag{EP3}
$$
where the integrals use the respective ordered translations by one, the input one mapped to the two outputs, and $X=G-F-kd$ along each. In fact given the input, telescope the spatial comparison of [94 §1](../94-rectangles/proof.md) through the $s$ independent later layers, testing terminal $k$ with the linear difference. Its only off-diagonal derivative is $-1$ at zero and that term has the minus sign in (U2) of 117. It counts precisely the successful marks at these two outputs. The finite calculation allows this random input and unbounded weights by the integrability argument of [132 §1](../132-finite-depth/proof.md), since all finite sets of differences have finite second moments for each fixed conditional law. Conditioning on $W_i(-s)\in E$ changes only this input, because the displacement is strictly later. No stationarity at $H'$ has been used.

## 3. Norms independent of the replacement distribution

Take $M$ a power of two with $W/2<M\le W$. Use $T\le s<2T$ uniformly in the norms in this section, choosing any deterministic station $i=i_s$ with $|i+vs|\le (L+3)W$ at each $s$. We establish, for some common $q>2$,
$$
 \begin{split}
       \|X_0\|_q&\le C L^P A,\qquad
       \|V_F+V_G\|_q\le C L^P,\\
       \|D^G_{m,l}\|_q+\|D^F_{m,l}\|_q
                  &\le C L^P\sqrt l\quad(0\le m<m+l\le M)
 \end{split}                                                \tag{EP4}
$$
for both families. Reduce $q$ whenever needed. For the reference data the bounds follow from (FDen5) of 178 for the input translations and variations, and (FM2) in 160 for the output translations and $X_0$, by the domination just noted. The average over $s$ in (FDen5) may be restricted to $[T,2T)$ by nonnegativity. The reference domination factor is uniform even for arbitrary $i_s$.

Use $C_s(i,j)=K_s(i,j)+d(j-i)+s b(d)$ for the raw continuation. At either terminal $j=0,k$ a raised weight gives the maximum of the reference value and $H'_i+C_s(i,j)$. The centered difference between the two special candidates is $K_s(i,k)-K_s(i,0)$, of $q$th norm at most $C L^P A$ by 161. The difference of two maxima lies between the minimum and maximum of the corresponding differences of the entries. This proves the bound on $X_0$ in the raised case. At translate $m$ the special candidate is
$$
  H'_i+C_s(i,j+m)\quad\text{or}\quad H'_i+C_s(i-m,j)
$$
for output and input translation respectively. The plane in both increases by $ld$ on advancing $m$ by $l$. Apply (EP2) and the same maximum inequality to obtain the shift bounds. For variation of the input translation let $R(t)$ be the reference output to $j$ along its ordered motion, at a common parametrization of all the moves, and $R'(t)$ the changed output. We have
$$
   R'(t)\ \ge\ \max\{R(t),\ H'_i+\min(C_s(i,j),C_s(i-1,j))\}.
                                                               \tag{EP5}
$$
The entering value at $i-1$ has finished its move before the value at $i$ starts to move. Thus one of them always carries $H'_i$. Reference domination along the motion holds by linear interpolation. At either end $R'$ is the maximum of the reference end value and the corresponding special candidate. The variation of an output on any ordered translation is its two endpoint values minus twice its minimum. Indeed the maximum over the finished coordinates increases and that over unfinished coordinates decreases, and during a single move the output is monotone. By (EP5) the changed variation is therefore bounded by the reference variation plus $2|C_s(i,j)-C_s(i-1,j)|$. This gives the desired norm using (EP2).

For a lowered weight the changed outputs are at most the reference ones. At any translate in either family the possible loss to $j$ is at most
$$
          |H_i-H_{i+1}|+|C_s(z,b)-C_s(z+1,b)| ,
$$
where $(z,b)=(i,j+m)$ for output translation and $(i-m,j)$ for input translation. Indeed the unchanged input at the next station remains available. These losses have $q$th norms at most $C L^P$ by 117 and (EP2). This gives both the difference and shift estimates. On the ordered input translation the only candidates that can be lower are at $i-1,i$. All reference heights there during these moves belong to the interval spanned by $H_{i-1},H_i,H_{i+1}$. Station $i+1$ is unchanged by the replacement and its moving height lies between $H_{i+1}$ and $H_{i+2}$. Comparing with this station bounds the loss everywhere by
$$
      \operatorname{osc}_{i-1\le z\le i+2} H_z
           +\operatorname{osc}_{i-1\le z\le i+1} C_s(z,j) .
$$
The middle of the motion can therefore fall below the reference minimum by at most this quantity, with both endpoints no higher than their reference values. This proves the variation bound. All these sites communicate for the chosen polynomial threshold. This establishes (EP4).

## 4. Averaging over the position of the special weight

On the output motion the two variations at $F,G$ are $|F_1-F_0|,|G_1-G_0|$ for the output family. Thus on either motion the error of replacing $X$ within its integral by $X_0$ has expected absolute value bounded by $C L^P$ under the average of §3. Use the product of the variation of $G$ and the sum of the two variations. The terms $d X_0$ cancel in (EP3). Consequently it suffices to estimate for each family
$$
      \frac1{TW}\sum_{s=T}^{2T-1}\sum_{i\in I_s}
                         \mathbb E[X_0 D^G_{0,1}],
       \qquad I_s=\{i:|i+vs|\le L W\}.                     \tag{EP6}
$$
Here and below the law in each summand is that with the replacement at $s,i$. The estimates of §3 control also $T^{-1}\sum_s\sup_{i:|i+vs|\le (L+3)W}$ of the corresponding expected powers. Indeed one may take a maximizing index separately at each depth for each such estimate. Hence summing errors over all $I_s$ and dividing by $TW$ costs at most another factor $C L$.

Write $B_l$ for (EP6) with $D^G_{0,l}/l$ in place of $D^G_{0,1}$. We have $|B_M|\le C L^P$ since $A/\sqrt M\le\sqrt2$. For $2l\le M$, replace $X_0 D^G_{0,l}$ by $X_l D^G_{l,l}$ in the sum defining $B_l$. At each fixed $s,i$ the expectation after replacement equals that at position $i-l$ before replacement. For the input family translate only the stationary input and the special weight, leaving the future fixed. For the output family translate the entire array in space. All pins cancel. The interval of special positions has thus moved by $l$, with at most $2l$ unmatched terms for each $s$. By (EP4) and Hölder the resulting change is bounded by
$$
                    \frac{C L^P l}{Wl} A\sqrt l
                         \le C L^P \sqrt{l/W} .
$$
Average the old and new sums, use $D^G_{0,l}+D^G_{l,l}=D^G_{0,2l}$ and $X_l-X_0=D^G_{0,l}-D^F_{0,l}$. The extra term involving $(X_l-X_0)D^G_{l,l}/(2l)$ costs $C L^P$ by (EP4). Therefore $|B_l-B_{2l}|\le C L^P$. Iterating gives $|B_1|\le C L^P\log(2T)$. Substitution into (EP3) and multiplication by $TW\,\mathbb P(\omega\in E)$ proves (EP1). $\square$
