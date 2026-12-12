# Comparison of the two reported measures

Use the [common prefix](prefix.md) and the notation of [71](../71-history/setup.md). The two terminal separations $k$ used in a pair of histories may be different anywhere in $[n,n^2]$. They have the same $n$, record, cell sizes and bin length. We call the part after $s_1$ through the top cut $2T$ the suffix. Use
$$
 \delta_i=\ell/A_i,\qquad \ell=n^{-P_*}
$$
and let $z$ be the left edge of the reported bin. For a chosen old realization put
$$
 z'=\frac{z-(H_F^\circ-H_G^\circ)}{A}\in(-\delta_i,0].
 \tag{O10}
$$
The ordinary and displaced successes are as in (H6).

## 1. Suffix and two terminal evaluations

Use [70, Proposition 3](../70-routing/corridors.md) on the suffix with $z_1=z_0$, $z_2=L_0+1$, with a sufficiently large box radius $D\ge L_0+4$ and with its score bound parameter $B'=4B$ from (O3). Its $N$ links and $N+1$ pairs of pulses use the same $\alpha,\tau$ as in the prefix for the pulse geometry. Its duration is within $[T,2T]$. Take $N$ large enough also that
$$
 (2N+1)N^{-3}<\min(b_0/4,1/(D_{\max}+1)).
