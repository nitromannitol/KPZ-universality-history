# Overlap for two ordinary witnesses with the full hidden area integrals

Assume (UM1) and (VS1) under the hypotheses and at the levels of [199](../199-fresh-bracket/proof.md). Use the alignment there, requiring here that descendants at the fixed refinement lag are also identified by integer translation. Within each band the time grid is the same as in [197](../197-slack-band/proof.md) and the ratios between parent and descendant scales obey (G2). The two terminal lengths may differ, tending to infinity with bounded ratio. Use the same model, label and levels for the shared comparison and common test constants. These bounds apply uniformly on either of two subbands of (NA1) using the stated geometric tests with sufficiently large fixed box radius $D$. Alignments satisfying these requirements will be specified later.

At a report $\mathfrak h$ write $a(\mathfrak h)$ for the full ordinary density and $b(\mathfrak h)$ for the full displaced density as in [112](../112-overlap/proof.md). Use the same notation with an additional argument $y$ for the densities at a refinement. Thus the integrals there are against the measure $M_{\mathfrak h}$, which sums over descendant cells and uses the product law on the new weights exposed in the parent box. The densities have no passing restrictions. Fix $0<\delta\le1$. An ordinary qualifying report admits passing old **ordinary** choices in 199 with $g_i\ge\delta A$ in the positive-density sense of that result. The width $D$ below can be chosen independently of $\delta$.

**Theorem.** Take two qualifying reports at a common level, with a fixed sufficiently large lag $l$ in progression steps to their aligned refinements. For any $L\ge1$ and $z_1,z_2\in\mathbb R$, put
$$
        X_j(y)=\min\{L,b(\mathfrak h_j,y)/a(\mathfrak h_j,y)\}
$$
with value zero when the denominator vanishes. Then $a(\mathfrak h_j)\ge c_\delta>0$ and
$$
    |z_1-z_2|
         \le C_\delta\sum_{j=1}^2\int |X_j(y)-z_j|\,
         \frac{a(\mathfrak h_j,y)}{a(\mathfrak h_j)}
                                      \,dM_{\mathfrak h_j}(y).        \tag{AO1}
$$
The constants and lag can depend on the fixed tests and $\delta$, independently of $L$ and the two lengths. In particular this compares the full displaced density in the refinement, although the parent qualification uses ordinary realizations only.

The lower ordinary bound follows from (FB1) with $\epsilon=1/2$. Use the common prefix of 199, including its $E$, $E_{\rm full}$, $I=[-h,h]$, $h=T/8$, and the two reference stations at $s_1$. Given a descendant $c'$, the ordinary reference test is a first backward meeting of the two reference paths in $c'$. For a displacement at a source in $c'$ the reference test requires that all maximizing ancestries of each reference station use its own indicated mark. Work with the common centered difference $m^\star$ of the normalized reference heights for a given filling and option. It satisfies $|m^\star|\le 2B$ on $E$. We use the prescription below to make the side decisions independent of the hidden filling on the reference tests. The only modulus needed is on an auxiliary product sample.

## 1. Auxiliary bounds at a finite set of times

Let the auxiliary product array of 199 on $I$ be extended by independent ordinary weights to $[-T/2,T/2]$ and further as needed. Its marginal law is product, even though it agrees with the common fresh draw in the parent box on $I$. Below, failure probabilities refer to this marginal before any other prefix requirements. Additional tests with total failure probability below $p_{\rm meet}/4$ may be used in $E_{\rm full}$. Split this budget into a fixed number of smaller positive allowances.

First fix large constants $C_3,D_0$ such that the following hold with failure within the first allowance, independently of $\delta$.

* On any portion in $I$ ending or beginning at $|X|\le2$, the score satisfies $e\le C_3-c\,d_X$.
* For endpoints at $|X|\le2$ in $I$ at least $T/32$ apart in time there exists a path with $e\ge-C_3$. Every maximizing path for such endpoints lies in $|X|\le D_0-1$.
* From any point $|X|\le2$ forward by any duration $n_0\le t\le T/32$ still in $I$ one can connect at score at least $-C_3$ to the station nearest the same moving position, by a path in $|X|\le D_0-1$. Here $n_0$ is the base duration of 196.

