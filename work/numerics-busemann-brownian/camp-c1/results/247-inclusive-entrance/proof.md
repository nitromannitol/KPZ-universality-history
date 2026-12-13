# A common prefix with the entering weight included

Assume **(UM1)** and **(ST4)** and use the levels and fresh boxes of [246](../246-new-prices/proof.md). Use the notation and alignment of [199](../199-fresh-bracket/proof.md), with common label $d$, $T$, local $X$, intervals, cells and fresh regions matched by integer translation. In a comparison of two histories of comparable lengths use the same fixed constants for both. In particular, the old raw difference $Z$ is for terminal $F$ minus terminal $G$. At $s=2T$ the old selected stations $l_F<l_G$ give the bracket
$$
   D_-=\Delta(l_G)\le Z\le\Delta(l_F)=D_+,\qquad g=D_+-D_- ,
$$
where $\Delta$ is the difference of continuations. Use a positive-density witness at a given exterior in the sense of 199.

**Theorem.** The conclusions (FB1), (FB4)–(FB8) and the shared ordinary and displaced reference assertions of 199 hold with the following changes.

* Frequencies allow any positive loss $\lambda' N$ and exceptions of probability and mass $C M^{-c}$ as in 246. Qualification for (FB1) uses an old witness in either experiment. For the two-history assertion use ordinary witnesses. The box radius $D$ can accommodate any fixed earlier lower bound.
* The middle maximum $\beta^\star$ is as in §2 here. Scores throughout are in units $A$ after plane subtraction.

In particular, for $r=\min(1,g/A)\ge T^{-\lambda_0}$ and $0<\epsilon<1$ we have
$$
 \mathcal L_{\mathfrak h}\{|Z_{\rm new}-Z|\le r A\}
                                \ge c_\epsilon r^{1+\epsilon}.       \tag{IE1}
$$
This includes the ordinary meeting condition in the cell. The exponent $\lambda_0>0$ is independent of the fixed tests, geometry and $\epsilon$.

## 1. Tests

Take $h=T/8$, $I=[-h,h]$. Take $z_0,\sigma_{\rm m},C_{\rm m},p_{\rm meet}$ from (PM3) of [198 §2](../198-price-meeting/proof.md), writing $\sigma_{\rm m}$ for its endpoint radius. Its product-array proof uses (UM1) alone. Take $b_0\le1$ common to (PM5) and (RS1), $\gamma_0<b_0/100$ positive and $\delta_0<\min(p_{\rm meet}/100,1/300)$ positive. We need
$$
       e(\pi)\le C+\gamma_0 |X_{\rm start}-x_0|-b_0 d_X(\pi)    \tag{IE2}
$$
on subpieces of certain intervals with $|y|\le 7R_*$ and connections of bounded cost there, where $d_X$ denotes diameter. Use [245](../245-report-slabs/proof.md) for this on $I$ after a fresh draw with conditional probability at least $1-\delta_0$. Include the ordinary graph and every changed option in the cell with zero weights at the two marks. Use only the layers charged on $I$ in formulating these tests. Indeed (RS1) and (RS2) restrict to pieces with both time endpoints there, each tested lower bound asking for a path inside a fixed enlargement. Include actual arrival lower bounds $-U$ on the ordinary background at $-15h/16,0,15h/16,h$, also sufficient on the zero options, with $U=o(A)$. A joint draw of the whole box gives the required marginal lower probability for these tests, by restriction. The extension intervals in the proof of 245 are unnecessary in defining the tests.

As in 199 first use translations $\pm R_0,\pm2R_0$, lower window radii three and duration at least $T/256$. Fix $C_0\ge2$ for the upper constants, lower costs and confinement radii at these lines, allowing two extra units for joins at fixed cuts. This constant can be chosen before $R_0$ by 245. Take $R_0>10+4(2C_0+4)/b_0$, and next use center zero and radius $R_0+3$ with the same minimum duration, increasing $C_1\ge C_0$ to cover all these tests including two extra units. All conditional failures on $I$ fit the indicated tolerance by subdivision. Use (NP6)–(NP7) of 246 for old arms, prices, contacts and confinement, in particular $L_0$ for old sites. Choose $D$ after the preceding constants and any required lower bounds, as detailed below, and $B_0$ after $D$ for the prices.

For the other intervals in 199 use part 3 of 246. They are at distances at least $T/32$ and at most $4T$ from any possible center in the cell, for all large $T$. The upper and lower ordinary tests and additivity there are product tests. Small product error gives arbitrarily small exterior error at conditional error $\delta_0$ by Markov. Use [171](../171-rewards/proof.md) and [172](../172-routes/proof.md) directly for the reward and route exterior tests, one joint test per family, independent of any target and including the two-history requirement for prefix rewards. These choices are allowed with the required frequencies since the number of families and time margins are fixed. None of these tests use the weights charged on $I$.

