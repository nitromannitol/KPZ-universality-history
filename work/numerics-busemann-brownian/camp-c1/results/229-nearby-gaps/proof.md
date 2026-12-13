# Most near-age scales have a nearby ordinary level with a positive gap

Assume **(UM1)** and the weight hypotheses and compact uniformity of [228](../228-ordinary-reports/proof.md). Use the stationary ordinary meeting, $N=\log_2 k$, $W_{t_*}=k$, $Q=\log_2 t_*$ as in [218](../218-positive-frequency/proof.md). Fix $0<g<1/4$. In this proof larger indices are coarser, and we traverse the dyadic levels in **decreasing** order.

**Theorem.** For every $\eta>0$ we can choose $b>0$ as small as necessary, parameters of 224–228, $Y,R<\infty$ and $c>0$, so the following holds for large $k$ except on probability $O(k^{-c})$. For all but $\eta N$ integer indices $i$ of
$$
                          Q-gN\le i<Q                         \tag{NG1}
$$
there is a level $j$ passing the geometric and report tests of 228 (with the stopped-segment convention of §1 here) with
$$
            Q-gN\le j<Q-bN,\qquad i-R\le j\le i,\qquad
                              g_j\ge e^{-Y} A_j .              \tag{NG2}
$$
In addition one may require tests with a further sufficiently small allowed loss of levels **before** applying the conclusion. More precisely these additional tests may exclude at most $\eta_1 N$ levels outside a probability bounded by a negative power, where $\eta_1>0$ can be fixed in terms of $\eta$ and the uniform exponents below. The conclusion concerns nearby levels. We do not require the exact dyadic level $i$ to pass.

## 1. Data and exponents

Take
$$
        J_-=\lceil Q-gN\rceil,\qquad J_+=\lfloor Q-bN\rfloor ,
$$
and retain $J_-\le j<J_+$. We may assume $\eta<g/10$. Use (PF2) of 218 with sufficiently small $\chi$ relative to $b$. All indices used for reports, including the bounded number of extra finer cells, lie before the terminals in the sense that their required upper cuts precede time zero. The age $k^6$ suffices for the input pin. Use the cells of 228 and take the lower of the allowed cap exponents if necessary. The quantities $y_j$ have that cap $aN$. Write $h_j$ for the report at the actual cell and $a(h_j;I)$ for the ordinary meeting density, as in 228.

We record the constants that must precede the choice of losses.
* By (G2), for spacings $n-m\ge L_0$ sufficiently large,
$$
           c_0(n-m)\le \log(A_n/A_m)\le C_0(n-m).
                                                               \tag{NG3}
$$
The lower coefficient is fixed before $L_0$ is further increased.
* Take $\zeta,\theta$ in (AC3) of [224](../224-two-arm-count/proof.md). Fix $0<\theta'<\min(c_0/2,\theta\log 2/2)$. The upper estimate of 224 between reports is used only as a necessary event on the annulus.
* Descendant counts at the two given levels are at most $C V_n/V_m\le C e^{C_{\rm grid}(n-m)}$ for $n>m$, directly by the aligned time and transverse lengths, the latter rounded dyadically within a factor two. Fix $C_{\rm grid}\ge1$ large enough here. When using (AC3) we keep the ratio $V_n/V_m$ itself with a single constant, including for a long transition.
* Use the fixed $a>0$ of 228 and the frequency coefficient of 224 §2, independent of the geometric test choices. These and the preceding constants permit **arbitrarily small** subsequent loss allowances.

**Stopped segments.** At level $j$ require absence of the earlier central witnesses as in 224. On the later side allow the paths to be stopped at any common cut at least $3D_0 T_j$ after $O$, with $D_0=2^L$ of 223, where the two endpoints meet the condition of (PW3) relative to the cell of $j$. Require one arm to have no witnesses strictly after $O$ through that cut. Call this condition freedom for segments. Full freedom implies it on the retained band by (PF4). The converse is not used.

