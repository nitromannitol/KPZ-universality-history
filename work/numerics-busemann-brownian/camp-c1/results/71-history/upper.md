# Upper conditional probability of an ordinary meeting in a reported cell

Keep the [setup](setup.md), [regularity](regularity.md) and [boundary estimates](boundary.md). Use the principal band with radii (H21). In formulas involving $\mathcal H_i$ write $h_i^{\rm obs}$ for its realized observation. Locally put $h=T/8$ with $T=T_i$, $W=W_i$, $A=A_i$, $D=D_i$. The coordinates are $s,X$ of (H3).

**Proposition 3.** For any fixed $\epsilon>0$ we may choose the radii as above and a fixed finite lag $l_0$ such that, for some $\eta>0,C<\infty$,
$$
 \mathbb P_\mu\left\{\#\left\{i\le J-l_0:
       a(h_i^{\rm obs})> C\ell/A_i\right\}>\epsilon J\right\}
       \le C n^{-\eta}.
 \tag{H23}
$$
Here one may count exceptional flags as failures. All sufficiently large $m_0$ and then sufficiently large $D_{\max}$ work and the lag can be taken arbitrarily large after these choices. The constants may use the principal data and $D_0$, independently of $\zeta$.

## 1. Two nested regions

Put
$$
 I=[-h,h],\qquad
 H^-=\{|s|\le3h/4,\ |X|\le1\},\qquad
 H^+=\{|s|\le7h/8,\ |X|\le R_0\}
 \tag{H24}
$$
with $R_0>10$ fixed before $D$. Allow as entry points for $H^+$ the lower time face with $|X|\le R_0+1$, or the two lateral strips $||X|-R_0|\le1$ throughout its time range. For exits use the upper time face and the same lateral strips. Thus first and last vertices of contact with $H^+$ by a path beginning and ending outside it qualify, as do contacts for paths entering or leaving on only one side in time. These statements refer to the appropriate entry or exit, and include modified steps, since one step moves by at most $2/W$ in $X$.

Use the following regularity conditions on $I$, with $\rho_0<1/256$, $\gamma\le b_0/100$. On the lines with coordinates $X\mp R_0$ use $\mathcal K(C_0)$ at window 3. By Proposition 1 the constant $C_0$ is chosen independently of $R_0$. Take
$$
 R_0>10+4(2C_0+4)/b_0 .
$$
Use also $\mathcal K(C_1)$ in the original coordinate at window $R_0+3$. All these tests can hold with a prescribed small loss fraction on the actual realization and arbitrarily high conditional probability as in (H13), by taking the constants sufficiently large in the indicated order. They can be imposed on $[-2T,2T]$ if required.

If there is a completion of the weights in $H^-$ satisfying these tests, the following conclusions hold for **every** replacement inside $H^-$, including any one prescribed modified transition in $c$.

* From any site in $|X|\le2$ at $-h$ to any entry, and from any exit to any site in $|X|\le2$ at $h$, there is a connection of $e\ge-C_1-C_0$ avoiding $H^-$. Indeed for a time face connect directly, outside the time of $H^-$. For a side entry first connect to the station nearest its lateral line at $-15h/16$, and use the translated test from there. The latter connection has diameter at most $(2C_0+3)/b_0$ by (H11) in the translated coordinate and (H12), so stays outside $H^-$. For an exit use the translated test first up to $15h/16$, then the original test to $h$. The durations in all uses are at least $h/16$. The altered step is allowed throughout by Proposition 1, even on a lateral portion well away from the source. All these connections can be taken inside $|X|\le D$ for $D$ sufficiently large by (H11) and the endpoint bounds.
* Every path portion avoiding $H^-$ satisfies (H11) in the corresponding interval. It uses no changed weights from the inner replacement. The alteration option may still be present.

For $l_0$ sufficiently large, each principal descendant box at $i+l_0$ is strictly inside $H^-$ at level $i$. Its time center is within $h/2$ of the level-$i$ center and in units of $X$ its center is within $\epsilon_x/2+o(1)$. Its half-length is $2T_{i+l_0}$ and its width radius is at most $D_{\max} W_{i+l_0}/W_i$ in these units. The geometric decrease suffices. The cells themselves are strictly inside $H^+$.

## 2. A condition visible after a fixed number of levels

On the actual ordinary draw require the tests of Section 1 on $[-2T,2T]$ and (H22). Take $m_0$ sufficiently large after $C_0,C_1,C_*$ of these tests, and $D_{\max}$ sufficiently large after that, with the allowed deterministic losses in (H21) small. These tests will ensure a bound on the location of paths for **every** remaining ordinary filling with meeting in the reported descendant.