## 2. Middle interval

Use $H^-=\{|s|\le3h/4,\ |X|\le1\}$ and $H^+=\{|s|\le7h/8,\ |X|\le R_0\}$. The marks of any option in the cell are in $H^-$. On the visible draw in $I$ outside $H^-$ require positive probability of a common completion passing §1 on $I$. Fix one such completion to make comparisons. In any new filling of $H^-$ with the ordinary graph or a specified option, even with arbitrary real marks, the scores of avoiding paths agree with those for the same graph in the completion with the corresponding placeholder convention. In particular the exterior part of the changed transition uses its own graph.

Use the entries of 199 on the lower face with $|X|\le R_0+1$ or within one of either lateral face over the times of $H^+$. Exits use the upper face and the same lateral ranges. For any $|X|\le2$ at $-h$ one can connect to each entry with both endpoints omitted and full plane charged at cost at most $C_1+C_0$, avoiding $H^-$. On the lower face use the direct link. For a lateral face use a link to the nearest station on that lateral line at $-15h/16$, then the translated link to the entry, including the joining weight from the fixed cut. Its confinement keeps the second link outside $H^-$. Each time span is at least $h/16>T/256$. In the other direction one can connect from every exit to every site within two at $h$ at the same cost, omitting the exit and **including** the last arrival, by reversing the arrangement via $15h/16$. The fixed cut bounds suffice at both joins and $h$. All links fit inside $D$ chosen large.

For every filling all maximizers between sites of $I$ in $|X|\le R_0+1$ stay in $|X|\le D$. Indeed (NP7) gives first the large strip. In the completion take full links across $I$ near $\pm2R_0$ by the translated tests, restoring the last weights. On the indicated sides they stay at $3R_0/2\le\pm X\le5R_0/2$. All their subpieces have a common lower bound by (IE2) on the two complements. All are unchanged on the new filling. An excursion past $D$ crosses the trial twice on its side. At crossings the marks are remote, so the changed graph also forces meetings by order. The intervening portion on the far side avoids $H^-$ and has score at most
$$
              C_1+3\gamma_0 R_0-b_0(D-3R_0).
$$
Taking $D$ sufficiently large excludes it by replacement.

For the new graph and filling set
$$
   \beta^\star=\max\left(0,\ 
       \max_{\pi:p\ {\rm entry}\ \to\ q\ {\rm exit}}
                           \{\omega^\star_p/A+e(\pi)\}\right) ,      \tag{IE3}
$$
restricting to paths in $I$, $|X|\le D$, including zero-step paths. This is finite and common for aligned histories. The full connection between any two sites within two of zero at the two ends of $I$ has a candidate of value at least
$$
                           \beta^\star-2(C_1+C_0)-1 .
$$
For a maximizing path in (IE3) attach the avoiding links. The entry weight is included exactly once, even when entry equals exit. If only the floor is attained use instead a zero-step path at time zero nearest the right lateral line, with cost at most $U/A<1$ including its weight.

On every portion in the large strip in $I$ with both endpoints outside $H^+$ we have
$$
        e\le\beta^\star+C_2-b_0|X_1-X_0|+\gamma_0|X_0|,\qquad
             C_2=2C_1+(2b_0+\gamma_0)(R_0+1)+2 .               \tag{IE4}
$$
If it visits $H^+$ take the first and last inside stations as entry and exit. Between them use (IE3) by confinement of an optimizer, counting the entering weight. The avoiding prefix **ends at the predecessor** of the entry. The step to the entry still incurs a plane correction bounded in units $A$ by $(2|d|+|b(d)|)/A$. Use (IE2) on this prefix and on the suffix from the exit. Their total diameter is at least $|X_1-X_0|-2(R_0+1)-2/W$, since a step moves at most $2/W$. The two small corrections fit the extra constant. For a piece missing $H^+$ use (IE2) alone. This establishes both middle bounds without a lower weight test at any arbitrary entry time.

## 3. Prefix comparisons

Use the seven intervals of [199 §3](../199-fresh-bracket/proof.md). Write $\tau'<h/32$ for a reward duration, $s_r<T/16$ for a short rectangle duration, $s_0=-h-\tau'$ and $s_1=h+\tau'+s_r$. Before $I$ use an initial link from $-2T$, a reward at zero, a rectangle of length $T/4$ ending at $s_0$ and another reward at zero ending at $-h$. After $I$ use paired rewards about $\pm z_0$ and the last rectangles through $s_1$. The windows have radius $2\alpha<\min(\sigma_{\rm m},z_0/4,1/4)$, including $J_0$ at $s_0$ and $J_{\rm L},J_{\rm R}$ at $s_1$.