This version of freedom suffices for the conclusions of 226–228 apart from the same exceptional levels. In 226 §3 the free arm is used up to time $D_0 T_j$ after $O$. The comparison (PW3) gives its confinement there from the indicated segment alone. Its weights there are bounded by absence of witnesses on that segment. All other tests in §§1–5 of 226 are the simultaneous tests of the product law or their stated consequences. After the shared past is controlled the proof for the other arm uses no witness condition on either later continuation. In 227 and 228 only those consequences and the other specified tests are needed. For (OR3) define the visible event using a witness realization passing with this version of freedom. Every realization with the same descendant report still differs only inside the smaller fresh box, so the identical implication for the pair of tubes and the identical fixed-report bound hold. The proof of the simultaneous depth sum uses only the confinement and strip tests. All choices of stopping cut concern countably many lattice times.

Call a level eligible if it is free for segments and passes the tests of 228 and the indicated extra tests. Delete also the levels with a comparison error $E_j$ as in 224 §2, whether free or not. There is a set of error levels of cardinality at most $\delta N$, outside an event of probability $O(k^{-c})$, such that every ineligible level outside that set fails freedom for segments, and all comparison errors belong to the set. We choose $\delta$ small below. This is by the stated frequency conclusions with the loss divided among the tests, including the union over proposed centers in 224. Bounds on this set will be used only as necessary conditions on actual retained outcomes. Similarly impose the simultaneous depth sum for strict changes in 228.

Choose a first eligible level as high as possible. After each choice $n$ take the highest eligible level $m\le n-L_0$ if it exists. Increase $L_0$ to meet all spacings of 228, including $L_0>\ell$ for (OR3), nesting of the fresh boxes and the time order of the cuts in (OR1). For the resulting sequence the raw gaps are nonincreasing, since the selected prefixes shrink going towards the true meeting. In particular for successive choices with no strict change and $y_n<aN$,
$$
                  y_m\le (y_n-c_0(n-m))^+ .                 \tag{NG4}
$$
All selected scales have the old bounds (FG1)–(FG3). The sum of $1+y_n+y_m$ over the strict changes is at most $C_{\rm s}N$ by (SB3) in 228. The constant $C_{\rm s}$ may depend on all the preceding geometric choices.

### A necessary annulus event

Let $H=n-m$ for a transition. Call it clean when at most $\zeta H/4$ levels of $[m,n)$ are errors. The sum of lengths of transitions which are not clean is at most $4\delta N/\zeta$, because their index intervals are disjoint. For a clean transition of sufficiently large length there must be the annulus event of (AC3) on $\mathcal B_n\setminus\mathcal B_m$, at fixed cells. Its probability in product weights is at most
$$
                           C\,2^{-\theta H}V_m/V_n .        \tag{NG5}
$$
Here and below the earlier pinned profile is outside both boxes.

To verify this use the common segments to time $t_{c_m}+T_n$ from [224 §3](../224-two-arm-count/proof.md). By (FG1) at $n$ both segments after the meeting are in $\mathcal B_n$ and their final distances from the level-$m$ center are bounded in $W_n$ units. We take the observation radius of 228 larger than the fixed confinement bound with room for the cell offsets. The smaller box has the required weight upper bound by (FG2) at $m$. For $j\le n-h_0$ the cut meets the path endpoint condition in 224. Increase $h_0>L_0$ so the duration of these common segments is also at least $3D_0 T_j$. On the interior interval $[m+h_0,n-h_0)$ every level with freedom for this **particular** cut thus has freedom for segments. By the selection rule no level there is eligible, so at most $\zeta H/4$ levels meet this particular freedom test. The comparison errors satisfy the same total bound. This proves (NG5) by 224 §3. The possible presence of witnesses on the remaining path after the stopped cut is why selection was made with the segment convention.

## 2. First level and the cost of prescribed transitions

