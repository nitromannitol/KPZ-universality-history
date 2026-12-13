# Visibility and frequency of large gaps on the shorter band

Assume **(UM1)** and **(ST4)** and use the progression of [249](../249-rounded-start/proof.md) with exact shear. Use its parameters $M,N,g,b,\eta,\sigma,a$, scales, reports, slacks and cap, and a flag with full data on omitted ordinary outcomes. Put $a(h;I)=\mathcal L_h(Z\in I)$ and $a(h)=a(h;\mathbb R)$. This density includes the ordinary meeting in the reported cell.

**Theorem.** Fix the outer exponent $g$, any allowed $a>0$ and desired loss $\lambda_1 N$ with $\lambda_1>0$. Take $b>0$ sufficiently small and the other parameters as in 249. There are joint passing requirements including those of [247](../247-inclusive-entrance/proof.md) and 249 such that the following hold for large $k$.

1. In either experiment except on probability and mass $C M^{-c}$, at most $\lambda_1 N$ indices fail and every passing index has $y_i<aN$, hence $g_i>A_i e^{-aN}$.
2. In the ordinary experiment except on probability $C M^{-c}$, at all but $\lambda_1 N$ indices the requirements hold with $g_i\ge A_i e^{-Y}$ for some fixed $Y<\infty$.

The constants are uniform on the compact. The raw gap for a center depends on the time cuts alone once the paths and environment are fixed. Thus the conclusions on the gaps transfer to grids with these time cuts.

## 1. An ordinary event visible at a refinement

We verify the hypotheses in the proof of [200](../200-positive-gap/proof.md) with the new powers. At any passing index below the cap,
$$
 a(h_i;[Z-A_i e^{-y_i},Z+A_i e^{-y_i}])
                       \ge c_\epsilon e^{-(1+\epsilon)y_i} .         \tag{SG1}
$$
Indeed $e^{-y_i}=\min(1,g_i/A_i)$ there, above the required threshold of (IE1). This also holds for displaced witnesses. Use $0<\epsilon<1$.

Use the intervals $I_i$ of (RC4) with depth label $b_i\ge1$. There is a fixed lag $l\ge2$ and an ordinary requirement $\mathcal U_i$ visible at $h_{i+l}$ containing ordinary passage of the tests at $i$ almost surely, such that at almost every $h_{i+1}$, **for every fixed label**,
$$
       \mathcal L_{h_{i+1}}(Z\in4 I_i,\ \mathcal U_i)
                            \le C_\epsilon e^{-(1-\epsilon)b_i}.     \tag{SG2}
$$
Requirements use no $\epsilon$ and allow any fixed positive loss in units of $N$ with a power error in $M$. Charge indices near the ends missing required observations to the loss.