* On the initial link and first rectangle use (IE2) at zero and lower connections between all stations within two at their two cuts, with arrival included. Use 245 restricted to these charged intervals with the final cuts included on its list, with uniform constants over the allowed durations. One may instead use the ordinary product tests (PM4) and (CL8) at comparable scales. Take $C\ge 3+2(C_1+C_0)+C_2$ large for the upper and lower costs. Fix $D$ large for these connections, the confinement following from the same lower bound and (IE2) with (NP7), the constraints of §§1–2, the later routes out to $L_0+1$ plus margin and the confinement from (IE2) with unit upper and lower constants at the last rectangles. Set $B=100(1+C+B_0+D)$.
* On the last rectangles require (IE2) with constant one, same-side lower costs at most one, and opposite-window scores below $-200B$. For $s_r=\lfloor T/L_r\rfloor$, (PM4) with (G2) gives the two upper tests with arbitrarily small product error for $L_r$ sufficiently large, by separation at least $z_0$. Use (CL8) of [146](../146-confined-lower/proof.md) at its own scale with small fixed error, taking $L_r$ large and $2\alpha W\le W_{s_r}/4$. Require additivity on each rectangle (including the first) by (CM4) of [161](../161-conditional-motion/proof.md), decreasing $\alpha$ for small error. The full kernels on the corresponding window pairs are realized inside the fresh box by (NP7) and (IE2) with the stated lower bounds, even when the other intervals are filled arbitrarily. The lower bound for a full kernel here need not presuppose confinement of its trial.
* Use 171 for the rewards, with penalty two, coefficient $\gamma_0$, mismatch at most one, $F_0>100B$ and sufficiently large subdivision parameter for the given duration bound. All tubes fit. For one or two passing histories use a common draw of all these prefix weights. Outside $I$ use conditional errors below $\delta_0$ on each ordinary link or rectangle, and the uniform positive lower bounds for the rewards.

Define $E$ by these outside requirements and the positive completion test on $I$ in §2. Define $E_{\rm full}$ by the same outside requirements, actual fresh tests on $I$ in both histories (or one history) and (PM3) on an auxiliary ordinary array agreeing in the box on $I$ with independent product completion elsewhere. It implies $E$ almost surely by disintegration. By independence across the disjoint charged layers it has probability bounded below by a positive constant, since on $I$ the probability is at least $p_{\rm meet}-2\delta_0$. This still holds on adding auxiliary tests of total failure at most $p_{\rm meet}/4$. The visible test $E$ excludes the weights of $H^-$.

Here are the deterministic comparisons on $E$. Write $f_0,f_1,f_{2,\iota}$ for the reward maxima and $P_{\rm sum}^\star=f_0+f_1+f_{2,{\rm L}}+\beta^\star$. For the prefix part of a maximizing contact portion in (NP7) through $s_1$ or ending earlier, cut at the interval endpoints. A reward is used when the portion covers it in full, hits the core and stays in the tube. A used score is at most $f+2b_0\alpha-b_0|\Delta X|$. An unused or partial reward has (IE2) with constant one by (HR1), since a partial end at a lateral contact or the preceding step is far outside the tubes. Likewise any end internal to $I$ is outside $H^+$ and (IE4) applies. The other intervals use (IE2). Thus
$$
 e_{\rm pre}\le \sum_{\rm used} f+\beta^\star{\bf1}_{I\ {\rm present}}
   + C_4-(b_0/2)|X_b-X_a|,\qquad C_4=4C+10+7\gamma_0(D+1).
$$
Indeed the seven initial magnitudes are bounded by $D+1$ plus the sum of absolute link displacements, and $7\gamma_0<b_0/2$. This proves (FB4), with the empty portion bounded using $\beta^\star\ge0$.

In normalized heights relative to $p_*$ the lower candidate at $J_0$ has value at least $f_0-2C-B_0$, whereas omission of the first reward gives at most $C_4+B_0$. Here and at the last windows only the bottom price needs its lower bound at $-2T$ from (NP6). Thus additivity gives the common relative list on $J_0$. At the last windows the full candidate has at least $P_{\rm sum}^\star-3C-B_0-2$ by §2, all three rewards and the corresponding connections. Omitting any reward gives at most $P_{\rm sum}^\star+1-F_0+C_4+B_0$. Ending with the wrong-side connection costs more than $200B$ after at most $P_{\rm sum}^\star+1+C_4+B_0$ through the paired reward. These strict losses force all winners through $J_0$, the specified rewards and final side. The middle and last links are confined by §2 and the unit comparisons. Heights on the two last windows differ from $P_{\rm sum}^\star$ by at most $B$, proving (FB5).