$$
Fix the gain large enough that
$$
 F_0>1000(B'+1)(N+1)(1+K_0)
$$
using $K_0$ from that proposition's link bounds, for every possible $N$. This $K_0$ concerns the constant term only and is independent of the age cutoff. Require items 1 and 2 of that proposition. Write $Q$ for the sum of the left free maxima on the suffix. For the pulse tubes at $s_1$ use the lists $r_p$ of Section 3 of [the prefix](prefix.md), restricted to the sites in each tube, which lie inside the corresponding $J_\iota$. At the top use the rewards $R_Y(p)$ from (H17) for each terminal, which there are independent of the option. These rewards have absolute values at most $B_0$ by (H18). Put
$$
 V_{\iota,Y}=\max\{r_{p_{\rm in}}+e(\pi)+R_Y(p_{\rm out})\},
 \tag{O11}
$$
where the maximum is in the prescribed route on side $\iota=\mathrm L,\mathrm R$ with the endpoints free in the corresponding end tubes. These values are finite by the route prescriptions. They are independent of the alteration choice and the hidden fill because the two relative lists are visible.

**Lemma 4.** Under the prefix and suffix tests, every selected path to $F,G$ for any option uses one of the two prescribed routes throughout the suffix. The normalized terminal values are
$$
 \frac{Z^\star_{\rm new}(Y)-\mathcal Z_Y}{A}
       =\max\{U^\star+V_{\mathrm L,Y},\,V^\star+V_{\mathrm R,Y}\},
       \quad Y=F,G .
 \tag{O12}
$$
Here $U^\star,V^\star$ are the two normalized prefix reference heights. With
$$
 q=z'-(V_{\mathrm L,F}-V_{\mathrm R,G})
 \tag{O13}
$$
the event of the new difference belonging to the reported bin is precisely
$$
 m^\star\in[q,q+\delta_i),
 \tag{O14}
$$
and on this event $F$ uses the left side and $G$ the right.

### Proof

For each terminal a candidate through either side, using all its free maxima and the connections between them, gives normalized value at least
$$
 P^\star_{\rm sum}+Q-25B'
 \tag{O15}
$$
by (O5), the total mismatch at most one, the link error at most $20B'$ in total and the lower bound on the top reward. This exceeds one, so a winner meets the box by (H20). Take the first-to-last contact portion there. On the prefix use (O6). On the suffix use the rule in Lemma 2 for a used pulse. For an unused one present, the corresponding portion has upper bound $1-d_{\rm end}+N^{-3}|X_0|$, with $d_{\rm end}$ the endpoint displacement. Indeed a proper cut strictly inside a pulse must be a lateral contact off both tubes, so (P6) or (P7) suffices. For a used one we have $f+2\alpha-d_{\rm end}$. On link portions use (P8) with constant $K_0$ and coefficient at least one.

Sum by (P1) with endpoint displacements, including the prefix coefficient $b_0/2$. The initial position is within $D+1$ of zero and the position coefficients have total less than the displayed bound above. With $\mathcal J$ the set of used suffix pulses and $\iota(j)$ their chosen sides, (H18),(H20) therefore give the upper bound
$$
 P^\star_{\rm sum}+\sum_{j\in\mathcal J} f_{j,\iota(j)}
       + B+2 B_0+4(N+1)+N K_0+2 .
 \tag{O16}
$$
Missing prefix or suffix portions cause no problem because the omitted pulse terms are treated as unused and $P^\star_{\rm sum}>0$. If a suffix pulse were missing, the sum over the used ones would be at most $Q+1-F_0$. This contradicts (O15). Thus the site at $s_1$ is in the corresponding initial tube and the path goes through the final tube at the top.

With all suffix pulses used, a switch or an excursion out of a designated link tube makes that link score less than $-200B'$. All other links, including any additional such violations, contribute at most $20B'$ in total. The upper bound using (O5) at $s_1$ and the top continuation is then
$$
 P^\star_{\rm sum}+B+Q+1-200B'+20B'+B_0 ,
$$
again below (O15). All winners are thus among the candidates in (O11). Each candidate is available with its maximizing input at $s_1$ and optimal continuation, proving (O12).

At the top every left tube site is strictly left of the old winning $j_F$ and every right tube site strictly right of $j_G$, by the one-unit margin. All have finite continuations. By (H10), monotonicity and cancellation of the plane terms, at each such left site $p$ we have
$$
 R_F(p)-R_G(p)
    =\frac{\Delta(p)-(H_F^\circ-H_G^\circ)}{A}> z'+\delta_i ,
$$
and at a right site this difference is less than $z'$. The two maxima for each side use the same candidate paths through the top, differing only in the top reward. Hence
$$
 V_{\mathrm L,F}-V_{\mathrm L,G}> z'+\delta_i,\qquad
 V_{\mathrm R,F}-V_{\mathrm R,G}< z' .
 \tag{O17}
$$
For $m=U^\star-V^\star$ the difference of the two maxima in (O12) is the number $m+V_{\mathrm L,F}-V_{\mathrm R,G}$ clipped between the right and left differences in (O17). Indeed subtract $V^\star$ in both maxima, then compare the two values of $m$ where the active branches change. The $F$ branch switches to the left first since its threshold is lower by (O17). An actual raw difference in the reported bin corresponds to the normalized difference in $[z',z'+\delta_i)$. This interval is strictly between the clipping levels. This proves (O14) and the asserted distinct choices.

## 2. A common distribution for the local threshold

Denote by $\Pi^+$ the unconditioned product law on the fresh suffix, and by $\mathcal S$ the tests used in Lemma 4 there. They are the tests of items 1 and 2 of Proposition 3 of 70, involving no target set. With the visible lists fixed, in each of the two exteriors,
$$
 (q)_*(\mathbf1_{\mathcal S}\,\Pi^+)
           \ \ge\ c\,\mathbf1_{\mathcal I}(q)\,dq,
 \qquad
 \mathcal I=[-2B-2,\,2B+2].
 \tag{O18}
$$
This is an inequality of measures, with $q$ as in (O13). Indeed the reward lists in (O11) for the left calculation to $F$ and the right one to $G$ are within the bound $B'$, and by (O10) the desired difference for $q\in\mathcal I$ lies within $[-4B',4B']$ for large $T$. Now apply item 3 of that proposition to arbitrary translated and reflected Borel sets. The value in (O13) is independent of the choice of old realization and pin. To check this, the old values enter $V_{\mathrm L,F}-V_{\mathrm R,G}$ only through $(-\mathcal Z_F+\mathcal Z_G)/A$, and enter $z'$ with the same dependence, while the pin cancels between sides. This independence is also immediate by substituting (H17). Thus (O18) can be used without a measurable choice of a particular old realization.

We summarize the parameter choices and frequency statements including (O18). For any prescribed small loss fraction we obtain a measurable history condition at each level such that the following hold.

* All conclusions of Proposition 3 of [the prefix](prefix.md) hold on these passing histories. For each visible list from the event $E$, (O18) holds with the same positive constant and same interval of thresholds, even for two different terminal separations using their respective exteriors.
* On either band the probability under $\mu$, or mass under $\nu$, of more than the stated fraction of failures is $O(n^{-D_0})$. This condition does **not** include the additional upper bound (H23), which is used only later, on the principal band under $\mu$.

For clarity, choose the centers and preliminary regularity constants in Proposition 3 of the prefix as there, followed by the old path radius $L_0$. Take box radii sufficiently large for all the confinement requirements, the outgoing tubes and, on the principal band, (H22)–(H23). Fix $B_0,B$ then the length of the last rectangles, as in that proposition. Next choose the numbers of links as in 70, Proposition 3, large enough also for the small total position coefficient. The link exterior errors can be made arbitrarily small in total probability on the deterministic time strips. Now take $\alpha$ sufficiently small for those links, both rectangle tests, the geometry and all the earlier bounds. Choose $F_0$ and finally $M$ sufficiently large for the gain and all duration and exterior probability conditions in 70, with all prefix and suffix pulses using a common duration. These parameters exist because the link constraints and their errors are uniform over every allowed length, including the lengths determined by that final choice. The suffix strips lie at distances between $T/16$ and $3T$ from all possible center times of the cell. Hence the additional tests can use the same count argument of 71. Choose $l_0$ large after the principal constants for the hidden boxes and (H23). For the smaller band one may repeat the construction with its own fixed constants, needing neither (H22) nor (H23) there. This leaves all principal choices independent of $\zeta$.


## 3. The overlap inequality

Recall the two fresh densities $a(h),b(h)$ in (H6). They use the same bin and fixed history. In formulas involving a history we now use $h$ for it instead of the time fraction. We give a lower bound for the first, even on a history for which only the second experiment supplied the old realization. Then we give a paired comparison, using the full untruncated ratio of these two cell densities, with an arbitrary upper clip.

**Theorem 5.** With the preceding history conditions, at every passing history up to the stated null sets in either experiment on either band,
$$
 a(h)\ge c\,\delta_i .
 \tag{O19}
$$
At two passing principal histories $h_1,h_2$ of the same level $i\le J-l_0$, use $M_{h_j}$ from (H8) at $i''=i+l_0$. Suppose
$$
 a(h_j)\le C_a\delta_i\quad(j=1,2)
 \tag{O20}
$$
for a fixed finite $C_a$. For any $L\ge1$ put
$$
 X_j(y)=\min\{L,b(h_j,y)/a(h_j,y)\},
$$
taken zero when the denominator vanishes. For all real $d_1,d_2$ we have
$$
 |d_1-d_2|^2
 \le C\sum_{j=1}^2\int |X_j(y)-d_j|^2
                \frac{a(h_j,y)}{a(h_j)}\,dM_{h_j}(y).
 \tag{O21}
$$
The constant is independent of $L,n,k_1,k_2$ and of the smaller-band parameters, for fixed principal choices and $C_a$. The two $b$'s here include **all** sources in the indicated finer cell.

### Proof

For (O19) use one passing history. Under the unconditioned fresh law use the full prefix event $E_{\rm full}$ including its auxiliary randomness. The ordinary reference pair then has first meeting in the cell, and $m^\circ$ in (O9), with $\circ$ now denoting the ordinary option for this reference pair, satisfies $|m^\circ|\le2B$. For each such prefix, among the suffixes in $\mathcal S$ require $q\in(m^\circ-\delta_i,m^\circ]$. This is a subinterval of $\mathcal I$, and its probability is at least $c\delta_i$ by (O18). Lemma 4 puts the terminal difference in the bin and gives distinct sides. Thus the ordinary reference meeting is the terminal meeting by Section 3 of the prefix. Integrate the lower bound over $E_{\rm full}$ and forget the auxiliary randomness. This proves (O19) independently of which experiment supplied the old data.

For the pair of histories identify their boxes and principal descendants by translation. Fix a descendant $c'$ at level $i+l_0$. Write $\Pi_{c'}$ for the law of the common product prefix outside $\mathcal B_{c'}$ but in the current box, with variable $u$. The summand of $M_{h_j}$ at this descendant is $\Pi_{c'}\otimes\Pi_j^+$, with the cell label attached, since the finer box lies in $H^-$. The event $E$ from the prefix is a function of $u$ alone for these fixed histories. The relative lists are determined on it from the visible restricted last rectangles.