Indeed the first bound is (PP2) of [145](../145-power-passage/proof.md) summed over a bounded number of bins, in either endpoint convention. The other two use the fixed-vertex product construction of [196, §§1–5](../196-slab-tests/proof.md). To spell out this use, take a deterministic center of the given cell type and orientation, with time origin at its center. The interval $I$ and the dyadic subblocks are in the auxiliary product law. We may locate this data about a fixed vertex of age nearest $t_*$ and centered within one of its line by translation, with the actual local origin translated with it. The same proof applies to this one centered interval since only the margins for the enlarged cutoff strip and time range were used at a fixed vertex. The failure of the deterministic cutoff costs $o(1)$ by (VS1). The simultaneous base tests for lengths $[n_0,4n_0]$ have failure $o(1)$, and for this one level the bound (LT8) summed over $m$ is arbitrarily small with large fixed $Z_0$. The lower construction in §5 there gives arbitrary long connections at durations at least $T/32$, and also the nearest-line endpoints at every duration at least $n_0$, with confinement to a fixed enlargement. The first upper estimate forces the confinement of every long optimizer on enlarging $D_0$. Require $D\ge D_0+2$ before the dependent choices in 199. These comparisons are all in a product array and their constants can be fixed before $B$ in (FB5).

Next we claim that one can take a fixed $\lambda>0$ below $1/16$ so that for **any fixed finite set of dyadic times** $w$ in the slab $I$ with $h-w\ge T/32$ the following holds for all large $T$ up to the second allowance. Times here are dyadic fractions of $T$ relative to the origin of the extended slab. For the full normalized kernel $K/A$ from $w$ to $h$, varying the initial station in $|X|\le2$ by at most $3\lambda$ in scaled position changes its value by less than $\delta/256$, simultaneously for all endpoints there, on the preceding lower bounds. The size threshold can depend on the finite set. The choice of $\lambda$ does not.

For this use the **discrete** comparison (SL8) and its finite-collection bound in [165](../165-short-links/proof.md). Choose its lower threshold $H_0>C_3$ and its spatial window greater than two. Fix its auxiliary confinement constant, denoted here by $L_0'$, large for the common error $p_{L_0'}$ there. Then fix the comparison mesh parameter $M_0$ a sufficiently large power of two to have $2/M_0<1/32$, $C_{L_0'} M_0^{-\delta'}$ within the remaining modulus error allowance, and $C M_0^{-\eta_2}<\delta/1024$ in (SL8). Use mesh parameter $M_0$ there and $3\lambda<M_0^{-P_2}$ with its exponent on the position separation. The error in value besides $C M_0^{-\eta_2}$ is bounded by the largest positive weight in a fixed window over the auxiliary slab in units of $A$. This tends to zero in probability by (VS1) since the window has $O(T W)$ sites. Both directions of the comparison apply since each long kernel is bounded below on our tests. The finite-collection bound first chooses the constants independently of the number of dyadic cut pairs, then takes $T$ large for that collection. This proves the claim without asserting a uniform rate of convergence over all possible time meshes.

Finally take a sufficiently small **dyadic** $\rho_0>0$, below $1/128$. Require that in $I$, every path inside $|X|\le D+1$ of duration at most $3\rho_0 T$ and $e\ge-4C_3-2$ has diameter less than $\lambda/4$. This has failure within the remaining allowance by (SL2) of 165 at the original slope. Indeed take its integer subdivision size $\lfloor1/(2\rho_0)\rfloor$ and use (G2) to make the coefficient of diameter there grow as at least a positive power of $1/\rho_0$. First take $\rho_0$ sufficiently small depending on the fixed window, then $T$ sufficiently large. Again the positive weight maximum tends to zero after normalization. The constants in the long spatial comparison have already been fixed. For each descendant center time $u$ in parent coordinates use
$$
                             w=u+\rho_0 T .
