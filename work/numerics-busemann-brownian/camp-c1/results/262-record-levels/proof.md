# Record levels of an independent past and future

Use [261, (MX15)](../261-maximum-criterion/proof.md) with the unconditioned hypotheses, i.i.d. weights with absolute moment $r>5$ and top mass below $p_c$. Fix $d<e$ in a compact interval, set $h=e-d$, $v_*=(b(d)-b(e))/h$ and omit the labels in $U,R,Q,H=H^d,G=G^e$. Put $C_i=G_i+W_i$, the reverse profile that includes the site. Write a prime for the next time. At each site define
$$
 \begin{split}
       K_i&=R_i-R_{i+1},\qquad D_i=R'_{i+1}-R_{i+1},
              \qquad S_i=R_i-R'_{i+1},\\
       n_i&=(H_i-H_{i+1})^+,\qquad
       \bar n_i=(C_{i+1}-C_i)^+ .
 \end{split}
$$
Here $R_i$ uses every station at or to the right of $i$.

**Theorem.** For every fixed $h>0$, $Q_i$ has finite moments of orders below $r-2$. No uniform bound on the scale of its first moment as $h\downarrow0$ is claimed. The following exact identities and uniform estimates hold.
$$
 \begin{split}
       K_i&=D_i+S_i,\qquad K_i'=S_i+D_{i-1},\qquad S_i,D_i\ge0,\\
       D_i&=(n_i-Q_{i+1}-\bar n'_{i+1})^+,\qquad S_i\le(C'_i-C'_{i+1})^+,\\
       Q'_i&=(Q_i-n_{i-1}+\bar n'_i)^+,\\
       \mathbb E K_i&=h,\qquad \mathbb E D_i=h v_* .
 \end{split}                                                   \tag{RL1}
$$
Select a level $u$ and the field by the probability
$$
             \mathbb E_* F=h^{-1}\mathbb E\int_{R_1}^{R_0}F\,du
                                                \quad(t=0).   \tag{RL2}
$$
Write $X_t$ for the station of that level on cut $t$, with $R_{X_t+1}<u\le R_{X_t}$. The process as seen from this level is stationary. It has steps zero and one with mean $v_*$. Uniformly in $d,e$, including arbitrarily small $h>0$,
$$
 \begin{split}
    \sup_{z\in\mathbb Z^2}\mathbb E_*|W_z|^a&\le C_a
                                                  &&(0<a<r/2),\\
    \sup_{z\in\mathbb Z^2}\mathbb E_*|H^f_{z+(1,0)}-H^f_z|^a
                                         &\le C_a
                                              &&(0<a<(r-2)/2),\\
                      \mathbb E K_0^p&\le C_p h
                                              &&(1\le p<r/2).
 \end{split}                                                    \tag{RL3}
$$
Here $z$ is in station and time, cut zero is used at $K_0$, and the tested slope $f$ lies in any fixed compact. The second bound also holds for a reversed arriving profile.

For the slope mass of $I=(a,d]$ with $a<d$ as in [208](../208-slope-collisions/proof.md), one has
$$
             \mathbb E[D_0(I) S_1]
                       = |I| h (v_I-v_*),\qquad
                   v_I=(b(a)-b(d))/|I|.                       \tag{RL4}
$$
Thus the interaction at a first meeting is known even though $K$ uses the full independent future. Finally with $\Delta=U_1-U_0$ at the fixed cut, (MX16) of 261 is equivalent locally to just
$$
                        \operatorname{Cov}(\Delta,Q_1)\le C
                                                 \quad(d<e). \tag{RL5}
$$
This last bound remains open.

## 1. Integrability at fixed separation

For each fixed small $\delta>0$, every $\eta>0$ small enough and large $L$, one has uniformly in $f$ on a compact
$$
  \mathbb P\left\{\max_{|j|\le L}
               |H^f_j-H^f_0-fj|>\delta L\right\}
                              \le C_{\delta,\eta} L^{2-r+\eta}. \tag{RL6}
$$
Here is a simultaneous version of the test for (VD2) in [215](../215-variance-doubling/proof.md). Choose $\epsilon$ in [154](../154-slope-control/proof.md) with $2r\epsilon<\eta$. At depth $N=\lceil B L\rceil$ and all dyadic multiples use the ordinary tests of (SLP1) for all roots in this interval. For each depth $n$ the squares of side $2n$ about the roots are contained in one square of side at most $5n$. By [115, (T2)](../115-tail/proof.md) the total failure probability is at most $C N^{2-r+\eta}$ after enlarging the fixed error constant, summing dyadically. On success (SLP2) places all endpoint fractions at depth $N$ in a fixed interior compact with derivative within $O(N^{-\epsilon/(1+\nu)})$ of $f$ in the slope notation here. Increasing the fixed passage error constant in (SLP1) leaves (SLP2) valid with changed constants by summation of (SLP4).

