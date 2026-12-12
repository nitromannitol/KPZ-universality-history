# Assigning the exterior integer

Take [the outgoing geometry and notation](routes.md). The two relative lists $r_l$ are prescribed with the second bound in (CM8), independently of the suffix clocks we now sample. The witness for this fixed exterior is also fixed independently of those clocks. The quantities $a_\iota,b_\iota$ refer to the restricted calculations with those lists, regardless of the hidden clocks. No existence of a compatible realization of the inner meeting is needed in the next assertion.

**Theorem 2.** One can choose the parameters of 57 and (OU1) and add tests on the coarser exterior discarding at most any prescribed small fraction of levels with failure probability $O(n^{-1})$. For almost every passing fixed history the following holds. For every integer $m$ with
$$
 |m-\lambda(j_R-j_L)|\le(2B+1)\sqrt w
 \tag{OU7}
$$
there is a subprobability $\nu_m$ on the suffix clocks in the box after $s_1$, dominated by the product law, with mass between $c/\sqrt w$ and $C/\sqrt w$. It is carried on the requirements of §1 of [the routes](routes.md) and the equation
$$
 z-a_L+b_R=m .
 \tag{OU8}
$$
The constants are uniform in the lists and prescribed levels, $T=t_i$ and $n\le k\le n^2$. For given lists these measures are carried by disjoint events at different integers. The measures can be chosen as measurable functions of the discrete lists for each fixed exterior.

## 1. Separating the price terms

With $t_1$ the original time, define
$$
 \bar A_{\iota,Y}=
   \frac{A_{\iota,Y}-H_Y^{\rm old}+h_{\rm pin}+r t_1-\lambda j_\iota}
        {\sqrt w}.
 \tag{OU9}
$$
These are exactly minima of sums of the following terms along the indicated restricted paths.

* At the input $l$ use $(r_l+\lambda(j(l)-j_\iota))/\sqrt w$.
* On each pulse or link use its path's normalized charge.
* At the top use $R_Y$ of (CX6) for the chosen exit.

Indeed the station terms telescope leaving just $-\lambda j_\iota$, and time terms leave $r t_1$. Thus (OU8) is equivalent to
$$
 \bar A_{L,F}-\bar A_{R,G}=
 d_{\rm req}:=
 \frac{z-m-(H_F^{\rm old}-H_G^{\rm old})-\lambda(j_L-j_R)}{\sqrt w}.
 \tag{OU10}
$$
Since $H_F^{\rm old}-H_G^{\rm old}\in\{z,z+1\}$, $|d_{\rm req}|\le 2B+2$ by (OU7).

Expose the $N+1$ double pulses with the properties in §1 of the routes. Their probability will be accounted for below. Compute $A^0_{\iota,Y}$ by the charged calculation of (OU9) in which all link matrices **in charged units** are replaced by the constant zero, allowing every pair of the respective cut sites across a link. These four real numbers depend just on the pulses and known offsets. The allowed cut sites at a link entrance or exit are exactly the sites of the adjacent pulse tube at that cut. With a zero matrix the cost no longer depends on the pair of such choices. Therefore
$$
 |A^0_{\iota,Y}-\sum_{j=0}^N p_{j,\iota}|\le 2B+B_0.
$$
This follows by the uniform bounds on the two endpoint terms and the independent minimization over all pulse paths. Use the matched prices and put
$$
 d_*=d_{\rm req}-(A^0_{L,F}-A^0_{R,G}).
$$
We have $|d_*|\le 12B$.

## 2. Spreading the adjustment over the links

Set $\xi=N^{-3}$. Apply [54, Lemma 4](../54-routes/tune.md) to the first $N-1$ links and both their tubes with interval prescriptions. The required centers in the units $\sqrt w$ are $d_*/N$ in each left tube and zero in each right tube. These targets lie in the central range in units $\sqrt{W(s)}$ with a fixed constant, say two, since $12 B\sqrt{D_s}/N\to0$ as $N$ increases. Use the tolerance $\xi$ in the units of that lemma, which gives error at most $N^{-3}$ in the macro units since $D_s\ge1$. It is important here that $N$ is fixed before any limit in the experiment size. We pay a fixed positive factor for each link. All entries on the prescribed endpoint windows are finite for the restricted calculation and equal to the full word values on the events of the lemma.

On link $N$ use the right tube with the interval prescription zero. We describe the remaining prescription for the left as a function of that right tube. Given the right tube, $b_R$ is known by the restricted calculation. In the left calculation use the original uncharged integer costs and retain the very last link matrix as variable. All earlier pieces and all later ones give arbitrary integer offsets on its two lists of cut sites, respectively, by minimizing the respective prefix and suffix, omitting sites with infinite costs. These lists are nonempty by attainment of each free price and finiteness on earlier link windows and at the terminal suffix. In the notation of [54, (RT7)](../54-routes/tune.md) we have $a_L=V^{\rm loc}$ on that link. The required **integer** is
$$
 m_{\rm last}=z-m+b_R .
$$
Denote by $m_*$ the centering of (RT7) for these lists. Replacing just this last left link by the constant zero in charged units in the $\bar A_{L,F}$ computation gives the result
$$
 \frac{m_*-H_F^{\rm old}+h_{\rm pin}+r t_1-\lambda j_L}{\sqrt w}.
