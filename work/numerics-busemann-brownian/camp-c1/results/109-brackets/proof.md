# An ordinary lower bound inside the continuation bracket

## 1. Claim and history data

Take the hypotheses and progression of levels in [108](../108-slacks/proof.md). Use the cells there or cells with the same time cuts and with a deterministic shear $v'$ satisfying $|v'-v|T/W=o(1)$ uniformly on the levels in use, rounding the center station as there. As in [104](../104-reports/proof.md) use local coordinates $s,X$, and exterior histories consisting of the cell, the pinned stationary initial profile and all subsequent weights outside
$$
                      \mathcal B_c=\{-2T<s\le2T,\ |X|\le D\}.
$$
Here the radius is a sufficiently large fixed constant, the same for comparisons within a band. We need no terminal bin. The same proof applies to a band with any deterministic polynomial range of center ages a fixed power larger than the top duration, with polynomial cones, provided the arm and regularity tests of [107, §3](../107-age/proof.md) apply. In particular it applies below on a fixed smaller range of polynomial levels where the propagation in [104, §2](../104-reports/proof.md) suffices for all possible ages.

Write $a(\mathfrak h;E)$ for the fresh probability of ordinary first meeting in $c$ and terminal difference $Z$ in $E$, under the product law in the box with prescribed exterior $\mathfrak h$. Use $Z$ in the order $F$ minus $G$ here and throughout, as in (S9) of 108. No other constraints enter $a$. For an **old** ordinary or displaced outcome with this center cell use the two selected stations $l_F<l_G$ on the top cut. Put
$$
           D_-=\Delta(t_i,l_G),\quad D_+=\Delta(t_i,l_F).
$$
The old $Z$ belongs to $[D_-,D_+]$ on finite continuations. Write $g_i=D_+-D_-$ as in 108. In the overlaid experiments for this proof write $Z_{\rm new}$ for the terminal difference.

**Theorem 1.** Fix an arbitrarily small positive fractional loss. There are tests on the old realizations, with the following conclusions.