Indeed suppose such a filling changes only weights inside the descendant box, and let $Y=F$ or $G$. Starting at its meeting vertex, trace the path to $Y$. Let $p'$ be its last contact with $H^+$ and $p''$ its last contact with the closed level-$i$ box including its uncounted bottom. There is a candidate from $p'$ to $Y$ by a connector of Section 1 to the central site at $h$, a connection to the central station $q_+$ at $2T$ by the original test, and then an optimal old continuation. The normalized score before the continuation is at least $-2C_1-C_0$. All portions after $p'$ on the selected path are available in the old array since they avoid $H^-$. The old continuation prices use the pin of (H22). By optimality of the selected path for the suffix starting at $p'$ and cancellation of the pin,
$$
 e(\pi|_{[p',p'']})+R_Y^\circ(p'')
          \ge -2C_1-C_0+R_Y^\circ(q_+).
$$
Use (H11) on the left path piece in the old array and (H22). Its diameter is bounded by
$$
 \big(3C_1+C_0+\gamma(R_0+1)+2 C_* D^\beta\big)/b_0 .
$$
This covers a portion that might leave the box and then return, since (H11) has no spatial restriction. Starting at $|X|\le R_0+1$, the whole piece lies in $|X|\le C_2 D^\beta$ with $C_2$ independent of $D$. By increasing $m_0$ we can make this strictly inside $|X|\le D$ with an arbitrarily large fixed margin. In particular $p''$ must be at the top.

Consequently on $[T,3T/2]$ the two paths are disjoint and in $|X|\le C_2 D^\beta$. Each is maximizing between its own endpoints. On this interval require also the event of [69, Corollary 2](../69-separation/proof.md), with its deterministic finite list of separated tube pairs. Use at that level the stated construction for the rounded-up integer bound on $C_2 D^\beta$ converted to units of $w_{T/2}$. There are only finitely many such bounds. The two width scales are comparable with constants independent of $D$. The tube enlargement in that corollary is fixed in its own units, so $m_0$ sufficiently large places all the tubes within the fresh box. The number of tests has a fixed upper bound. This word event uses the original array on $[T,3T/2]$, which is unaltered by the descendant. Its product error can be chosen sufficiently small after fixing the box radii to use Section 4 of Proposition 1's proof on the time strips separated from the center. The two paths of every such remaining ordinary filling now occupy a listed pair in the half-radius interiors.

Let $\mathcal T_i$ denote the conjunction of the required events in the original draw, with ordinary flag, omitting the deterministic indices lost above. For any desired small $\delta>0$ the parameter choices can be made so that
$$
 \mathbb P_\mu\big\{\#\{0\le i\le J-l_0:\mathcal T_i^c\}>\delta J\big\}
        \le C n^{-D_0}.
$$
Define $\mathcal D_i=\{\mathbb P_\mu(\mathcal T_i\mid\mathcal H_{i+l_0})>0\}$, taken empty on the exceptional flag. This event contains $\mathcal T_i$ up to null sets. At a passing finer history there exists an old completion as used above for almost every such history by (H6). Thus the conclusions of Section 2 hold for almost every ordinary draw on $\mathcal D_i$. The earlier use of the larger box in (H22) is only through that old realization.

## 3. Conditional estimate

On the ordinary flag,
$$
 a(h_i^{\rm obs})\,\mathbb P_\mu(\mathcal D_i\mid\mathcal H_i)
                      \le C\ell/A_i .
 \tag{H25}
$$
In fact start from a fixed reported cell, bin and exterior, under the fresh product measure *before* requiring (H6). Consider a given listed pair, conditioning on all weights except the interiors of its two full tubes on their common time interval, counting the entire tubes including their spatial boundaries and omitting the first time cut. On occupation as above the terminal heights equal the two restricted maxima through the respective tubes. Initial and continuation rewards at the two cuts are fixed by the conditioning, since those cuts are common to both tubes. Each chosen path lies in the smaller tube throughout. Holding the right tube fixed, the reported difference bin requires the left restricted maximum to lie in an interval of length $\ell$ with interior attainment. (K16) of [67](../67-kernels/density.md) bounds the conditional probability by $C\ell/A_i$. Plane subtraction changes only deterministic endpoint rewards. The tube parameters are fixed, its margin is a positive fraction of $W_i$, and its duration is comparable with $T_i$ with constants fixed after the lists. One may include both assignments of the tubes. Sum over the bounded list. We used neither the conditioned success law nor the event of good separation to bound the probability of this larger occupation test. The implication under $\mathcal D_i$ and the success law in (H6) give (H25).

In each residue class modulo $l_0$, the variables
$$
 \mathbf1_{\mathcal D_i^c}-\mathbb P_\mu(\mathcal D_i^c\mid\mathcal H_i)
$$
are centered martingale differences of absolute value at most one for the filtration taken at successive indices of the class, with the last report included. The sum over all classes exceeds any fixed multiple of $J$ in absolute value with probability at most $2l_0\exp(-cJ/l_0)$ for large $J$, by the exponential martingale bound and a union over the classes. For instance, convexity on $[-1,1]$ bounds each conditional exponential moment at parameter $u$ by $\cosh u\le e^{u^2/2}$. Multiply successively and use exponential Markov at a fixed small $u$ of the appropriate sign. Choose $\delta$ and the deviation fraction less than $\epsilon/8$. Outside the two errors, $\sum_i\mathbb P_\mu(\mathcal D_i^c\mid\mathcal H_i)\le\epsilon J/4$. Thus apart from fewer than $\epsilon J$ indices the conditional probability in (H25) is at least $1/2$. This proves (H23) since $l_0$ is fixed and $J\ge c\log n$.