Recover to the depth-$N$ endpoint from either of two roots $0,j$. The other root can reach the same endpoint for $B$ large because the two fractions differ by at most $1/B$. Recovery and domination bound the profile difference on the two sides by ordinary passage differences to these two endpoints. For each such difference the total shape error relative to $fj$ is bounded by $L$ times the maximum derivative error on the connecting fraction interval. By uniform continuity of the shape derivative on an interior compact and (SLP2), this is below $\delta L/2$ for $B$ fixed sufficiently large and then $L$ large. The ordinary errors are $O(N^{1-\epsilon})$ and fit in the remaining allowance. This proves (RL6). By reversal and a union bound on $O(L)$ weights the same centered estimate holds for $G$.

For $y$ large take $L=\lceil y/h\rceil$. If $Q_0>y$, either the centered sum for some $0\le j\le L$ exceeds $y$, or in a larger dyadic shell $l< j\le2l$, $l=2^k L$, it exceeds $hl$. Apply (RL6) at a sufficiently small fixed $\delta$ depending on $h$ and sum to obtain probability at most $C_{h,\eta} y^{2-r+\eta}$. This gives the asserted moments by taking $\eta$ small, including second moments.

## 2. Movement of the records

From the two recursions
$$
      U'_j=\max(H_{j-1},H_j)+C'_j,\qquad
      U_j=H_j+\max(C'_j,C'_{j+1}),