Use reference heights $U^\star,V^\star$ nearest the nominal last centers. The two relative lists with respect to the references are bounded by $2B$ and fixed by the additive final rectangles alone. For each filling and graph $m^\star=U^\star-V^\star$ is common between aligned histories and has magnitude at most $2B$, by optimization from the common relative list on $J_0$ in the shared box. Every maximizing input in the appropriate last rectangle window works for its whole output window by additivity, and there are no others. In the ordinary graph the lower-index selections on each side therefore use the same smallest input by exchange, distinct from the other side's input. Their backwards choices through $s_0$ are common between histories. On $E_{\rm full}$ (PM3) applies to the ordinary references by the two reward windows bordering $I$ and the confinement there. For a displaced graph the attainable maximizing ancestries at the marked time on each side agree with those of its reference and between histories. This assertion includes the possibility of nonmarked ancestors. It uses that the changed layer is strictly between $s_0,s_1$. Hence two terminals sharing an optimal side cannot require different marks for every optimizer.

## 4. Suffix and integration

Use [172, Theorem 2](../172-routes/proof.md) on $[s_1,2T]$ with $B'=4B$, penalty two and $N_1$ large with $(2N_1+1)N_1^{-3}<\min(b_0/4,1/(D+1))$. The two routes go from $\pm z_0$ inside the last windows to $\pm(L_0+1)$ strictly outside the old station range on the respective sides. Take small enough radii, (CR7) and the large subdivision there. Let $\mathcal S$ be the reward and connection requirements. For side $\iota$ and terminal $Y$ let $V_{\iota,Y}$ be its restricted route value with the relative list as input and the price $R_Y$ as output. By (NP6) these are allowed endpoint rewards and the output is fixed for all options since it omits the top weight.

A candidate on one full route scores at least $P_{\rm sum}^\star+Q_0-25B'$ relative to $\mathcal Z_Y$ in units $A$, with $Q_0$ the sum of left free suffix scores. This uses (FB5), mismatch one, $20B'$ total connection cost and price bound $B_0$. It exceeds one. For any maximizer (NP7) therefore applies with contacts. Use (FB4), (HR1) and (CR1) on the contact portion. The same argument for partial rewards applies here, and $(2N_1+1)N_1^{-3}$ fits the displacement penalties, costing at most two more units including the initial position. We get at most
$$
 P_{\rm sum}^\star+\sum_{\rm used\ suffix} f+B+2B_0
                                     +4(N_1+1)+N_1 K_{N_1}+2 .
$$
By (CR7) no suffix reward is omitted. Thus $[s_1,2T]$ is covered and (FB5) holds at its input. Any switch or forbidden excursion gives at most $P_{\rm sum}^\star+B+Q_0+1-200B'+20B'+B_0$, another strict loss. Consequently the exact terminal value in these units is
$$
          \max(U^\star+V_{{\rm L},Y},V^\star+V_{{\rm R},Y}) .   \tag{IE5}
$$
The restricted alternatives are attainable since the terminal continuation is free and the input values are actual heights.

Monotonicity of $\Delta$ bounds $V_{{\rm L},F}-V_{{\rm L},G}$ below by $(D_+-Z)/A$ and $V_{{\rm R},F}-V_{{\rm R},G}$ above by $(D_--Z)/A$. Thus the strict bracket
$$
    (D_--Z)/A<m^\star+H'<(D_+-Z)/A,\qquad
                   H'=V_{{\rm L},F}-V_{{\rm R},G}              \tag{IE6}
$$
forces the indicated distinct sides. The new difference is $Z+A(m^\star+H')$. The suffix test $\mathcal S$ with $H'$ strictly in any interval of length $r'\in[T^{-\lambda},1]$ inside $[-4B',4B']$ costs at least $c_\epsilon(r')^{1+\epsilon}$ in conditional probability by 172. This proves (FB6)–(FB8) with $H'$ denoting the route difference. All data used by $H'$ are visible outside $H^-$.

For (IE1) take $E_{\rm full}$ in a single history, then on the longer side of the bracket about zero prescribe $m^{\rm ord}+H'$ with absolute value strictly between $r/8$ and $3r/8$. Subtracting $m^{\rm ord}$ leaves an allowed interval since $|m^{\rm ord}|\le2B$ and $r/4\ge T^{-\lambda}$ for large $T$ with $\lambda_0=\lambda/2$. The selected ordinary paths have their reference meeting. This yields (IE1) after integration. As in 199 the passing old choices can be expressed by positive conditional integrals at a fixed exterior with any required bracket threshold, using the displaced density when appropriate. The comparisons use any one such witness at each fixed report. No selection of witnesses over the report space is needed. $\square$