For each $u\in E$ and $q\in\mathcal I$, fill $\mathcal B_{c'}$ with the same fresh product data after translation. Define $\mathfrak a_{c'}(u,q)$ to be the probability under this hidden draw that the common ordinary reference paths in the prefix satisfy
$$
 \{\text{first backward meeting in }c',\quad
                         m^\circ\in[q,q+\delta_i)\}.
 \tag{O22}
$$
For $\mathfrak b_{c'}(u,q)$ use the sum over $O=(x,-s')\in c'$ of the hidden expectation of $K_{\rm wt}$ times the indicator
$$
 \{\text{the two reference paths in option }O
       \text{ select }x,x+1\text{ in that source layer},\quad
                       m^O\in[q,q+\delta_i)\}.
 \tag{O23}
$$
Each option uses the very same weights, with only its allowed predecessor change. If $u\notin E$ take both functions zero. These are common functions of the prefix for the two histories. The first rectangle determines the relative input on $J_0$, followed by the common computation inside the box. Its results are independent of the suffix. One can use only the visible rows, the common interior array and deterministic tie rules for these computations. All sources in the sum are within the shared region, so also the factors $K_{\rm wt}$ agree. Fubini and the uniqueness qualifications of Proposition 3 justify these statements for almost every hidden and visible prefix. In particular no restriction on the hidden array of merely high probability has been used.

