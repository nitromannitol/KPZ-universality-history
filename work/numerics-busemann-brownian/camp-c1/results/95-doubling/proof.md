# Doubling of the variation of the contact direction away from zero slope

## Statement

Use the i.i.d. hypotheses and the shape $f(v)=g(v,1-v)$ of [93](../93-bounded/proof.md), with a nonconstant bounded weight and upper atom mass below directed site criticality. Put
$$
 b(d)=\max_{0\le v\le1}\{f(v)-dv\},\qquad
 I_d=\arg\max_{0\le v\le1}\{f(v)-dv\},\qquad
 m(d,r)=\operatorname{diam}\bigcup_{|h|\le r} I_{d+h}.
$$
The slope label is $d=p-q(p)$ and $p=b(d)+d$. Write $\nu$ for the image of Lebesgue measure on $(0,1)$ by $f'$. By [93, Theorem 1](../93-bounded/proof.md), the continuity and monotonicity of $f'$ give $m(d,r)=\nu([d-r,d+r])$. The axis estimates in that proof give interior contacts for every finite $d$, and $m(d,r)\ge c r^2$ locally uniformly for $0<r\le1$. In particular $\nu$ has full support.

**Theorem 1.** On each compact set of labels in $\mathbb R\setminus\{0\}$ there is $C<\infty$ such that
$$
                      m(d,2r)\le C m(d,r) \qquad (0<r\le1). \tag{D1}
$$
All $I_d$ there are singletons. In particular the shape has no nonhorizontal linear pieces. For some $0<\alpha\le\beta<\infty$ and constants $c,C>0$ there,
$$
 c u^\beta m(d,r)\le m(e,ur)\le C u^\alpha m(d,r)
 \quad(0<u\le1,\ |d-e|\le r,\ 0<r\le r_0). \tag{D2}
$$
Here $r_0>0$ is small enough to keep the enlarged intervals away from zero. The constants can depend on the compact set and the law.

The proof uses the row height bound (BL2) of [93](../93-bounded/proof.md) and the signed line integral (AR4) of [94](../94-rectangles/proof.md). We first use the positive correction in (AR4) to get both tails of every limiting increment. Suppose the ratio in (D1) is very large. The small inner mass keeps heights tight at slope $d$ over arbitrarily many slabs. The large outer mass forces a path across a transverse interval in one slab at a bounded cost. These facts give a positive probability of a strict loss for all paths from a prescribed interval. Repeating the loss in one of many disjoint groups of slabs makes each of the groups influence a single bounded test. Orthogonality yields a contradiction.

## 1. Both tails of an increment

Use $Z_k,J_j$ as in [94](../94-rectangles/proof.md). For $d$ in a compact set away from zero and each $M<\infty$, there are $\delta>0$ and $k_0$ such that
$$
 \min\{\mathbb P(Z_k>M\sqrt k),\mathbb P(Z_k<-M\sqrt k)\}\ge\delta\qquad(k\ge k_0).
 \tag{D3}