$$
Once the fixed refinement lag is chosen, this is one of a finite set of dyadic times since the time cells have lengths $T_i/8$ on the common grid and center times given by their midpoints. We have $|u|\le h/2$ and $h-w\ge T/32$ for all such descendants. The claim just established applies to the entire set.

Let $E_*$ be $E_{\rm full}$ with these extra auxiliary tests. It has probability at least $p_*>0$ uniformly. Choose the fixed lag large so each closed descendant box including both possible marked sites lies inside $H^-$ and satisfies
$$
              |s-u|<\rho_0 T/4,\qquad
                           |X-X_0|<\lambda/4
$$
where $X_0$ is the moving position through its center, $|X_0|<1/16$. This uses (G2), the fixed box radius, the center errors and the parent cell bounds. There is no dependence of the above choices of $\lambda,\rho_0$ on the lag.

## 2. A common estimate visible outside a descendant

For each $c'$ let $E_{c'}$ require $E$ and positive conditional probability of $E_*$ given the common fresh prefix outside the closed descendant's fresh set (thus retaining the uncharged bottom cut). The auxiliary data are integrated out in this condition. Almost surely $E_*$ implies every $E_{c'}$, since for each size there are only finitely many descendants. At a fixed such visible prefix we may use a completion with all the auxiliary requirements. We claim that there is a number $m_0(c')$ determined by the visible prefix such that on $E_{c'}$, for **every** hidden filling and option giving the corresponding reference test,
$$
                     |m^\star-m_0(c')|<\delta/64,\qquad
                                 |m_0(c')|\le2B .            \tag{AO2}
$$

Consider a reference trajectory through the indicated meeting or mark, selected in the ordinary case and maximizing in the displaced case. After the meeting or mark it is ordinary. It stays inside the common parent box up to the reference cut $s_1$ by 199. Take its last contact $p$ after and including that visit with the box
$$
                    |s-u|\le\rho_0 T,\qquad |X-X_0|\le\lambda.
$$
The time is at most $w$. From $p$ onwards the portion through $h$ uses only visible ordinary weights, omitting $p$ itself, since any altered transition has already occurred.

If the contact is before $w$ it lies within $1/W$ of a lateral boundary on the inside. From $p$ in the auxiliary completion use the connection to the nearest moving-line station after $3\rho_0 T$ steps. This is available for large $T$ since $n_0/T\to0$ by (LT3) and the time range is within $I$ by $|u|\le h/2$, $\rho_0<1/128$. Its duration is below $T/32$. Its diameter is less than $\lambda/4$ by §1. Its portion to $w$ thus avoids the descendant box and is available in the visible shared array. This portion has $e\ge-2C_3$ by subtraction of the unused suffix using the upper bound at its far endpoint (enlarge the initial endpoint window in §1 from two to three for rounding if needed). If $p$ is at $w$ use the empty path. From that end at $w$ use a full auxiliary connection to the trajectory's station at $h$, within $2\alpha$ of its respective nominal center as in 199. It lies in the agreement window and the entire interval is above the hidden box. This gives an available candidate of score at least $-3 C_3$ from $p$ to that station. Optimality and the upper bound from the known end at $h$ imply the actual piece $p$ to $w$ has $e\ge-4 C_3$. This piece is visible and inside $|X|\le D$. By §1 its diameter is less than $\lambda/4$. Both trajectories therefore have position at $w$ within $2\lambda$ of $X_0$.

For each reference take the normalized centered continuation $K_{\rm L}(x)$ or $K_{\rm R}(x)$ from a station $x$ at $w$, restricted to the shared box and to $|X|\le2$ on the intermediate cut $h$. These values are visible and finite on $|X(x)|\le1$. Indeed one may use a long connection and a rounded line to the reference over the remaining fixed positive time fraction, within the box at interior velocities. The full auxiliary kernels from $w$ to all the permitted intermediate stations at $h$ with these starts are attained within the box. Thus adding the remaining offsets and maximizing preserves the bound $\delta/256$ in §1 on changes by $3\lambda$, dropping any infeasible offsets. At the two actual stations $x_{\rm L},x_{\rm R}$ the required restricted continuations realize the reference values after adding their inputs. Testing the other terminal at those inputs gives
$$
    K_{\rm L}(x_{\rm R})-K_{\rm R}(x_{\rm R})
       \le m^\star\le K_{\rm L}(x_{\rm L})-K_{\rm R}(x_{\rm L}).
$$
Choose the station nearest $X_0$ at $w$, take the difference of its two values and project it onto $[-2B,2B]$. With any bounded default when undefined this is the visible $m_0(c')$. Each bound differs from the unprojected value by less than $2\delta/256$, proving (AO2) by (FB5). All uses of the auxiliary completion are on visible weights or to prove the existence of competing paths there.

## 3. Exact agreement in the refinement

For each history choose an ordinary witness. Its normalized bracket in (FB7) has one side about zero of length at least $\delta/2$. For the visible prefix on $E_{c'}$ impose on each history separately the suffix tests $\mathcal S$ of 199 with
$$
                         m_0(c')+H
$$
on that side at absolute value strictly between $\delta/8$ and $3\delta/8$. Here $H$ is the route difference of 199. It uses only the visible relative lists, old exterior prices and suffix. Since the target for $H$ has length $\delta/4$ inside the permitted range, (FB8) gives conditional probability at least a fixed $c_\delta>0$ at large sizes in either history. No hidden filling or option is used in this choice.

On a hidden filling giving its reference test, (AO2) puts $m^\star+H$ strictly in the bracket for both histories when their respective suffix tests hold. By (FB6)–(FB7) and 199 §3 the terminal pair uses distinct sides and hence has its meeting or displaced success in the descendant as required. Conversely (FB6) already restricts all terminal optimizers to the two routes on every hidden filling and option on $E$. In the ordinary case a meeting in the descendant requires distinct selected sides since a common side gives a common selected input at $h+\tau'$ strictly later than the cell. The sides are then in the prescribed order by the ordinary parent rule, and the reference test follows. For displaced success a common winning side for the two terminals would give a common maximizing prefix, forbidden by the two different required marks. The distinct winning sides must be ordered, since reversed order from the prescribed marks would force an intersection after the altered layer and again allow a common prefix. For these distinct sides the sets of attainable marked origins are the reference sets by 199, giving the reference test. This proves equivalence without imposing any regularity on the hidden data.

Let $\Pi_{c'}$ be the product law of the visible shared prefix inside the parent box with the descendant's fresh sites omitted. The corresponding summand in $M_{\mathfrak h_j}$ factors into this law and the suffix law for that history. At each such prefix on $E_{c'}$ let $\mathfrak a_{c'}$ be the ordinary fresh probability of the reference meeting in $c'$ and $\mathfrak b_{c'}$ the sum and area integral of the reference success tests with sources in $c'$, using the fresh hidden data. Put these densities zero off $E_{c'}$. They are common for the two histories because the reference tests are common and both marked sites are hidden, with the ordinary unused weights integrated as usual. The equivalence just proved yields on each specified suffix event
$$
       a(\mathfrak h_j,y)=\mathfrak a_{c'},\qquad
       b(\mathfrak h_j,y)=\mathfrak b_{c'} .                 \tag{AO3}
$$
In particular (AO3) holds for the full densities, including all real integration variables.

Set $\mathfrak x=\min(L,\mathfrak b_{c'}/\mathfrak a_{c'})$ with the zero convention. Restricting the integrals on the right in (AO1) to these events, and using $a(\mathfrak h_j)\le1$, gives a lower bound on their sum of
$$
 c_\delta\sum_{c'}\int \mathfrak a_{c'}
          (|\mathfrak x-z_1|+|\mathfrak x-z_2|)\,d\Pi_{c'}
 \ \ge\ c_\delta |z_1-z_2|\sum_{c'}\int \mathfrak a_{c'}\,d\Pi_{c'} .
$$
With a fresh draw of the descendant box included, each term of the last sum uses the same full prefix product law. On this law add the auxiliary randomness and restrict to $E_*$. All $E_{c'}$ hold there almost surely, and the ordinary reference meeting belongs to exactly one descendant cell, by (PM3) and the partition. Therefore the last sum is at least $p_*$, proving (AO1). $\square$