For either history, on $E$ and $\mathcal S$ with $q$ given by its actual suffix in (O13) and lying in $\mathcal I$,
$$
 a(h_j,y)=\mathfrak a_{c'}(u,q),\qquad
 b(h_j,y)=\mathfrak b_{c'}(u,q)
 \tag{O24}
$$
for almost every such $y$ in the summand of $M_{h_j}$. Indeed Lemma 4 makes the bin criterion (O14) exactly, separately for each option. On that event distinct sides select the same ancestors as the reference pair up to the source or meeting test in the descendant. Otherwise the bin fails. This applies on the two product laws of the visible and hidden data **before** weighting by any success. Integrating the actual indicators over the hidden box gives (O24). There are finitely many relevant sources and descendants for each $n$.

Put $\mathfrak x=\min(L,\mathfrak b_{c'}/\mathfrak a_{c'})$, zero at a zero denominator. Restricting each integral on the right of (O21) to these events and using (O18), (O20) and (O24) bounds the sum below by
$$
 \frac{c}{C_a\delta_i}
 \sum_{c'}\int\!\!\int_{\mathcal I}
   \mathfrak a_{c'}(u,q)
    \big(|\mathfrak x-d_1|^2+|\mathfrak x-d_2|^2\big)
                      \,dq\,d\Pi_{c'}(u).
 \tag{O25}
$$
This uses only domination of the one-dimensional image measures, for each prefix. It does not require a density for the reference difference conditioned on the visible prefix. The two squares sum to at least $|d_1-d_2|^2/2$.

It remains to bound the summed mass of $\mathfrak a$. For each descendant the law $\Pi_{c'}$ followed by its independent hidden draw gives the same full common prefix law $\Pi$. Thus integrating first over this full law and then summing is justified by Tonelli, with $E$ visible for every descendant. Include the independent auxiliary randomness and restrict to $E_{\rm full}$. Its probability is uniformly positive. There the ordinary reference meeting lies in a unique descendant, since the cells are half-open and tile the cell of the history, and $\mathcal I$ contains $(m^\circ-\delta_i,m^\circ]$. For that descendant (O22) contributes length $\delta_i$ in $q$. Consequently
$$
 \sum_{c'}\int\!\!\int_{\mathcal I}
        \mathfrak a_{c'}(u,q)\,dq\,d\Pi_{c'}(u)
             \ge p_{\rm pre}\delta_i .
 \tag{O26}
$$
This proof never pays a factor for the number of possible descendants or bins. Equations (O25)–(O26) give (O21).