1. All but the allowed fraction of levels pass, up to ordinary probability and displaced mass at most $O(n^{-D'})$ for any prescribed $D'>0$ on the specified cells. This includes finiteness of the bracket at passing levels. Constants are chosen for the loss and error power.
2. Put $s_i'=\min(1,g_i/A_i)$. There is $\lambda_0>0$ such that for any fixed $0<\epsilon<1$, at passing levels with $s_i'\ge T_i^{-\lambda_0}$,
$$
          a(\mathfrak h;\,[Z-A_i s_i',Z+A_i s_i'])
                       \ \ge c_\epsilon (s_i')^{1+\epsilon}. \tag{R1}
$$
The tests and their geometric parameters do not depend on $\epsilon$, and $\lambda_0$ can be fixed independently of the loss, the window bounds, $\chi,\zeta$ and $\epsilon$. The conditioning is on the exterior only. In particular, it is possible to use an old displaced outcome even for a weight law with atoms.

We also specify the common construction for two aligned histories of one level, possibly for different $k$ with $n\le k\le n^2$. Alignment here means that translation by the difference of the integer centers identifies their cells and boxes. We use this later for the unbinned comparison. We give the details of the adaptation of [92, §§20,24–28](../92-full/tex/prefix.tex) using [106](../106-connections/proof.md). All spatial bounds are in the moving coordinates and all path score bounds use $e=R/A$ as in 106.

## 2. Old heights and prices

Fix a small positive $\gamma_0$ below $b_0/100$, with $b_0$ the common penalty in (E6) of 104, decreasing $b_0$ once as needed. We can use
$$
                   e\le C-b_0\operatorname{diam}_X+\gamma_0|X_{\rm start}|
 \tag{R2}
$$
in those tests by the logarithm absorption in [104, §3](../104-reports/proof.md). We use the lower tests there at any fixed positive duration fraction on fixed windows. This includes probabilities arbitrarily close to one in the product law conditional on the exterior when the history passes the resampling test. The tests allow ordinary paths and all options, meaning a single displaced step in the cell with any admissible integration variables. In particular both altered weights at the child sites are in the box; changing this option may change transitions outside the box.

As in [92, §24](../92-full/tex/boundary.tex), subtract the plane $dj+bt$ from heights and use these centered heights $\widehat Z^\star$ in the old array under each option $\star$. Denote by $\circ$ the actual old option and by $\mathcal Z_Y$ its centered terminal height at $Y=F,G$. If $E^\star(p,q)$ is the optimal centered score between two sites, use prices
$$
 P^\star(p)=\big(\widehat Z^\star(p)-p_*\big)/A,\qquad
 R_Y^\star(p)=\big(E^\star(p,Y)+p_*-\mathcal Z_Y\big)/A .
$$
Take $p_*$ the old actual centered height at the common selected station $p_-$ at $s=-4T$. On passing levels require the three arms at $-4T,2T,4T$ in a fixed $|X|\le L_0$, using 107. For any $D\ge L_0+4$ sufficiently large and fixed, on $|s|\le2T,\ |X|\le D+2$ we have
$$
  |P^\star(p)|\le B_0,\qquad R_Y^\star(p)\le B_0,\qquad
  |R_Y^\star(p)|\le B_0\ \text{at the top}. \tag{R3}
$$
Also $\big|\widehat Z^\star(Y)-\mathcal Z_Y\big|\le A$. Indeed on the actual old option join $p_-$ to $p$ and $p$ to the selected station $q_Y$ at $4T$ using the lower tests. The centered change from $p_-$ to $q_Y$ is a maximizing score, bounded in units of $A$ by the two tests. Maximization gives
$$
 E^\circ(p_-,p)\le\widehat Z^\circ(p)-p_*
       \le E^\circ(p_-,q_Y)-E^\circ(p,q_Y).
$$
Similarly $E^\circ(p,Y)$ is bounded from below by using $q_Y$ and from above by $\mathcal Z_Y-\widehat Z^\circ(p)$. All these statements use feasible connections of macroscopic length. The uniform $O(\log n)$ height perturbation bound for all options from 104 holds outside every prescribed inverse power error, with constants adjusted. This is $o(A)$ and gives the other input bounds and terminal estimates. Use optimality again for the other output upper bounds; top continuations are unchanged.

In a new array with this exterior and any option consider a candidate to $Y$ with its height centered at $Y$, subtracting $\mathcal Z_Y$ and dividing by $A$. A path missing the box including its bottom cut has normalized value at most one since available on the old option. Otherwise let $p_1$ be the first contact with the closed box, moving back one step if on a counted layer. Take $p_2$ the last contact. Then the candidate has normalized value at most
$$
                  P^\star(p_1)+e(\pi|_{[p_1,p_2]})+R_Y^\star(p_2). \tag{R4}
$$
The earlier and later portions see the old weights under this option. The point $p_1$ lies in $|X|\le D+2/W$. If the contact starts off the bottom or ends off the top, the corresponding cut position is within $2/W$ of a lateral face. A path between bottom and top can use its maximizing input and continuation, giving the indicated sum exactly for those cuts. The estimate to a site in the box also holds with just the first two terms. These comparisons allow new interior values anywhere in the support interval and arbitrary new integration variables.

## 3. A positive probability for a central meeting

Write $h=T/8$. We use the following variant of [92, Proposition 20.2](../92-full/tex/routes.tex). For some $0<z_0<1/4$, $0<\sigma<z_0/8$, $C_*,p_{\rm meet}>0$, with probability at least $p_{\rm meet}$ in a product array on $I=[-h,h]$, the following holds. Take any paths selected with the lower-index parent from the same ordinary initial heights, starting in $|X|\le\sigma$ at $-h$ and ending within $\sigma$ of the respective centers $-z_0,z_0$ at $h$. If the ambient weights agree with this array on $|X|\le D$, $D\ge C_*$, and the two paths stay there, their first backward meeting is in
$$
                  |s|<h/3,\qquad |X|<1/(8\cdot64). \tag{R5}
$$
These conditions put it strictly in the cell for large $n$, even with the rounding and allowed shear error.

Here is a proof specifying the uses of additivity under ties. Choose $H=\lfloor T/L_2\rfloor$ for a large fixed $L_2$ and $u=W_H$, $2H<h/4$. Put a single reward ending at $-2H$ and one beginning at $-H$, both at center zero, of the same duration $\tau<H/10$ to be chosen. Use the two routes of [106, §4](../106-connections/proof.md) with constant centers $\pm z_0$ between $H$ and $h-s_f$, then a final short connection of duration $s_f<h/10$ at the same centers. Use the same $\tau$ on all rewards.

On $[-2H,-H]$ and $[-H+\tau,H]$ require all ordinary geodesics between sites in $|X|\le u/W$ confined in $|X|\le C_*'u/W$, with absolute scores before normalization at most $C_*' A_H$. By (G3)–(G4) the combined failure can be made at most $1/20$ with $C_*'$ independent of $L_2$, by comparability of the durations to $H$. Fix $L_2$ so $C_*'u/W<1/(16\cdot64)$ by (G2). Fix $0<z_0<u/(4W)$ uniformly by the other bound of (G2). Require additivity of the full kernel over both cut windows $|X|\le2\alpha$ of $[-2H,-H]$. By (G6) the failure is at most $C(1+\alpha W)/u$, made at most $1/40$ by taking $\alpha$ small. On the initial connection $[-h,-2H-\tau]$ require the lower test between sites in $|X|\le1$. On this interval and the two intervals near zero above require (R2) with a fixed constant $C\ge2$ also bounding the indicated scores in $A$ units, at total additional failure at most $1/10$. These requirements use only the respective counted layers.

Use $B_1\ge100(C+1)$ and a route radius $g<\min(z_0/8,1/32)$. Fix $s_f=\lfloor T/N_f\rfloor$ with $N_f$ sufficiently large for (T3) of 106 to give (R2) with constant one and penalty at least $b_0$, and normalized cost less than $-200 B_1$ on switching sides or leaving the same-side tube on a full such connection. Prescribe zero with tolerance one in short units on both sides by Lemma 2 there, giving absolute same-side kernel bounds at most one in the original units. Input radii at these centers are $2\alpha$ and the final radii are $\sigma$. Choose a large fixed $N_1$ for the two routes with $B=B_1$, taking $(2N_1+1)N_1^{-3}<b_0/10$. For the reward tests use the bounds of 106 §4 with penalty 2 and position coefficient at most $\gamma_0$ on the two single ones. Take $\alpha,\sigma$ sufficiently small for all the requirements, including $\alpha<z_0/16$, $2\alpha<u/(4W)$, $\sigma<z_0/8$. With $K_1$ the fixed upper connection constant on the routes take $F_0>1000(B_1+1)(N_1+1)(1+K_1)$ and then the large subdivision parameter there for all the rewards, so $\tau<H/10$. All these tests can be imposed at uniform positive probability by the independent counted intervals and the bounds above.

As in [92, §20](../92-full/tex/routes.tex), the candidate through all free maxima on the required side has score at least
$$
              f_1+f_2+Q-3C-20 B_1-2
$$
where $f_1,f_2$ are the two single free maxima and $Q$ the left sum on the paired rewards. This uses the three ordinary connections, the prescribed same-side kernels, a total mismatch at most one and final cost at most one. Every such candidate can be chosen in a fixed window by the upper penalties and available lower connections. Take $C_*$ large enough for this and the preceding tests. To bound a selected path count a reward as used when it visits a core and stays in its corresponding tube throughout. Such a piece contributes at most its free maximum plus $2\alpha b_0-b_0\operatorname{diam}_X$ since its diameter is at most $2\alpha$. An unused reward has (R2) with constant one by avoidance or exit. Summing upper estimates gives at most the sum of the used maxima plus $3C+4(N_1+4)+N_1 K_1+2$. Indeed any position is within $1+\sum d_l$ of zero with $d_l$ the successive diameters, and the position coefficients sum to less than $b_0/2$. Missing even one reward therefore incurs a strict loss by the choice of $F_0$. With every one used, a switch or forbidden excursion costs more than $200B_1$, and all other prescribed connections together contribute at most $20B_1+1$, again giving a strict loss. Thus the two paths are at distinct sites at $H$ on their indicated sides.

On the additive rectangle the selected endpoints are in the specified windows at both cuts. The full reference kernel is attainable within the common region there, and a selected portion confined in it attains that value by optimality and agreement. With the true input heights at $-2H$, the restricted maximizing input sets for the two outputs at $-H$ coincide by additivity. Each restricted attaining input is a true maximizing ancestor for that output because the corresponding value is attainable in the agreeing region. The selected ancestor is the smallest of these inputs by the lower-index rule, as proved at the end of [96](../96-geometry/proof.md). Thus the two paths agree at $-2H$. This argument does not exclude other ties outside the windows. The same comparison with confined full optimizers on $[-H+\tau,H]$, and confinement to the central tube in between, put both paths within the spatial bound of (R5) throughout $[-2H,H]$. This proves (R5).

## 4. The common prefix

We describe the precise version of [92, §§26–27](../92-full/tex/hidden.tex) we use. Fix one or two aligned exteriors and share their fresh weights through an intermediate cut $s_1<h+T/8$. The designations of hidden regions are
$$
 H^-=\{|s|\le3h/4,\ |X|\le1\},\qquad
 H^+=\{|s|\le7h/8,\ |X|\le R_0\}.
$$
The construction uses an event $E$ of the shared weights **outside** $H^-$ and a full event $E_{\rm full}$, which can include auxiliary weights, implies $E$ almost surely and has probability at least $p_{\rm pre}>0$. We will specify the passing exterior requirements giving this lower probability. On $E$ the deterministic conclusions below hold on every common filling of $H^-$ in the support interval and for every common option (including arbitrary integrating coordinates). The only event used to force an ordinary reference meeting in the cell is $E_{\rm full}$.

### Control across the hidden portion

Use the connection tests in [92, §25](../92-full/tex/upper.tex) on $I$, also at the lines $\pm2R_0$ as in [§26](../92-full/tex/hidden.tex). More explicitly take the tests of 104 §3 with (R2), minimum duration fraction smaller than $1/256$, windows three about $\pm R_0,\pm2R_0$ with constant $C_0$, then the window $R_0+3$ about zero with constant $C_1$. The translated tests have uniform constants by the origin independence in 96. Choose $R_0>10+4(2C_0+4)/b_0$ after $C_0$ and before $C_1$. Require that a common completion inside $H^-$ has positive probability of these tests in all the exteriors.

For reference, entries of $H^+$ are positions within $R_0+1$ of zero on the lower time face or within one unit of a lateral face during its time range. Exits use the upper face and the same lateral strips. From any position within 2 at $-h$ one can reach every entry at score at least $-C_1-C_0$ avoiding $H^-$. For the lower time face use the direct test. For a lateral entry join the nearest station on its lateral line at $-15h/16$ and use the translated test in the remainder, of duration at least $h/16$. Its diameter is at most $(2C_0+3)/b_0$ by (R2), keeping it clear of $H^-$. The upper end uses the same construction at $15h/16$ to reach any position within 2 at $h$ from every exit. These paths remain in the box for sufficiently large $D$. They remain valid for the same option in any filling as they avoid the altered weights within $H^-$. If a path only avoids the hidden region but uses a changed transition outside, its score still has the same upper bound as in the qualifying completion for that option.

Every maximizing path between sites of $I$ in $|X|\le R_0+1$ stays in the box. To see this use the two comparing paths at $\pm 2R_0$ from the translated tests for that option. They stay between $3R_0/2$ and $5R_0/2$ on the respective sides by (R2), and each subpiece is bounded below by a constant by subtracting the two complementary upper bounds. Any excursion outside the box must meet the corresponding path twice; at the altered step an exchange of order without meeting can occur only at the adjacent marked children, inside $|X|<1$. The portion between the last meeting before the excursion and the first one after stays outside $H^-$ on the far side of the comparing path. It has score at most $C_1+3\gamma_0R_0-b_0(D-3R_0)$, strictly less than the comparing portion for $D$ large. This is impossible.

Let $\beta^\star$ be the maximum normalized score between an entry and an exit in forward order within the box for the common filling and option. Include a zero link on a lateral face, so $\beta^\star\ge0$. This finite quantity is common between the two experiments. By attaching the two avoiding connections, all full links across $I$ with endpoints in $|X|\le2$ have maxima at least $\beta^\star-2(C_1+C_0)$. For any portion in $I$ with endpoints outside $H^+$ the upper bound is
$$
        e\le\beta^\star+C_2-b_0 |X_1-X_0|+\gamma_0 |X_0|
 \tag{R6}
$$
where $X_0,X_1$ are its end positions. Use the segment from first to last contact with $H^+$, whose value is bounded by $\beta^\star$ by the confinement of maximizing connections between the contacts. The two remaining pieces avoid $H^-$ and account for at least $|X_1-X_0|-2(R_0+1)$ in total diameter. This gives (R6), including the no-contact case, with $C_2=2C_1+(2b_0+\gamma_0)(R_0+1)+1$.

### Links and reference stations

Use exactly the seven intervals of [92, §27](../92-full/tex/prefix.tex), with reward length $\tau<h/32$ and final rectangle duration $s_r<T/16$ fixed below. Write $s_0=-h-\tau$, $s_1=h+\tau+s_r$. In order these are the initial connection starting at $-2T$, a first reward at zero ending at $s_0-T/4$, a rectangle through $s_0$, a second reward at zero through $-h$, the middle $I$, paired rewards at $\pm z_0$ through $h+\tau$ and two final rectangles through $s_1$ on those sides. All reward tubes have radius $\alpha$ and the rectangle windows at the same centers have radius $2\alpha<\min(\sigma,z_0/4,1/4)$. Let $J_0$ be the output window at $s_0$ and $J_{\rm L},J_{\rm R}$ the final windows.

Use (R2) with constant $C\ge2+2(C_1+C_0)+C_2$ and lower bound $-C$ on connections between all sites within 2 of zero for the initial and first rectangle intervals. Take $D$ large for confinement of these and the preceding middle comparisons. Put
$$
                         B=100(1+C+B_0+D).
$$
Use (R2) with constant one on the final rectangle interval, with lower bounds $-1$ on same-side kernels and upper bounds strictly below $-200 B$ between the opposite windows. Enlarge the initial choice of $D$ if necessary for the confinement implied by the unit bounds, before fixing $B_0,B$. Require additive kernels on all three rectangles within their windows. Use the three reward tests of [106, §4](../106-connections/proof.md) with penalty 2, coefficient $\gamma_0$, $F_0>100B$ and paired mismatch at most one. Denote the free maxima by $f_0,f_1,f_{2,{\rm L}},f_{2,{\rm R}}$. Define
$$
                  P^\star_{\rm sum}=f_0+f_1+f_{2,{\rm L}}+\beta^\star .
$$

Here are the deterministic comparisons. Write $H^\star_{\rm norm}$ for the new centered heights with $p_*$ subtracted and divided by $A$. For a candidate contact portion of (R4), take its part up to $s_1$ (or the part through a tested intermediate endpoint). Decompose by the seven intervals. A used reward covers the full interval, visits a core and stays in the corresponding tube. Bound it by $f+2\alpha b_0-b_0|\Delta X|$ using the endpoint displacement. A partial reward with a cut strictly inside it must have that cut at a lateral contact outside all tubes. It therefore satisfies the unused bound (R2) with constant one, as do all other unused reward pieces. The middle piece satisfies (R6), since a partial cut strictly inside it is also lateral. Summing with endpoint displacements gives, for the two end positions $X_a,X_b$ of this part,
$$
 e_{\rm pre}\le \sum_{\rm used} f+\beta^\star
   \mathbf1_{\{\text{middle present}\}}+C_4-(b_0/2)|X_b-X_a|,
               \qquad C_4=4C+10+7\gamma_0(D+1).
 \tag{R7}
$$
This uses the bound on the initial position and the sum of the at most seven position coefficients. In particular the right side is at most $P^\star_{\rm sum}+B-(b_0/2)|X_b-X_a|$, also for an empty part.

At every site of $J_0$ a candidate from the bottom near zero has normalized height at least $f_0-2C-B_0$ by the two ordinary links. Missing the first reward gives at most $C_4+B_0$, strictly lower. All winners use the first rectangle's input window, and their height differences on $J_0$ are prescribed by the additive kernel there, common to aligned boxes. At any site of either final window a candidate using all rewards on its proper side gives at least $P^\star_{\rm sum}-3C-B_0-2$, by the middle lower bound and the final unit cost. Missing any reward gives at most $P^\star_{\rm sum}+1-F_0+C_4+B_0$. Using the wrong side at the end would incur the penalty over $200B$ after an upper bound $P^\star_{\rm sum}+1+C_4+B_0$ on the preceding portion. These are strict losses. Thus every maximizing path to either final window uses $J_0$ and all the indicated tubes, reaches $-h$ within $2\alpha$ of zero and $h$ within $2\alpha$ of the corresponding center, and stays inside the box from $s_0$ through $s_1$. In particular at either final window
$$
                    |H^\star_{\rm norm}-P^\star_{\rm sum}|\le B . \tag{R8}
$$

Choose references nearest the two final centers, with normalized heights $U^\star,V^\star$ on the left and right respectively. Their difference $m^\star=U^\star-V^\star$ has magnitude at most $2B$. On each side the relative list obtained by subtracting its reference from the final heights has the same bound. Each relative list is determined by the final restricted rectangle alone and is independent of the option and the hidden filling, by the final additivity. At any fixed filling and option, the reference difference is common between aligned boxes, since the heights on $J_0$ differ between boxes by just one constant and the calculation through the shared region uses those inputs and weights alone.

The following two consequences distinguish the uses of ties.
* Each final output on a given side has exactly the same set of maximizing input stations at $h+\tau$, by final additivity and the strict restrictions. Every maximizing path to one such input extends to a maximizing path at every final site of that side. The lower-index selected ancestor there is the smallest member of this set. Thus for the ordinary option the paths from all sites of one side agree back from that ancestor, while the ancestors of different sides are distinct. When the terminals use distinct sides, their first meeting in any subset of $c$ is equivalent to the first meeting there of the two references. To check this it suffices to trace the paths back to $s_0$, strictly before $c$. These selected segments agree between the aligned boxes. Indeed all maximizing segments in the relevant range are the same under the common input differences and weights, so their lower-index choices are identical.
* In a displaced option consider the **sets** of possible ancestral paths to the final sites. The possible marked stations of any site on a side are exactly those of its reference, by the common set of earlier ancestors. They are the same in the two boxes by the common restricted optimization back to $J_0$. If the two terminals are forced to the respective distinct sides, success for all maximizing paths at the source in $c$ is equivalent to success for the references. If two terminals have a winning route on the same side, success for all paths is impossible, since a common ancestor from that side with one and the same earlier path can be used for both maxima. This uses no genericity in the integration coordinates.

### Passing tests and probabilities

Choose $\delta_0<\min(p_{\rm meet}/80,1/200)$. Require the fresh conditional probabilities of the tests on $I$, on the initial interval and on the first rectangle (apart from additivity) each at least $1-\delta_0$ by 104 and 107, using the translated tests in the order given above. Choose $L_0$ from the arm estimate. Choose $D$ sufficiently large for all earlier confinements, $C_*$ and the later tubes up to $\pm(L_0+1)$, then $B_0$ for (R3) and finally $B$. Further fixed requirements on the initial lower bound for $D$ independent of $B_0,B$ are allowed. Use $s_r=\lfloor T/L_r\rfloor$ for a sufficiently large fixed $L_r$. The probability of failure of the final upper and crossing bounds can be made arbitrarily small by (G3) and (G2), since $A_{s_r}/A$ is small and $A/A_{s_r}$ is large. For the same-side links choose large fixed prefactors at the shorter scale by (G4), then take $L_r$ sufficiently large and $2\alpha W\le W_{s_r}/4$. The failure probability for all the additive rectangles can be made arbitrarily small using (G6) and reducing $\alpha$, as their durations are each fixed fractions of $T$ up to rounding. Require exterior tests of conditional failure probability at most $\delta_0$ for these extra requirements on each relevant interval. By Markov the product failure probability for the exterior can be made arbitrarily small. Now choose the large reward and the subdivision parameter in 106 §4, taking the latter large enough for the duration and exterior-error conditions.

These exterior tests for the rectangles and rewards use strips between $T/16$ and $3T$ in absolute time distance from any possible center in the cell (allow equality at an end). They can thus use the frequency assertions at the end of 107 with any prescribed power error and fractional loss. All applications use the deterministic parameters and cell grids before selection, with sums over candidate centers or sources. The choices of constants for any finite collection of tests allocate smaller losses whose sum is the required fraction.

For one or two passing histories take $E$ to require the stated tests off $I$ in the prefix and positive probability of the indicated common completion on $I$ inside $H^-$. These are conditions on the shared weights outside $H^-$ with the exterior held fixed. For $E_{\rm full}$ impose all the tests off $I$, the actual regularity tests in each history on $I$ and the meeting event of §3 there, using an auxiliary product array agreeing on the box. Conditional positivity for $E$ holds almost surely under this restriction by integration of the failure set. The shared draw on each reward interval has probability bounded below by 106 §4, and on the initial and rectangle intervals by the sum of the small conditional errors. On $I$ the probability is at least $p_{\rm meet}-2\delta_0$. The requirements use disjoint counted time interiors, so the full probability is at least $p_{\rm pre}>0$. The two ordinary reference trajectories are in the specified windows at $-h,h$ by §4, are confined and distinct at $h$, and hence meet in $c$ by (R5). One may impose in addition on the auxiliary array on $I$ any tests of total failure probability at most $p_{\rm meet}/4$ while keeping a uniform positive lower bound (reducing $p_{\rm pre}$). This latter provision concerns the full event.

## 5. Terminal routes

The remaining part from $s_1$ to $2T$ is the suffix. Use the construction of [92, §28](../92-full/tex/suffix.tex) with the two routes of [106, §4](../106-connections/proof.md), starting at $\pm z_0$ and ending at $\pm(L_0+1)$, with $B'=4B$ and reward penalty 2. The initial reward tubes are within $J_{\rm L},J_{\rm R}$ and the final ones lie on opposite exterior sides of $[-L_0,L_0]$. Write $\mathcal S$ for the first two requirements of the two-route assertion. Take the number $N_1$ of connections and the large reward threshold there so that
$$
 (2N_1+1)N_1^{-3}<\min(b_0/4,1/(D+1)),\qquad
 F_0>1000(B'+1)(N_1+1)(1+K_1).
$$
All the required exterior conditions for this construction can be imposed with arbitrarily small fractional loss by the same strip argument. They do not depend on any target interval or any input and output rewards.

Define $V_{\iota,Y}$ for a side $\iota$ as the normalized maximum over its prescribed route with the relative list of that side at $s_1$ and the actual price $R_Y$ from (R3) at the top as end rewards. On $E$ and $\mathcal S$, for every option and hidden filling we have
$$
 \frac{\widehat Z^\star_{\rm new}(Y)-\mathcal Z_Y}{A}
           =\max\{U^\star+V_{{\rm L},Y}, V^\star+V_{{\rm R},Y}\}.
 \tag{R9}
$$
Here $\widehat Z^\star_{\rm new}$ denotes the new centered height. In fact a candidate using the free rewards and the prescribed connections on one side gives value at least
$P^\star_{\rm sum}+Q-25 B'$ by (R8), where $Q$ is the left sum of suffix free maxima. The total mismatches are at most one, the connection costs together at most $20 B'$ and the terminal price at least $-B_0$. This lower bound exceeds one, excluding paths missing the box. In (R4) sum (R7) and the suffix upper estimates. On a used reward use the free maximum plus $2\alpha-|\Delta X|$ with $\alpha$ the suffix radius. Unused pieces, including partial ones, have bound $1-|\Delta X|+N_1^{-3}|X_{\rm start}|$ by the reward lemma and the lateral contacts. The connection pieces have (T3) with constant $K_1$ and coefficient at least one on diameter. The total position term uses the bounded first position and is absorbed into the penalties with an additional constant of at most two. Thus the total is at most
$$
 P^\star_{\rm sum}+\sum_{\rm used\ suffix} f+
                       B+2B_0+4(N_1+1)+N_1 K_1+2 .
$$
A missing suffix reward loses at least $F_0$ up to the one-unit mismatch, which is impossible. Once they are all used, a switch or a forbidden excursion gives at most
$P^\star_{\rm sum}+B+Q+1-200B'+20B'+B_0$
by (R8) and the other connection bounds. Consequently all winning paths use their prescribed side from $s_1$ to the top. Each route can use its optimal input and continuation, proving (R9) with all winners accounted for.

The terminal price differences at the two ends give
$$
     V_{{\rm L},F}-V_{{\rm L},G}\ge (D_+-Z)/A,\qquad
     V_{{\rm R},F}-V_{{\rm R},G}\le (D_--Z)/A .
$$
Indeed the plane and pin terms cancel in the difference at each station, leaving $(\Delta-Z)/A$. The same inequalities pass to maxima on each side. Put
$$
                         H=V_{{\rm L},F}-V_{{\rm R},G}.
$$
If
$$
                (D_--Z)/A < m^\star+H < (D_+-Z)/A, \tag{R10}
$$
then $F$ strictly uses the left side and $G$ the right in (R9), and $Z_{\rm new}=Z+A(m^\star+H)$. The inequalities force strict side selection even in case of ties within a side. The variable $H$ uses only the relative lists, exterior prices and suffix, with no dependence on the option or hidden filling. By 106 the suffix probability of $\mathcal S$ and $H$ lying strictly in any specified interval of length $r$ in $[-4B',4B']$ is at least
$$
                     c_\epsilon r^{1+\epsilon},
                    \qquad T^{-\lambda}\le r\le1, \tag{R11}
$$
since the input and output rewards have the required uniform bounds. These are conditional probabilities under the fresh law given the prefix and the original exterior, with no conditioning on the reported event. The region and time fractions meet the hypotheses of 106.

## 6. Proof of (R1)

Use $E_{\rm full}$ with the ordinary option. Its reference meeting lies in the cell. Since $Z$ lies in the old bracket, at least one side of zero in the normalized bracket in (R10) has length at least $s_i'/2$. In this side take the signed interval with absolute values between $s_i'/8$ and $3s_i'/8$. Translate by $-m^{\rm ord}$, of magnitude at most $2B$. By (R11) the probability that $H$ is strictly in this translate and $\mathcal S$ holds is at least $c'_\epsilon(s_i')^{1+\epsilon}$. This uses $s_i'\ge T^{-\lambda_0}$ with, for example, $\lambda_0=\lambda/2$ for large $T$. On this event (R10) holds, so the new terminal difference is in the claimed interval and the ordinary terminal meeting is the reference meeting in $c$. Integrate over the prefix to get (R1).

The old heights, stations and $Z$ were used only to show existence of these fresh choices and to bound their probabilities. In particular no lower bound requires the new terminal difference to be exactly an old value. The old tests are measurable on the realized finite data and products as in 104. If passing histories are required without the old realization, one may require strictly positive ordinary or displaced density of realizations with these tests, and also any indicated lower bound on the old gap. At a fixed cell these densities are just product integrals including the area integral in the displaced case. Passage on realized outcomes implies this positivity up to null sets by conditioning, and positivity supplies a qualifying realization. Whenever two aligned histories have such realizations, the entire prefix and suffix comparison above applies, with the old prices allowed to be different. A measurable choice of an old realization is not needed for an inequality proved pointwise at each such history.