$$
To see this, write $Y=Z_k/\sqrt k$ and use the test $\varphi(Y)$ for a nondecreasing bounded $C^2$ function with bounded first and second derivatives. Sum (AR4) over $0\le j<k$ and divide by $\sqrt k$. The right side is nonnegative. Only $l=0,k$ occur and both signs are positive when present. At $1\le j<k$ the argument in the integral is $Y-J_0/\sqrt k$, and at $j=0$ it is $Y-s J_0/\sqrt k$ for $0\le s\le1$. Taylor expansion gives
$$
 0\le \mathbb E[Y\varphi(Y)]-
   \frac1k\mathbb E\!\left[J_0\Big(\sum_{j=0}^{k-1}J_j\Big)\varphi'(Y)\right]+O(k^{-1/2}).
$$
The half correction at $j=0$ costs $O(1/k)$. The other error uses bounded third moments from (BL1). The average inside can be replaced by $d$ at cost $O(k^{-1/2})$ by the $L^2$ bound on $Y$. Finally $\mathbb E[J_0\varphi'(Y)]-d\mathbb E\varphi'(Y)=o(1)$ uniformly. Average its translates over $0\le j<L=\lfloor\sqrt k\rfloor$, replacing the translated $Y$ by $Y$ at cost $O(\sqrt{L/k})$ by (BL1) on the two ends. Then the centered average of the $J_j$ costs $O(L^{-1/2})$.

Along any subsequence with $k\to\infty$, extract a further subsequence with $d\to d_*\ne0$ and $Y$ converging in law to $Y_*$. Bounded second moments give
$$
             \mathbb E[Y_*\varphi(Y_*)]\ge d_*^2\mathbb E\varphi'(Y_*).
$$
If the essential supremum were finite, say $a$, take $\varphi$ zero below $a-\epsilon$, with $0\le\varphi'\le1$ nondecreasing on $(-\infty,a]$ and strictly positive on $(a-\epsilon,a]$, and flatten it smoothly above $a$. On the support $\varphi\le\epsilon\varphi'$. For $\epsilon(1+|a|)<d_*^2$ this contradicts the inequality. The reflected variable satisfies the same inequality by using $-\varphi(-\,\cdot\,)$. This proves (D3) by subsequences and open set convergence bounds.

## 2. Coordinates and estimates along a hypothetical failure

Suppose (D1) fails. Choose a sequence of $d,r$ with $d$ in the specified compact set and $m(d,r)/m(d,2r)\to0$. Necessarily $r\to0$. In the rest of the proof put
$$
 A=r^{-1},\qquad W=A^2,\qquad R=m(d,2r),\qquad N=W/R,\qquad v\in I_d.
$$
For **any fixed** $K<\infty$ we have $t m(d,r)\le W$ for all integers $0\le t\le K N$ eventually. The constants in the following estimates are independent of $K$, with just the threshold along the sequence allowed to depend on $K$.

Use coordinates $(i,t)$ for the vertex $(i,t-i)$. A path increases time by one and station by zero or one. Write $u=i-vt$ for transverse coordinate, and $\Delta u$ for the change of $u$ along a path. Write
$$
 R_e(\pi)=\sum_{z\in\pi\text{ except end}}\omega_z-e\,\Delta i-b(e)\Delta t,\qquad
 P_e(i,t)=B^{p(e)}((i,t-i),0)+ei+b(e)t.
$$
Here $p(e)=e+b(e)$. A slab $[s,t]$ uses weights at times $s,\ldots,t-1$. The difference $P_e(i,s)-P_e(j,t)$ dominates $R_e$ from $(i,s)$ to $(j,t)$, with equality along every recovering path. Differences within time $t$ are independent of these slab weights by the directional limit, and all centered differences are stationary under joint spacetime translation. In positive station order the profile increments have the reflected indexing of $Z$ in §1. In particular (D3) applies to both signs of any increment over $k$ steps.

For $|e-d|\le r/2$, $l\ge1$, integers $s,i$, $L\ge1$, $0\le t\le K N$, we have
$$
 \begin{split}
 \Big\|\max_{|j-i|\le L}|P_e(j,s)-P_e(i,s)|\Big\|_l &\le C l\sqrt L,\\
 \|P_e(i,s)-P_e(i+\lfloor vt\rfloor,s+t)\|_l&\le C l^4 A.
 \end{split}\tag{D4}
$$
The first bound follows by writing a single increment as two axis blocks and applying the dyadic maximum argument of (BL3). For the second, choose $v_e\in I_e$. The map $e\mapsto p(e)$ has secants bounded above and away from zero on a slightly larger compact, since $1-v_e$ is bounded away from zero there. The ratios $v_e/(1-v_e)$ vary by at most $C m(d,r)$ over $|e-d|\le r$. Hence (BL2) with horizontal half-width $c r$ applies to the displacement of time $t$ at speed $v_e$, with a bounded rounding error by (BL1). Replacing $v_e$ by $v$ costs at most $C l\sqrt{1+t m(d,r)}$ by the first bound. This proves (D4).

For fixed end times $s,s+t$ and start interval $|u-x|\le H W$, $H\ge1$ fixed, we have for some $\kappa>0$
$$
 \left\|\left(\sup_\pi\left\{\frac{R_d(\pi)}A+\kappa\frac{|\Delta u|}W\right\}\right)^+\right\|_l
                  \le C_{H,l}. \tag{D5}
$$
Indeed use $e=d-r/2$ for positive $\Delta u$ and $e=d+r/2$ otherwise. The identity is
$$
 R_d(\pi)=R_e(\pi)+(e-d)\Delta u+
             t[b(e)-b(d)+(e-d)v].
$$
The last bracket lies in $[0, r m(d,r)]$ by the contact bounds. Use domination at $e$, starting in (D4) at the integer nearest $x+vs$, and bound the initial and final profile changes by the first line of (D4). On $|\Delta u|\le L W$ the latter changes divided by $A$ cost at most $C_l\sqrt{1+H+L}$. Thus $\kappa=1/4$ works by summing the positive parts over $L=2^j$ on shells $L/2<|\Delta u|/W\le L$ and the central interval. For example use the $4l$ moment of the change against a threshold $cL$ to bound its excess in $l$-norm by $C_{H,l} L^{-1}$ for large $L$.

From a fixed start, for each such time length, with probability at least $3/4$ there is a path satisfying
$$
                 R_d(\pi)\ge-H_0 A,\qquad |\Delta u|\le H_0 W \tag{D6}
$$
for a choice of $H_0$ depending only on the compact set and law. In fact the maximum of $|\Delta u|/W$ at the final time over the recovering paths has bounded moments of every order. To see this, subtract the terminal profile at the nominal stop from the path equality, and use (D4) for the centered difference between start and nominal stop. The terminal increment minus $\kappa A|\Delta u|/(2W)$ has positive part at most $A$ times a variable bounded in every norm by the same shell sum. Combining with (D5) proves the deviation assertion and the lower score assertion. The same existence statement holds to a fixed end backwards, on increasing $H_0$. Reverse the spacetime coordinates about that end. The reversed score counts the other endpoint, changing the sum by at most the diameter of the weight support. Equivalently the reversed search can count the end of each reversed step so that the original slab convention on weights is retained. Its success depends only on the original half-open slab.

### Extending a piece to both ends of a slab

Suppose we search over paths with both times in $[0,t]$, start $|u-x|\le H W$, and require $R_d>h A$. We may also require $\Delta u$ to lie in a specified interval $J$. If the search has probability $\eta$, a search **from time zero to time $t$** with start bound $(H+H_0) W$, threshold $(h-2H_0)A$ and interval enlarged by $2H_0 W$ at each end has probability at least $\eta/2$.

Indeed on success select a qualifying path with latest starting time. Given a particular starting time, the event of selecting any particular such path can be decided from this time onwards. With conditional probability at least $3/4$ prepend (D6) to time zero. Now make a new search from zero with the correspondingly enlarged bounds and free ending time. On success choose a qualifying path with earliest ending time. At a proposed ending time the choice uses only earlier weights. With conditional probability at least $3/4$ append (D6). Since $(3/4)^2>1/2$ the claim follows. The second search does not use the first selection rule. These arguments use finite sets of paths and deterministic tie rules. Zero length pieces are allowed.

In particular the positive part of the supremum of $R_d/A$ over all pieces with start in this interval and both times arbitrary in $[0,t]$ has bounded moments $C_{H,l}$ by (D5). One can also bound the supremum with a penalty for $|\Delta u|$ by extending with that penalty, since each added piece changes the penalty by at most a constant.

## 3. A necessary displacement at bounded cost

There are fixed $K,H,M<\infty$ and $c_0,\eta>0$ such that at $T=\lceil K N\rceil$, eventually along this sequence, with probability at least $\eta$ there is a path through $[0,T]$ with
$$
 |i_{\rm start}|\le H W,\qquad c_0 W\le|\Delta u|\le H W,\qquad
                       R_d(\pi)>-M A. \tag{D7}
$$
It is important that none of these constants require an upper bound on the mass of any interval beyond $[d-r,d+r]$.

Take $D>10(1+H_0)$ fixed. For $\sigma\in\{-1,1\}$ and $j\ge0$ let $C_j^\sigma$ be the supremum of $R_d/A$ over pieces in $[0,T]$ starting with $|u-\sigma jD W|\le1$ and ending with $|u-\sigma(j+1)D W|\le1$. The empty supremum is $-\infty$. Let $U_j^\sigma$ be the nonnegative supremum from the same starts with unrestricted end, including zero length. By §2 the $U_j^\sigma$ have uniformly bounded moments of every order, independently of $K$ once the sequence is sufficiently far along. If for some $j,\sigma$,
$$
                    \mathbb P(C_j^\sigma>-M_0)\ge\epsilon, \tag{D8}
$$
the extension in §2 gives (D7) by translating the start interval by an integer. Indeed the original displacement differs from $\sigma D W$ by at most two. Here $M_0=20D$, $M=M_0+2H_0$, and we choose $\epsilon>0$ sufficiently small below.

Suppose all probabilities in (D8) are smaller. Put $Y_j^\sigma=(C_j^\sigma+M_0)^+$. Then $\mathbb E Y_j^\sigma\le D$ by Cauchy–Schwarz with $U_j^\sigma+M_0$ and small enough $\epsilon$. We claim
$$
 \mathbb E\left(\max_{\pi:\ (0,0)\to(\cdot,T)}
       \left\{ R_d(\pi)/A+5|\Delta u|/W\right\}\right)^+\le C_*,
 \tag{D9}
$$
with $C_*$ independent of $K$.

For terminal sign $\sigma$ and $q=\lfloor|\Delta u|/(D W)\rfloor$, cut the path at its successive first crossings of $\sigma j D W$ for $1\le j\le q$. Increments in $u$ have absolute value at most one. The $q$ complete pieces and last remainder have disjoint sets of charged vertices. For each fixed $q,\sigma$, the probability that a path in this class beats any strict threshold in (D9) is bounded by the probability that
$$
       -M_0 q+5(q+1)D+\sum_{j=0}^{q-1}\widehat Y_j^\sigma+
                           \widehat U_q^\sigma
$$
beats it, where hats use mutually independent copies. This follows by the paired disjoint occurrence bound of [92, Lemma 4.2](../92-full/tex/paths.tex). In detail, test finitely many rational lower thresholds on the $q+1$ contributions whose sum with the deterministic terms is above the requested threshold. A negative threshold for a nonnegative variable needs no certificate. For each tuple, the pieces certify these increasing events disjointly. To separate the first copy, apply the paired bound with the disjoint occurrence of the remaining tests as its second event for each tuple. Condition on the first copy, retain the qualifying tuples and repeat. Binary truncation from below passes to strict tests as in the cited lemma, followed by increasing the finite lists to all such tuples. This gives the asserted tail bound also when the last piece is empty.

The centered sum of the independent $Y$ variables has sixth moment at most $C(1+q)^3$ by expanding and omitting terms containing a singleton index. The same bound holds on adding the last $U$ after centering it. The deterministic and mean terms sum to at most $-10 q D$ for large $q$. Thus the positive part has expectation at most $C(1+q)^{-2}$ by comparison with the sixth power divided by $(10qD)^5$. The bounded $q$ terms have bounded positive parts in first norm. Sum over $q$ and signs to get (D9).

To contradict (D9), choose $e=d+4r$ or $d-4r$ so that
$$
              b(e)-b(d)+(e-d)v\ge r R.
$$
Indeed the two extreme contacts at $d\pm 2r$ are separated by $R$. At least one is distant from $v$ by $R/2$, and its supporting line for $b$ gives the bound over the further distance $2r$. Let $j_0=\lfloor v T\rfloor$. By recovery at $e$ and centering,
$$
 T[b(e)-b(d)+(e-d)v]
  =\mathbb E\max_{\pi:\ (0,0)\to(j,T)}
   \{R_d(\pi)-(e-d)\Delta u+P_e(j,T)-P_e(j_0,T)\},
$$
where the maximum includes the choice of $j$. The positive part of the supremum over $j$ of $|P_e(j,T)-P_e(j_0,T)|-r|j-vT|$ has mean at most $C A$ by the same shell sum as in (D5), using just the spatial estimate in (D4) which holds on any compact set of slopes. The right side is therefore at most $(C+C_*)A$. The left side is at least $K A$. Choose $K$ larger than this constant and then go sufficiently far along the sequence. This proves (D7).

## 4. A strict loss throughout a prescribed start interval

We prove that for some $\gamma>0$ and each fixed $L>0$ there is $p_L>0$ such that eventually
$$
 \mathbb P\{\text{every path through }[0,T]\text{ from } |i|\le L W
                   \text{ has }R_d\le-\gamma A\}\ge p_L. \tag{D10}
$$
This event uses only weights of the slab. It is decreasing in them. For independent real weights, the probability of an intersection of finitely many decreasing events is at least the product of the probabilities. This follows in one coordinate by taking two independent copies and multiplying the two differences of decreasing functions, and in any finite product by conditioning and induction. Thus it suffices to find a single interval $|i|\le\gamma W$ with this property at loss $\gamma A$. Cover larger intervals using a bounded number of integer translates. This reasoning applies to intervals with arbitrary real centers.

Suppose this single interval assertion fails. On a subsequence there are $\epsilon_n\downarrow0$ such that with probability tending to one a path through the slab from $|i|\le\epsilon_n W$ has $R_d>-\epsilon_n A$. We may enlarge $\epsilon_n$ so $\epsilon_n W\to\infty$. Choose a maximizing path from that interval using just the slab, with a deterministic rule. Put $a=\lfloor vT\rfloor$, let $y$ denote its final station, and set $D_n=(y-a)/W$. By (D5) and the high probability assertion the $D_n$ are tight. We claim
$$
                                 D_n\to0\quad\text{in probability}. \tag{D11}
$$

For any fixed $k$ use $k$ successive independent slabs of duration $T$. At each stage choose by the same rule shifted by the previous end, starting with center zero. Conditional on the past the displacement relative to that center has the same law. The final station is $Y_k=ka+W\sum_{j=1}^k D_{n,j}$ with independent copies of $D_n$. With probability tending to one all the scores exceed $-\epsilon_n A$. The chosen starts need not match the previous ends. Apply domination by $P_d$ on each segment. The discrepancy in the summed inequalities at each cut is bounded by the oscillation of $P_d$ over $\epsilon_n W$ about the previous end. That center is selected using only earlier slabs. Within-time profile differences are independent of them. Thus by (D4) the sum of the $k$ discrepancies divided by $A$ tends to zero in probability. Consequently
$$
 \frac{P_d(0,0)-P_d(ka,kT)}A
       \ \ge\ \frac{P_d(Y_k,kT)-P_d(ka,kT)}A-o_{\mathbb P}(1).
 \tag{D12}
$$
The left side has second moment bounded by a common constant in the limit for **all fixed $k$**, since the rounding error in the station is at most $k$ and (D4) applies to arbitrary fixed multiples of $N$.

Along a subsequence with $D_n\Rightarrow D_\infty$, take a fixed $B>0$. On $|\sum D_{n,j}|>B$, conditional on the slabs, the right increment before the error exceeds $\sqrt B$ with probability at least a fixed $\delta>0$ by (D3) at $M=1$ and independence at the last cut. By (D12) and Chebyshev,
$$
      \mathbb P\{|\textstyle\sum_{j=1}^k D_{\infty,j}|>B\}\le C/B
$$
for independent copies, with a constant independent of $k$. This uses the open set bound under weak convergence. The partial sums of independent copies are therefore tight. They must have zero increments almost surely. Indeed the characteristic functions of the sums are uniformly continuous at zero as a family by tightness. Hence the one-step characteristic function has modulus one near zero, or its powers would tend to zero at some point in every neighborhood of zero. Equality of modulus forces the variable to be constant by using a countable set of frequencies tending to zero, and tightness forces that constant to be zero. This proves (D11).

### The terminal profile cannot give an extra gain

Let $\mathcal S$ be the slab data, put $P=P_d$, and define
$$
             U_i=A^{-1}\mathbb E[P(i,0)-P(i+a,T)\mid\mathcal S].
$$
These conditional means use the centered profile. Each has mean zero. We claim for each fixed $H'<\infty$
$$
                   \max_{|i|\le H' W}|U_i|\longrightarrow0
                           \quad\text{in probability}. \tag{D13}
$$
First fix any deterministic center $i$ (it may vary with the sequence). Use the near-zero path in its translated interval on success. Conditional on the slab its terminal increment relative to $i+a$ has mean zero. At the start the error in conditional expectation is at most
$$
 A^{-1}\mathbb E\!\left[\max_{|j-i|\le\epsilon_n W}
       |P(j,0)-P(i,0)|\ \middle|\ \mathcal S\right],
$$
which tends to zero in first norm. Thus $U_i^-\to0$ in probability and then in first norm by (D4). Since it is centered, $U_i\to0$ in first norm. For a grid of mesh $\theta W$ in the displayed interval, the maximum variation from the closest grid point has fourth norm at most $C_{H'}\theta^{1/4}$ for $W$ large at fixed $0<\theta\le1$. Use conditional Jensen, (D4) at the two ends and sum fourth powers over $O_{H'}(\theta^{-1})$ grid points. First passing to the limit on the fixed grid and then taking $\theta\downarrow0$ proves (D13).

Now on (D7) choose one such path by the slab data, from $i$ to $y_1$. Enlarge the constant $H'$ to contain all possible starts with room to spare. Take a deterministic grid as above. At each grid center choose the near-zero path by the preceding rule. For fixed $\theta<c_0/8$, with probability tending to one all of these finitely many paths have score greater than $-\epsilon_n A$ and endpoints within $c_0 W/8$ of their centers plus $a$, by (D11). Denote by $i',y_0$ the start and end belonging to the grid center nearest $i$. Then $|i-i'|\le 2\theta W$ eventually and
$$
                        |y_1-y_0|\ge c_0 W/2 .
$$
Compare the two path inequalities at $i$, allowing the start error $|P(i',0)-P(i,0)|$. Put
$$
 L_\theta=A^{-1}\mathbb E\!\left[\max_{\substack{|j|,|j'|\le H' W\\
                                      |j-j'|\le2\theta W}}
                 |P(j,0)-P(j',0)|\ \middle|\ \mathcal S\right].
$$
As before $\limsup\mathbb E L_\theta\le C_{H'}\theta^{1/4}$. On the stated event the conditional expectation of the better score gives
$$
 U_i\ge -\epsilon_n-L_\theta+
    \mathbb E\!\left[\left(\frac{P(y_1,T)-P(y_0,T)}A-M\right)^+
                                   \middle|\mathcal S\right].
$$
Here the increment from $i+a$ to $y_0$ has conditional mean zero and the maximum of $-\epsilon_n$ and a second value is at least $-\epsilon_n$ plus the positive part of that value. By (D3) at $(M+1)\sqrt{2/c_0}$ the last term is at least a fixed $\delta_0>0$. Choose $\theta$ small enough that the probability $L_\theta>\delta_0/4$ has upper limit less than $\eta/2$. This contradicts (D13) since (D7) has probability at least $\eta$. Thus (D10) holds.

## 5. Independent slab groups

Fix an integer $B\ge1$, then $k\ge1$, and let $t_*=k B T$, $j_*=\lfloor vt_*\rfloor$. For each of the $k$ groups of $B$ slabs of duration $T$, write $s,s+B T$ for its two cuts. Consider
$$
 X=A^{-1}\big(P(0,0)-P(j_*,t_*)\big)
   =\max_{\pi:(0,0)\to(j,t_*)}
       A^{-1}\big(R_d(\pi)+P(j,t_*)-P(j_*,t_*)\big)
$$
including all choices of $j$. There is a fixed $C_0$ such that eventually
$\mathbb P(X\ge-C_0)\ge9/10$. The constant is independent of $B,k$ by (D4).

Here are bounds involving only data **outside** the specified group. With probability at least $9/10$ all the following hold, where we use units $W$ for transverse positions and divide scores by $A$.
* Every prefix from $(0,0)$ to time $s$ ending at transverse position $x$ has score at most $C_1-\kappa |x|$.
* Every suffix from time $s+B T$ starting at transverse position $y$, including the terminal adjustment $(P(j,t_*)-P(j_*,t_*))/A$, has adjusted score at most $C_1(1+|y|)^{2/3}$.

In these statements a position at station $i$ and time $t$ is $(i-vt)/W$. For the prefix use (D5). For the suffix apply (D5) to starts in each unit interval indexed by $l\in\mathbb Z$, with allowed upper bound $C(1+|l|)^{1/8}$ before subtracting $\kappa$ times the absolute displacement. The error probabilities sum to as little as desired by high moments. Simultaneously the absolute terminal adjustment at every final position $z$ is at most $C(1+|z|)^{2/3}$ by (D4) on dyadic shells, again with arbitrarily small exceptional probability. Combine these estimates using $\sup_{w\ge0}(Cw^{2/3}-\kappa w)<\infty$. These arguments allow empty time intervals. The constants depend on neither $B$ nor $k$. The event as stated uses ordinary scores on the exterior intervals and differences at $t_*$. The latter are functions only of weights from $t_*$ onwards. Thus the event is independent of the group.

In each slab of the group require that every path from position $w$ to position $z$ have score at most
$$
                    C_2(1+|w|)^{1/8}-\kappa|z-w|.
 \tag{D14}
$$
This has probability at least $1/2$ for fixed $C_2$ by the unit interval sum just used. In addition require that from $|w|\le L$ every score be at most $-\gamma$ as in (D10). Both events are decreasing, including for the fractional translation of the tube at the start of a slab. The countable constraints can be exhausted by finite sets. Thus their intersection throughout the group, denoted $E$, has probability at least $(p_L/2)^B$. Events for distinct groups are independent.

On the good exterior event and $E$, for any complete path let $w_0=x,\ldots,w_B=y$ be the positions at the group cuts and put $D'=|x|+\sum_{l=1}^B|w_l-w_{l-1}|$. The total adjusted score is at most
$$
              C_1-\kappa D'+B C_2(1+D')^{1/8}
                       +C_1(1+D')^{2/3}.
$$
Take $L=C_3 B^{8/7}$ with $C_3$ sufficiently large. For $D'\ge L$ the last display is less than $-C_0-1$. For $D'< L$ the strict loss in every slab bounds the total by
$$
                         C_1-B\gamma+C_1(1+L)^{2/3}.
$$
Since $16/21<1$, fix $B$ large enough for this also to be below $-C_0-1$. In particular for each of the $k$ group events $E_l$ we have
$$
   \mathbb P(X\ge-C_0\mid E_l)\le1/10,\qquad
   \mathbb P(E_l)\ge p_*=(p_L/2)^B>0 .
$$
The thresholds in the sequence can depend on this fixed $B$ and on $k$.

The centered indicators of these group events are pairwise orthogonal. Each has nonzero variance by the probability bounds. Project $\mathbf1_{\{X\ge-C_0\}}$ on their normalized versions. The squared norm is at least $k(4/5)^2 p_*$, which exceeds one for a sufficiently large **fixed** $k$. This is the required contradiction.

## 6. Shape consequences and remaining restriction

We have proved (D1). To see the upper decay in (D2), for a small radius $s$ the interval of radius $s/8$ about $e+3s/4$ is outside the central closed half interval and inside the interval of radius $s$ about $e$. Four doublings about this new center cover the original interval. Work throughout on a slightly larger compact avoiding zero. Thus the half interval has at most a fixed fraction strictly below one of the mass. Iteration gives a power upper bound. Iterating (D1) itself gives the power lower bound. The intervals at $e$ and $d$ with radius $r$ have comparable mass by inclusion in twice the radius and (D1), which completes (D2). In particular $\nu$ has no atoms away from zero, so $\# I_d=1$ there. This proves Theorem 1.

The proof requires (D3). At $d=0$ the inequality of §1 only bounds $\mathbb E[Y_*\varphi(Y_*)]$ below by zero, which already follows from centering and monotonicity. The proof does not preclude a horizontal facet. No convergence of the mass correction or Gaussian limit for general bounded laws has been used or established here.