$$
Indeed an uncharged entry would then be $rs+\lambda(j(l)-j(k))$ across a link from $l$ to $k$, exactly the centering operation of (RT7). This real replacement is only for the calculation of the centering.

Perturbing every entry of a finite link calculation on the allowed windows by at most $\delta$ changes each path sum by at most $\delta$ at that link and changes its minimum by at most $\delta$. Equivalently one may first minimize within each pulse at fixed endpoints, preserving any infinite entries there. Thus on success of all the earlier interval tests and of the right interval test at link $N$,
$$
 \left|\frac{m_{\rm last}-m_*}{\sqrt w}-\frac{d_*}{N}\right|
 \le 2 N^{-2}.
 \tag{OU11}
$$
In detail, with the last left link still zero the left minus right normalized difference is $A^0_{L,F}-A^0_{R,G}+(N-1)d_*/N$ up to $(2N-1)N^{-3}$. The amount needed to reach $d_{\rm req}$ is $(m_{\rm last}-m_*)/\sqrt w$ by the centering equality and (OU10). This proves (OU11), regardless of any changes of the minimizing sites.

Consequently $|m_{\rm last}-m_*|\le 2\sqrt{W(s)}$ for $N$ sufficiently large. Use the exact prescription of 54, Lemma 4 with (RT8) at tolerance $\xi$. The needed dependence on the right tube is permitted by the sequential conditioning there. The actual normalized charge on every tested last left pair has absolute value bounded by
$$
 12B/N+2N^{-2}+N^{-3}<20B/N .
$$
All other prescribed link costs obey the same required bound. We have (OU8) with the other assertions, including (RT9) for each whole actual link. All the decisions used just the known data and the independent suffix words.


## 3. Measures and quantifiers

Here is the full order of choices and probability estimates. We first fix through $B,\theta$ of 57, including its requested exterior failure tolerances. None of those constants depends on $N,a,F,M$ used below. We can use a common gain for all pulses and the respective smaller loss and bin tolerances where required.

* Take $N$ large enough for (OU1), the deterministic bounds of the routes, all the central level bounds just proved and the thresholds of 54, Lemma 4. In that lemma the interval constants can be $b_0=1,B_0=2$ for duration, the given fixed $g$ for the tubes, and fixed bounds on the centers and their within-link displacement in units $W(s)$, by $L D_s/N\to0$. Use central range constant two. The union of the exterior exceptions on $N$ deterministic links has probability at most $C N^{-9}$ for a fixed cell, independently of the tolerance $\xi$ and final small windows. These tests involve only the times (CX5) with $b_1=\epsilon_t$, $B_1=2$. Thus $N$ can also be taken large enough for the assigned fraction of losses by [55](../55-center/uniform.md).
* Fix $\xi=N^{-3}$. Choose $a$ sufficiently small for 57, for the deterministic bounds of the routes, and for the endpoint windows in 54, Lemma 4. In the last choice $2aD_s$ can be made smaller than the fixed threshold uniformly by $D_s\le C N^{1-\zeta}$. Now take the gain $F$ larger than the bounds in 57 and (OU3), and $M$ sufficiently large for all the pulses and (OU1). Since their number is fixed, we may require the union of exterior losses on the suffix pulses to have sufficiently small product probability for (CX5), by [54, Lemma 2](../54-routes/pulse.md). The time distances in (CX5) are the same as for the links. Their specific positions and those of the links are determined by the parameters, $T$ and the cell before clocks are exposed. The estimates were uniform over the allowed durations. There is no need to union over choices of parameters.
* All passing exterior requirements are measurable in the coarse history. By the arguments in 55 and 57, union bounds allocating the losses among these tests give the asserted fraction bound. This is in addition to any uses of (HP3), which are separate.

At passing histories restrict the ordinary suffix law to the pulse events. Their product costs at most a fixed factor in the sense that the retained mass has a uniform positive lower bound. Given these data, use the dominated subprobabilities of Lemma 4 of 54 for the successive independent link words. They each have a fixed positive lower bound on mass, except the last with lower and upper bounds of order $1/\sqrt{W(s)}$. Such bounds at every allowed preceding choice give integrated bounds between $c/\sqrt w$ and $C/\sqrt w$ since $W(s)\asymp w$ with constants allowed to depend on $N$. Successive domination implies domination by the fresh product law also in the original chronological coordinates. The clocks used for independent reference words, if retained in the construction, can be integrated out. This gives $\nu_m$. The measures in 54 are defined by conditioning on scalar levels with positive mass, testing measurable clock inequalities, and multiplying by fixed positive normalization factors. All selections here are measurable at fixed histories, with the relative lists on finite windows taking countably many values. For such fixed lists, (OU8) determines a single $m$ from the actual suffix clocks. The carrying events are therefore disjoint for distinct $m$. This proves the theorem. $\square$

In particular the conclusion needs neither a uniform ratio of neighboring integer probabilities nor any density regularity in the other offsets. It uses one independent full reference word at an exact integer, with the remaining error guaranteed central by (OU11).