To prove this take $r=i+1$, $T=T_r$, $W=W_r$, $A=A_r$ and $D'_r=W_{r-j_0}/W_r$ for a large fixed $j_0$ with $r>j_0$. Thus $8^{j_0}\le D'_r\le C(j_0)$. Use (NP6) of [246](../246-new-prices/proof.md) at $r-j_0$ in a fixed window of radius four. On converting to units $A$ and keeping that earlier reference height, the actual ordinary continuation prices satisfy
$$
            |R_Y(p)|\le C_*\sqrt{D'_r}
                \qquad (|s|\le2T,\ |X|\le D'_r)
$$
in the current coordinates, since these sites are covered by the earlier time and width ranges. The constant precedes $j_0,D$. This uses the bound on continuation at **every** station, including those with a large negative arrival weight.

In the old ordinary weights use (RS1) of [245](../245-report-slabs/proof.md) over $[-2T,2T]$ and the exit links in 247 §2 from $H^+$ to $h=T/8$, avoiding $H^-$. Use a lower link from near zero there to $q_+$ nearest zero at $2T$. The same actual tests (RS2) with fixed arrivals at $15h/16,h,2T$ suffice. These constants precede $j_0,D$. Use part 2 of [242](../242-global-locality/proof.md). Choose $D>\sup D'_r+3$ also meeting the earlier requirements of 247–248 after choosing $j_0$, then $l$ large so the entire descendant box at $i+l$ lies strictly inside $H^-$.

Change ordinary weights inside this descendant arbitrarily, retaining a meeting in the descendant cell. On either new selected path let $p'$ be the last contact at or after the meeting with $H^+$, and $p''$ the last contact with $|s|\le2T,|X|\le D'_r$. For $j_0$ large the latter is at or after $p'$. From $p'$ the actual continuation is unchanged in its charged weights and the avoiding links to $q_+$ are available. Both omit $p'$. The old unrestricted continuation from $p''$ gives an upper bound for the actual remaining suffix, and that from $q_+$ is available. Hence
$$
           e(\pi|_{[p',p'']})+R_Y(p'')\ge -C'+R_Y(q_+).
$$
The portion lies in $|y|\le6R_*$ by 242 since both contacts are inner sites and all changes are in $|y|\le R_*$. By (RS1) and the fixed starting window its diameter is at most $C''\sqrt{D'_r}$. Taking $j_0$ sufficiently large thus keeps it in $|X|\le D'_r-3$ and forces $p''$ to be at $2T$, since a step cannot leave this margin. In particular the two paths are confined on $[T,3T/2]$.

Require the pair selection of [170 §4](../170-intervals/proof.md) there with window $\sup D'_r-2$, using part 3 of 246 for the frequency. The paths on the strip are disjoint ordinary geodesics, and all weights there are unchanged, so a pair with its own acceptance events works in every such new realization. Call the combined witness tests at $r$ just described $\mathcal T_r$. Take
$$
              \mathcal U_i=\{\mathbb P(\mathcal T_{i+1}
                                           \mid h_{i+l})>0\}
$$
off flags, requiring $\mathcal T_{i+1}$ for ordinary passage. Every other ordinary realization at such a descendant report has the same exterior and earlier pinned data as some witness, so the pair conclusion holds. All these extra old tests have the required frequency since each coarser price test is used at most once.

At fixed $h_{i+1}$ consider the full ordinary integral on the left of (SG2). A specified occupied pair implies equality of both terminal values with their constrained maxima using the two tubes. Condition on all but the counted left tube. Then the other maximum and the left offsets are fixed, and the fixed-label interval is also known. Apply (IB9) with radius $4(A_i/A_{i+1})e^{-b_i}$ and the left tube's acceptance event. This radius is above the threshold since $T_{i+1}\ge k^{1/2}$, with radii above one covered by a constant. Both tubes lie in the fresh region. Dropping all other tests and summing the bounded list proves (SG2). Null sets disintegrate and the list is finite at each size.

## 2. Depth count in the two measures

Take $0<\beta<a/4$ and a small $\delta_1>0$, working with at most $\delta_1 N$ failures and (RC3) for the passing subsequence $i_1<\cdots<i_J$. This costs a power of $M$. Write $d_h=i_{h+1}-i_h$ so $\sum(d_h-1)\le\delta_1 N$. For $i\le1+\delta_1 N$ the possible cells at $i+1$ number at most
$$
                        C\exp(C_1(b+\delta_1)N) .
$$
In fact $T_1\asymp t_* M^{-b}$ and $W_1\ge c k M^{-b}$ and both enlargement exponents in (RC2) are below $b$. Use the refinement count of 249, with $C_1$ independent of $b$ and the test constants. If $y_{i_1}\ge\beta N$, summing (RC4) over depth labels and the bounded interval list costs $C e^{-\beta N}$ per cell. Integrate the exterior law and sum over possible first indices and cells. Thus with $C_1(b+\delta_1)<\beta/4$ we can take $y_{i_1}<\beta N$ except at power cost.

For $i<j$ passing with $y_i<aN$ and prescribed integer parts $b_1,b_2$ with $b_2\ge1$, the cost in either measure is at most
$$
          C_\epsilon e^{(1+\epsilon)b_1-b_2+C_{\rm grid}(j-i)} .     \tag{SG3}
$$
Indeed (SG1) implies $a(h_i)\ge c_\epsilon e^{-(1+\epsilon)(b_1+1)}$. Use the refinement to $j+1$ and (RC4) at $j$, summing its interval list. Pay for the necessary earlier event by its density bound times $a(h_i)$, whose integral is at most one. The extra single refinement step costs a constant.

At a first hit of the cap, start with the last previous depth below $aN/2$. Until the hit the positive jumps have sum at least $aN/2$, all are changes by (RC1) and have final depth at least $aN/2$. By (RC3) there are at most $R=1+\lceil2 C_*/a\rceil$ with $C_*$ now from (RC3), and their total length is at most $R+\delta_1 N$. For $C_{\rm grid}\delta_1<a/16$ and then $\epsilon C_*<a/16$ the sum of
$$
             \lfloor y_{i_{h+1}}\rfloor-(1+\epsilon)\lfloor y_{i_h}\rfloor
                                      -C_{\rm grid}d_h
$$
over them is at least $aN/4$ at large $k$. One pair has at least this divided by $R$. Sum (SG3) over the polynomial number in $N$ of possible pairs and integer parts. This costs a power of $M$ and excludes the cap.

## 3. Large jumps in the ordinary law

With no passing depth at the cap call a positive jump large if it exceeds $K\ge3$. Take an ordered list of such transitions $(u_s,v_s)$, $1\le s\le q$, with $u_{s+1}\ge v_s+l$. Prescribe their depth labels $b_s,b'_s$ and interval labels with validity at $v_s$, denoting these intervals by $I_s$. As in 200 §3 the probability is at most
$$
        \prod_s C_\epsilon
           \exp((1+\epsilon)b_s-(1-\epsilon)b'_s+
                                     C_{\rm grid}(v_s-u_s)).          \tag{SG4}
$$
Here are the disintegration details. Take $4I_0=\mathbb R$. Necessarily
$$
    B_s=\{a(h_{u_s};4I_{s-1})\ge c_\epsilon e^{-(1+\epsilon)(b_s+1)}\}
$$
holds by (SG1). For $s>1$ the previous interval contains $Z$, and the radius in (SG1) is at most $A_{v_{s-1}}e^{-b'_{s-1}}$ by gap monotonicity and absence of the cap. This event is visible at $u_s$. Let $P_s$ be the probability off the flag of all $B_j,\mathcal U_{v_j}$ through $s$ and the single additional condition $Z\in4I_s$. Start with $P_0$ the probability off the flag. The earlier report conditions are visible at $u_s$ by the lag. Refine to $v_s+1$, apply (SG2) at $v_s$, and bound the indicator of $B_s$ by
$$
           c_\epsilon^{-1}e^{(1+\epsilon)(b_s+1)}
                                      a(h_{u_s};4I_{s-1}).
$$
After this bound the earlier conditions integrated with that density recover $P_{s-1}$. The prescription implies the event of $P_q$, giving (SG4). In particular no restriction on the remaining hidden data in (SG2) beyond its visible condition is needed.

Split the large jumps by their order among large jumps modulo $l+1$. Within each class the separation above holds. For any fixed $\tau>0$, at sufficiently large $K$, in each class
$$
       \sum_s(y_{v_s}-y_{u_s}-C_{\rm grid}(v_s-u_s))\le\tau N
$$
except at power cost. Indeed (RC3) gives $q\le C_*N/K$ and $\sum_s(b_s+b'_s)\le C_* N$. For a violating prescription (SG4) is at most $\exp(-\tau N+\epsilon C_*N+(1+\log C_\epsilon)q)$. Take $\epsilon C_*<\tau/4$. The number of ordered endpoint lists is at most $\binom m{2q}$, the number of depth lists at most $\binom{\lfloor C_*N\rfloor+2q}{2q}$ and the labels cost a fixed factor to power $q$. The combined logarithm is $o_K(1)N$ by the binomial bound. Take $K$ large, then sum over $q$ and the finitely many classes. Since skipped indices are used only once in total, the sum of all large jumps is at most
$$
                 ((l+1)\tau+C_{\rm grid}(\delta_1+C_*/K))N .        \tag{SG5}
$$

Telescope $(y_{i_h}-Y_0)^+$ for $Y_0$ large. At an unchanged raw gap with starting depth at least $Y_0+c_0$ this decreases by at least $c_0$ by (RC1). Positive contributions from jumps of size at most $K$ are at most $K C_*N/Y_0$ by (RC3) since the final depth exceeds $Y_0$. By (SG5) the number of these high unchanged transitions is therefore at most
$$
 c_0^{-1}\big(\beta+(l+1)\tau+
                C_{\rm grid}(\delta_1+C_*/K)+K C_*/Y_0\big)N .
$$
High starting depths at changes cost another $C_* N/Y_0$ indices. Include the last passing index and $\delta_1 N$ failed indices. Choose $\beta$ first small for $a$ and $c_0\lambda_1$, then $b,\delta_1$ small for §2 and for all terms involving just $\beta,\delta_1$. Fix the tests, $l,C_*$ for this loss, then take $\tau$ small, the two $\epsilon$ choices as specified, $K$ large and finally $Y_0$ large. This makes the total at most $\lambda_1 N$ at large sizes and proves the theorem with $Y=Y_0+c_0$. $\square$