Fix an arbitrarily small $\beta>0$, less than $a/8$ and $g/20$. Then take $\lambda>0$ sufficiently small in terms of $\beta$, and $b$ sufficiently small in terms of $\lambda$. With probability loss $O(k^{-c})$ the first selected level $n_1$ exists, $Q-n_1\le 2\lambda N$ and $y_{n_1}<\beta N$. In fact 224 §2 applied with $g=\lambda$ gives at least a fixed multiple of $\lambda N$ fully free levels in this part of the band. Take $\delta$ sufficiently small compared to that number divided by $N$. To rule out high depth, at each candidate level and cell, (OR3) with $\epsilon=1/2$ and inclusion in the corresponding interval bound the **unconditional mass** of eligible outcomes of depth at least $\beta N$ in that cell by $C e^{-\beta N/2}$, after summing over integer depths and the bounded list. At most $C 2^{C'(\lambda+\chi) N}$ cells per level can meet the retained range here by (PF3) or by dividing its time and position lengths by the respective cell sizes. The constant $C'$ is numerical. Take $\chi$ sufficiently small as well. This proves the first-level assertion.

For a threshold $K$ sufficiently large and fixed, call a transition discounted if it is clean and has length $H>K$, so (NG5) applies. Put
$$
 D(n,m)=
 \begin{cases}
          \theta' H,&\text{for a discounted transition},\\
         -C_{\rm grid} H,&\text{otherwise}.
 \end{cases}
 \qquad
              J(n,m)=y_m-y_n+D(n,m).                        \tag{NG6}
$$
In this part take only transitions up through the **first** hit of $aN$, if any, so every initial depth $y_n$ is below the cap.

Consider prescribed transitions $(n_i,m_i)$, $1\le i\le q$, taken in order, with
$$
                  n_i>m_i,\qquad m_i-n_{i+1}\ge L_0 .
$$
Fix their discount choices, integer depths $b_i=\lfloor y_{n_i}\rfloor,b_i'=\lfloor y_{m_i}\rfloor$, and the interval labels at $m_i$, requiring validity of each label. The probability of this prescription on the retained outcomes is at most
$$
       \prod_{i=1}^q C_\epsilon
             \exp\!\big((1+\epsilon)b_i-(1-\epsilon)b_i'
                                         -D(n_i,m_i)\big).    \tag{NG7}
$$
We do not condition on retention. Here and below the constants may depend on fixed grid, test and level choices but not on $K$ once above the required lower threshold.

To prove (NG7), write $I_i$ for the prescribed interval at $m_i$ and $4I_0=\mathbb R$. At $n_i$ the following is a necessary event visible at that report,
$$
          B_i=\{ a(h_{n_i};4I_{i-1})\ge
                         c_\epsilon e^{-(1+\epsilon)(b_i+1)}\}.
$$
Indeed $I_{i-1}$ contains the actual $Z$ when $i>1$, and
$$
      A_{n_i} e^{-y_{n_i}}=\min(A_{n_i},g_{n_i})
                           \le A_{m_{i-1}} e^{-b_{i-1}'} .
$$
The inequality follows from raw monotonicity, including the case of a capped preceding depth. Thus the interval of (OR2) fits inside $4I_{i-1}$. The previous interval and visibility event at $m_{i-1}$ are known by the spacing and the nesting of the boxes and reports.

For the first $i$ prescribed pairs require only their $B$ events, the visible events of (OR3) at their ends, the necessary annulus events at discounted pairs, and the single last constraint $Z\in4I_i$. Require a meeting in the starting and ending cells on the actual chain. Let the probability be $P_i$, taking $P_0=1$. For the integration at $n_i$ all previous events except the replaced terminal constraint are visible there. In detail, one can sum over all cells at $n_i$, with the earlier cells and the descendants used for previous visibility determined by this cell. The weights exposed for any prior annulus lie outside the box at $n_i$. Integrate over its exterior with the ordinary product and input law. On the needed cell event the sum over subcells of level $m_i$ has at most $C V_{n_i}/V_{m_i}$ terms. In each such term the annulus event, if used, is visible at $m_i$ and has probability at most (NG5) integrating the independent weights between these two boxes. At that fixed $m_i$ report, (OR3) gives the conditional upper bound $C_\epsilon e^{-(1-\epsilon)b_i'}$, including the visibility requirement. The $m_i$-cell requirement already implies the $n_i$-cell requirement. Thus the full price of those subcells is at most
$$
                   C_\epsilon e^{-(1-\epsilon)b_i'-D(n_i,m_i)}.
$$
This uses the single ratio in (NG5) and requires no upper estimate on the conditional chance of a meeting in the starting cell.

Now bound $\mathbf1_{B_i}$ by $c_\epsilon^{-1} e^{(1+\epsilon)(b_i+1)} a(h_{n_i};4I_{i-1})$. Integrating that last density at $n_i$ restores the meeting there and the previous terminal constraint. Summing over $n_i$ cells with the visible past requirements gives at most $P_{i-1}$ since such cells partition the meeting positions. This proves (NG7) by induction, exactly with the unnormalized densities in 228.

## 3. Sparse lists

For any fixed $\tau>0$, by taking $K$ sufficiently large, the following estimate holds on the sequence up through the first cap hit, outside probability $O(k^{-c})$:
$$
 \sum_{\substack{\text{transitions with }H>K\\
                    \text{or }y_m-y_n>K^2}} J(n,m)^+
                                      \le \tau N .           \tag{NG8}
$$
In this display retain only transitions with $J(n,m)>0$ in forming prescriptions. Their number is at most $C N/K+C_{\rm s}N/K^2$. Indeed the length sum is at most $C N$, and a positive depth increase requires a strict raw change by (NG4). Moreover the sum of **both** endpoint depths of the retained transitions is at most $C' N$ with a fixed $C'$ independent of $K$. The strict changes obey this already. At an unchanged raw gap with $J>0$ the transition must be discounted, and (NG4) with $\theta'<c_0$ implies $y_m=0$ and $y_n<\theta' H$.

Separate the retained transitions into two classes according to the parity of their original position in the chosen sequence. Each class has the spacing in (NG7). A violation of (NG8) gives a class with sum $>\tau N/2$. Take $\epsilon>0$ sufficiently small in (NG7) using $C'$, and then $K$ sufficiently large. For each resulting prescription the upper bound is at most $\exp(-\tau N/4)$, since replacing depths by their integer parts costs $O(q)$ and $q(1+\log^+ C_\epsilon)=o_K(1)N$. The number of prescriptions has logarithm $o_K(1)N$ as $K$ increases, for $N$ sufficiently large. Indeed the ordered endpoint choices number at most $\binom{\lceil C N\rceil}{2q}$, the integer depths at most $\binom{\lceil C'N\rceil+2q}{2q}$ by the sum bound, and all label and discount choices at most a fixed constant to power $q$. Sum also over $q\le C N/K+C_{\rm s}N/K^2$. This proves (NG8). There is no need to count all possible chains between the prescribed transitions.

## 4. Depth and uncovered intervals

Put $U(y)=(y-Y)^+$ for a fixed $Y>K^2$ and choose a fixed $R>\max(K,2Y/\theta')$. Declare a transition uncovered if $H>R$ or $y_m>Y$. This terminology is for (NG2), distinct from the witness count in 224. We obtain on every prefix of the chosen transitions up to and including a potential first cap hit,
$$
 \begin{split}
 U(y_{\rm end})+\frac{\theta'}2
         \sum_{\rm uncovered} H
     \le \beta N+\tau N
       +C(1+C_{\rm grid})\left(
          \delta N/\zeta+C_{\rm s}N/K
                    + C_{\rm s}(K^2+K)N/Y\right).           \tag{NG9}
 \end{split}
$$
Here and below $C$ can be taken numerical after decreasing $\theta'$ below one. We give the step bounds.
* At a discounted transition, $y_m>Y$ gives $\Delta U=U(y_m)-U(y_n)\le y_m-y_n$ and $H>R$ gives $\Delta U\le y_m-y_n+Y\le J-\theta'H/2$. If neither holds then $\Delta U\le0$. Thus $\Delta U+(\theta'/2)H\mathbf1_{\rm uncovered}\le J^+$.
* When $H>K$ and the transition is not clean, the same left hand side is bounded by $J^++(C_{\rm grid}+1)H$. Use the total length bound from §1.
* For $H\le K$ with increase greater than $K^2$, the same bound costs $J^++(C_{\rm grid}+1)K$. There are at most $C_{\rm s}N/K^2$ such transitions. On the other short transitions only $y_m>Y$ can contribute positively to the left side. For an unchanged gap (NG4) makes the left side nonpositive also then. The remaining transitions are strict changes ending above $Y$, at most $C_{\rm s}N/Y$ in number, each contributing at most $K^2+K$.

Summing uses (NG8) and the bound at the first level. This proves (NG9). For any prescribed $\varepsilon_*>0$, the right side can be made at most $\varepsilon_* N$. Take $\beta,\tau$ sufficiently small, then $\lambda,b,\chi$ as above, and $\delta$ sufficiently small for the initial level and the term involving $\delta/\zeta$. Fix the tests and $L_0$ with these allowances before fixing $C_{\rm s}$. The choices $\epsilon,K$ in §3 can now be made with $K$ sufficiently large for (NG9), and then $Y,R$ chosen. In particular take $\varepsilon_*<a/4$. At large $k$, $U(aN)>\varepsilon_* N$ so a first cap hit is impossible on these events. We have $y_n\le 2\varepsilon_*N$ throughout, and the sum of uncovered lengths is at most $2\varepsilon_*N/\theta'$.

### The last chosen level

We also need a bound on the distance below the last chosen level. If that level is $n$ and $n-J_->\eta N/4$, take $m=J_-$, $H=n-m$. For $\delta$ sufficiently small in terms of $\eta,\zeta$ the same argument as for (NG5) applies, with no requirement on the fine box or the presence of a finer eligible endpoint. In fact take $\mathcal S=\mathcal B_n$ in 224 §1. At the fine cell containing the meeting use the same segments up to $t_{c_m}+T_n$. The central tests for $j\le n-h_0$ and all candidate witnesses on the segments lie in $\mathcal S$. All but at most $\delta N$ of the interior levels fail freedom for these segments. The two shorter ranges have the comparison tests except on the permitted fraction. Thus Theorem 1 of 224 gives a necessary event on $\mathcal B_n$ alone with the bound in (NG5) at that specified fine cell. This argument does not require evaluating any score on the fine report.

At fixed $h_n$ sum this bound over at most $C V_n/V_m$ fine cells, giving $C 2^{-\theta H}$. At any relevant starting report the density $a(h_n;\mathbb R)$ is at least $c_\epsilon e^{-(1+\epsilon)2\varepsilon_*N}$ by (OR2) and absence of a cap hit. Insert the corresponding bound on the necessary indicator by $C_\epsilon e^{(1+\epsilon)2\varepsilon_*N}a(h_n;\mathbb R)$ just as in §2. After integration the sum over cells at $n$ costs at most one for the densities themselves. Taking $\varepsilon_*$ small enough in terms of $\theta,\eta$ makes the resulting bound a negative power even after summing over $n$. This controls the last interval.

Finally $Q-n_1\le2\lambda N$, which we take below $\eta N/4$. Take $2\varepsilon_*/\theta'<\eta/4$ as well. Apart from this first interval, the last one, the uncovered lengths and a bounded number of endpoint indices, every $i$ in (NG1) lies in an interval $[m,n)$ with $n-m\le R$ and $y_m\le Y$. Taking $j=m$ gives (NG2), since the cap is absent. This proves the theorem. $\square$