$$
we get $R'_{i+1}=\max(R_{i+1},H_i+C'_{i+1})$. Thus $R_{i+1}\le R'_{i+1}\le R_i$. In particular
$$
        D_i=(H_i-H_{i+1}+C'_{i+1}-G_{i+1}-Q_{i+1})^+ .
$$
In this expression $G_{i+1}=\max(C'_{i+1},C'_{i+2})$, so the extra difference is nonpositive.
It is exactly $-\bar n'_{i+1}$. Thus the formula in (RL1) follows, including the replacement of $H_i-H_{i+1}$ by its positive part inside the positive part. The analogous bound on $S_i$ follows by comparing $H_i+C'_i$ with $H_i+C'_{i+1}$. Since $U'_i-U_i=n_{i-1}-\bar n'_i$, subtraction gives the stated recursion for $Q'_i$. Also $R_i=U_i+Q_i$ is a field with stationary differences. The spatial and temporal expectations of its increments are those of $U$, since $Q$ is integrable and stationary. This gives the means of $K,D$ and completes (RL1).

Each cut partitions the level line since $R$ is nonincreasing and diverges to the two opposite infinities. Indeed $U_j/j\to-h$ almost surely as $|j|\to\infty$ and taking the right supremum retains the divergence. The length staying at station $i$ is $S_i$ and that moving one station right is $D_i$. These statements follow by splitting $(R_{i+1},R_i]$ at $R'_{i+1}$. As in [209 §1](../209-selected-level/proof.md) this gives stationarity under translation to the chosen level after each time step. Explicitly split (RL2) according to the possible new stations $j=0,1$, translate by $(j,1)$ and sum. At the new origin each level there has exactly one prior cell at $-j$, so this recovers the full integral over that cell. Subtract the change of pin from the level when translating. Only differences are used, and all lengths are invariant under this translation. The average speed follows by (RL1).

## 3. Selected moments without a fresh half-plane

The marginal of the field in (RL2) has density $K_0/h$. In particular almost sure properties of all ordinary arrays and fields hold in this measure for each $d,e$. We will bound time averages along **all** paths from a fixed station in the ordinary array before using this absolute continuity.

Here is a useful box estimate. For integer $l\ge1$ partition station and time into squares of side $l$ and assign to each a bad event using weights within a fixed multiple of $l$ of it, of probability at most $p$. For fixed $l$ the upper limiting fraction of the first $N$ vertices whose boxes are bad, maximized over directed paths starting at the origin, is almost surely at most $C\sqrt p$, where the constant depends only on the allowed enlargement. One can also translate all boxes and events by any fixed displacement with the same estimate. To verify this, color boxes by the two index residues modulo a sufficiently large integer to make same-color tests independent, as in [173 §2](../173-deletion/proof.md). Box indices on each path are weakly increasing in both coordinates, in a box of size $O(1+N/l)$ in indices. A prescribed chain of $q$ distinct boxes of a color costs at most $p^q$. The number of choices is at most $\binom{\lceil C(1+N/l)\rceil+q}{q}^2$, and $q\le C'(1+N/l)$. Thus the chance of $q\ge C''(1+N/l)\sqrt p$ specified in number or more is at most $C 2^{-q}$ at the starting integer threshold, for large enough $C''$, by the binomial bound. For $p>0$ sum over $N$ at fixed $l$. The case $p=0$ is immediate. Each box costs at most $l$ steps and there are finitely many colors.

Apply this to the single-site test $|W_z|>u$ at every fixed offset $z$, with $l=1$. Under (RL2) its probability is the expectation of the fraction along the level path by stationarity. Taking an upper limit uses the almost sure bound and the reverse Fatou inequality for bounded fractions. Thus
$$
                  \mathbb P_*(|W_z|>u)\le C\sqrt{\mathbb P(|W|>u)} .
$$
This proves the first estimate in (RL3).

For gradients at $z$ use two neighboring roots and the ordinary tests of (SLP1) at depths $l=2^j l_0$, $j\ge0$, $l_0$ a large integer. If every test succeeds, (SLP2) gives interior fractions at depth $l_0$ and hence joint accessibility for large $l_0$. The comparison to the same two endpoints and the ordinary shape estimate as in §1 then bound the absolute single gradient by $C l_0$. This is an ordinary almost sure implication, retained under (RL2).

Fix one depth $l$ in this list. For **all** neighboring root pairs in an $l$-box, failure of the test at this depth is covered by a single simultaneous passage event of 115 on a fixed enlargement, converted between the two coordinate systems by the lattice linear map. Its probability is at most $C_\eta l^{2-r+\eta}$ for any given small $\eta>0$, choosing $\epsilon$ small first. The passage constant may be enlarged as in §1. At each time on the selected path, count failure of the root-pair test at the prescribed offset relative to the current position. By stationarity under (RL2) the expected fraction equals the probability under (RL2) of failure for the original root pair at $z$. Each such failure is charged to a bad box on the path translated by $z$. The almost sure fraction estimate for this fixed $l$ and bounded reverse Fatou give probability under (RL2) at most $C_\eta l^{-(r-2-\eta)/2}$. Apply the union bound **in the selected probability** over the depths, obtaining
$$
        \mathbb P_*(|H^f_{z+(1,0)}-H^f_z|>C l_0)
                                    \le C'_\eta l_0^{-(r-2-\eta)/2}.
$$
The same test applies to the reversed array. Integration gives the second part of (RL3). All constants are independent of the offset since we count paths translated by that offset. Finally $K_i\le |U_{i+1}-U_i|$ since $R_{i+1}\ge U_{i+1}$. Use $U=H+C-W$ and the two selected estimates at exponent $p-1$, then (RL2). This proves (RL3), including $p=1$ by the mean.

## 4. Flux and the covariance term

For $I=(a,d]$ let $S_i(I),D_i(I)$ be the nonnegative stationary staying and moving masses in 208, so $S_i(I)+D_i(I)=J_i^d-J_i^a$ for $J_i^d=H^d_{i+1}-H_i^d$. In particular $S_i(I)D_i=0$ since $S_i(I)>0$ requires $J_i^d>0$, which makes $n_i=0$. Use the same two-time computation as in (SC1) of 208 for $M_i(I)=S_i(I)+D_i(I)$ and $K_{i+k}$. Their new values are $S_i(I)+D_{i-1}(I)$ and $S_{i+k}+D_{i+k-1}$. Cancelling the equal-type products by stationarity shows that
$$
          \mathbb E[D_i(I) S_{i+k}]-\mathbb E[S_i(I)D_{i+k-1}]
$$
is constant in $k$. Its limit at infinity is $|I|h(v_I-v_*)$ by (RL1) and mixing of the common i.i.d. array under station translations, using second moments from 117 and (RL3). At $k=1$ this proves (RL4).

Finally $K_0=(-\Delta-Q_1)^+$ and $Q_0=(\Delta+Q_1)^+$. Taking squares and expectations gives
$$
           h\mathbb E Q_0
             =\tfrac12\big(\mathbb E\Delta^2-\mathbb E K_0^2\big)
                                +\operatorname{Cov}(\Delta,Q_1). \tag{RL7}
$$
Indeed the mean of $\Delta$ is $-h$ and the two $Q$'s have identical second moments. The first term is uniformly bounded by (RL3) and 117. This proves the equivalence with (RL5). $\square$
