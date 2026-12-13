# Almost linear interval probabilities on a controlled slab

Use [167](../167-sideways/proof.md) and [169](../169-available/proof.md) with their hypotheses and notation. In particular we assume **(UM1)** in addition to the original weight assumptions. For $R,D_z\ge2$, $Y$ denotes the centered maximum between nonempty lists in $|x|\le R$ at two specified cuts $T$ apart, in units $A=A_T$, subtracting the largest offset of each list. The lists and their real offsets are fixed before sampling this slab. Let $U$ be (SW1).

**Theorem 1.** For some $\lambda>0$, every $0<\epsilon<1$, each $|z|\le D_z$, all sufficiently large $T$ and $T^{-\lambda}\le s\le1$ we have
$$
 \begin{aligned}
     \mathbb P\{U\le H,\ |Y-z|\le s\}
                                      &\le C_\epsilon s^{1-\epsilon},\\
     \mathbb P\{G,\ U\le H_*+1,\ |Y-z|<s\}
                                      &\ge c_\epsilon s^{1+\epsilon}.
 \end{aligned}                                                \tag{IB1}
$$
Here $H>1$ is any fixed constant. In the second line $H_*$ and the side event $G$ are from 167. Thus that line includes (SW3) on every path piece, and for lists in windows of radius $\nu$ inside the given window, (SW4) on the entire pair of windows. The threshold exponent $\lambda$ is independent of all the fixed geometric data, target range, cutoff level and $\epsilon$, for the given model, compact and position exponent $a$. The constants and minimum $T$ may depend on those data.

The restriction on the upper probability will be part of an acceptance test for constrained connections. Section 4 proves the resulting upper bound in the setting of [106, Lemma 1](../106-connections/proof.md). The lower assertion gives the prescription in 106 §2 with the power envelope (SW3) in place of the logarithmic one.

## 1. The cutoff and a single change

We adapt the comparison of [105 §§4–5](../105-probabilities/proof.md). In the upper proof use $G$ equal to the whole space. In the lower proof use the indicated $G$ and $H=H_*$. In both proofs put
$$
  Y_*=\max(Y,-D_z-2),\qquad w_0=\min(1,(H+1-U)^+),\qquad
  w_*=\mathbf1_G w_0^q,\qquad P(s)=\mathbb E[w_*\mathbf1_{\{|Y_*-z|\le s\}}]
$$
for a fixed large integer $q$. Use the tests, conditional probabilities $p_i$ and single replacements of 169. In particular $f_0=F/A$, $F=A_{\lfloor T/M\rfloor}$ and the test index $i$ specifies one of the central intervals and a short bin. All changes leave $G$ unchanged. Superscript $i$ denotes a single replacement, and we can also use a second such replacement independently on the same conditional data.

For any fixed $N$ there are a logarithmic power $L_M=C(\log(2M))^P$ and a power threshold $T\ge C M^{P'}$ such that with failure probability $O(M^{-N})$, simultaneously over the tests,
$$
                |Y_*^i-Y_*|+|w_0^i-w_0|\le f_0 L_M.        \tag{IB2}
$$
The threshold power $P'$ can depend on $N$ and the model parameters including $a$, and be taken independent of the fixed geometric constants and $D_z,H$. To see this first require
$$
        R_d(\pi)/A+2b\operatorname{diam}_x\pi
                  \le M^{P_1}+(1+|x_{\rm start}|)^a         \tag{IB3}
$$
for all pieces in all the arrays. By (PP2) of [145](../145-power-passage/proof.md) the summed failure bound per array is at most $C (M^{P_1})^{-3+1/a}$, by summing the order-three tail on the unit strips. Take $P_1$ large for the indicated error, including a union over at most $C M^2$ arrays. For any attaining path for $Y>-D_z-2$ the bare score is then bounded below by $-(D_z+2)A$ and the diameter by $C M^{P_1}$. For a piece attaining $U>H$ we similarly get
$$
                b\operatorname{diam}_x\pi+
                          3(1+|x_{\rm start}|)^a\le M^{P_1}
$$
using $K_0=4$ in (SW1). Its score is at least $-bA\operatorname{diam}_x\pi$. In both cases all subpieces have score at least $-C M^{P_1} A$ by subtracting the complementary upper bounds from (IB3), using subadditivity of the power $a$.

Now $C M^{P_1} A\le F^{5/4}$ after enlarging the power threshold, by $A/F\le C M^{1/2}$ and $F\ge c(T/M)^{1/4}$. Use [168](../168-replacement/proof.md) over all replacements, with extra powers of $M$ for the union. On a strict change compare from the larger clipped statistic or from the larger cutoff value $U$ when the weight changes. The path in the other array keeps both endpoints, so the displacement, starting term and exterior offsets are unchanged. Both clippings are Lipschitz. This proves (IB2). The two roundings have comparable $F,w$ and the lower bound for (RP1) holds for the larger $F$ also.

Take $\sigma=\xi/4$. For large $M$, $f_0 L_M\le M^{-\sigma}$. For any desired $N$, choosing $q$ sufficiently large gives on the good event
$$
            |w_*^i-w_*|\le C_q M^{-\sigma/2}w_*+
                                                   C_q M^{-N-10}. \tag{IB4}
$$
If $w_0\ge M^{-\sigma/2}$ this is the relative bound on the change of the power. Otherwise use that both powers are at most $(2M^{-\sigma/2})^q$. This includes zero weight. For all subsequent errors $O(M^{-N})$ we use (IB2), (AV6), (AV7) with at least $N+10$ in place of $N$.

## 2. Conditional covariance

Let $\mathbb E_i$ denote conditioning on the exterior of tube $i$ and the revealed indices and weights in that tube of 169 §2. Thus the other variables in the tube are independent with the same interval-conditioned law. Put
$$
 w_{-i}=\mathbb E_i w_*,\qquad
 J(t)=\frac1M\sum_i\mathbb E[
                   w_{-i}(\mathbf1_{H_i}-p_i)\mathbf1_{\{Y_*>t\}}].
$$
Here $p_i=\mathbb E_i\mathbf1_{H_i}$. Each term is nonnegative by product positive association of increasing events on every such conditional space. We claim for some $\tau>0$ independent of the fixed geometric parameters and $N$, and $0<r\le1$,
$$
 \begin{aligned}
  \sup_{|t-z|,|t'-z|\le r}|J(t)-J(t')|
       &\le C M^{-\tau}P(2r)+O(M^{-N})         && (r\ge f_0 L_M),\\
  \int_{z-r}^{z+r}J(t)\,dt
       &\le C f_0 L_M P(2r)+O(M^{-N})          && (r\ge f_0 L_M),\\
  \int_{z-r}^{z+r}J(t)\,dt
       &\ge c f_0 P(r/2)-O(M^{-N})             && (r\ge 2 f_0).
 \end{aligned}                                                \tag{IB5}
$$
We can enlarge $L_M$ and the power threshold at each step.

For the first bound, in the difference replace $w_{-i}$ by $w_*$. The resulting expression is bounded by $M^{-\xi/4} P(r)+O(M^{-N})$ by (AV7). The cost of replacement is at most
$$
          \frac1M\sum_i\mathbb E\left[
          |w_*^i-w_*|\mathbf1_{\{|Y_*-z|\le r\}}\right]
 \ \le\ \frac2M\sum_i\mathbb E\left[
          (w_*^i-w_*)^+\mathbf1_{\{|Y_*-z|\le2r\}}\right]+O(M^{-N}).
$$
Indeed interchange the two draws when the difference has the other sign, using (IB2). If $w_*=0$ the bound (IB4) makes the whole contribution negligible. Otherwise the strict changes counted on the right are among the $w_0<w_0^i$ changes of (AV6). Hence by (IB4) their cost is at most $C_q M^{-\sigma/2}P(2r)+O(M^{-N})$. Take $\tau=\min(\xi/4,\sigma/2)$.

For the second bound use the two-copy formula for the conditional covariance, with absolute difference of the two event indicators of the gain at most one. By exchangeability,
$$
              J(t)\le\frac1M\sum_i
                   \mathbb E[w_{-i}\mathbf1_{\{Y_*>t\ge Y_*^i\}}].
$$
Realize $w_{-i}$ in this expression by a third draw from the same conditional law, independent of the first two given the conditioning. By (IB4) it is at most $2w_*$ up to the allowed error. For a given sample a contribution requires $Y_*>Y_*^i$, $|Y_*-z|\le2r$ by (IB2), and has length at most $f_0 L_M$. The positive-weight count of (AV6) proves the second estimate.

For the last bound, fix $i,t$ and work on the conditional data. If there is positive conditional probability that the test is available and $t-f_0\le Y_*\le t$, then $p_i\ge p_*$, and $H_i$ forces $Y_*>t$. In fact $t-f_0>-D_z-2$ in the range of integration for large $M$. Take one such realization and keep its maximizing path outside the counted time interval. Its two cuts can be joined by the gain on $H_i$ with an improvement of at least $2F$. The retained extremes of the tube are the same on this entire conditional space. Thus the covariance is $p_i$ times the conditional probability of $Y_*\le t$. In particular it dominates $p_*$ times the conditional probability of the stated availability and score test. On all other conditional data use nonnegativity. For $|Y_*-z|\le r/2$ the set of tested levels $t$ contains $[Y_*,Y_*+f_0]$. Realize $w_{-i}$ by a new draw and apply (IB4) for a lower bound $w_*/2$ up to negligible error. On positive weight the first count of (AV6) applies since this interval event excludes the floor. Summing proves the last bound of (IB5). All exceptional events here are multiplied by bounded indicators or integrated over length at most two, and the number of summands is at most $C M^2$.

## 3. Repeated comparison at nearby radii

For $r,v'\le1/4$ with $r,v'\ge4 f_0 L_M$, average $J$ on $[z-2r,z+2r]$ for the last line of (IB5) and on $[z-v'/2,z+v'/2]$ for the second line. Compare the two averages by the first line. This gives
$$
     P(r)\le C L_M (r/v')P(v')+
        C (r/f_0) M^{-\tau}P(\max(4r,v'))+O(M^{-N}/f_0) .  \tag{IB6}
$$
Here use (IB5) at error power $N+2$ to cover the division by the averaging lengths.

Let $L$ be the polynomial exponent of (SW2), enlarged to at least two. Fix $N>L+10$ and all the associated powers and $q$. These choices can be made with the power threshold on $T$ independent of $R,D_z,H$. Fix $0<\chi<\min(1/4,\tau/4)$ and write $u=s^{1-\chi}$. At each small $s$ choose $M$ by doubling up to the first time $f_0$ is at most $s/(\log(2/s))^{P_2}$, for a sufficiently large fixed $P_2$. By (G2), for $T$ at least a sufficiently large power of $1/s$,
$$
  c\,s/(\log(2/s))^{P_2}\le f_0\le s/(\log(2/s))^{P_2},
  \qquad s^{-1}\le M\le s^{-C_3},\qquad
  10 f_0 L_M\le s .
$$
Indeed the scale ratios on doubling are bounded, and the first crossing occurs before $s^{-C_3}$ for $C_3>4/\xi$ at small $s$. Conversely $f_0\ge c M^{-(1-\xi)/2}$ gives the lower bound on $M$. Choose $P_2$ for the last inequality after fixing $L_M$. A common power threshold suffices for (IB2)–(IB6) and (SW2) throughout. In particular $(u/f_0)M^{-\tau}\le s^{\tau/2}$ at small $s$.

In (IB6) take $r=s$, $v'=u$ for
$$
                  P(s)\le C L_M (s/u)P(u)+C s^{N-2}.       \tag{IB7}
$$
For the lower assertion take $v'=s$, $r=u,4u,\ldots,4^{k-1}u$ with this same $M$, for a fixed $k$. For small $s$ all tests are allowed and the coefficient of $P(4r)$ is at most $s^{\tau/3}$. Substitution gives
$$
         P(u)\le C_k L_M (u/s)P(s)+s^{k\tau/3}+C_k s^{N-2}.
$$
Since $P(u)\ge c u^L$ by (SW2) for the lower weight, choose $k\tau/3>L+2$. For small $s$ this yields
$$
                  P(s)\ge c_k L_M^{-1}(s/u)P(u).           \tag{IB8}
$$
The choices of interval and geometric parameters do not change the power $L$.

Iterate up to the first radius at least a small fixed $s_0$ under $s\mapsto s^{1-\chi}$. In (IB7), dividing by $s^{1-\epsilon}$ bounds the coefficient of $P(u)/u^{1-\epsilon}$ by $C L_M (s/u)^\epsilon\le1/2$ on decreasing $s_0$. The normalized additive error is bounded. The initial estimate at radii above $s_0$ uses $P\le1$. For (IB8), dividing by $s^{1+\epsilon}$ gives a coefficient at least one at the same small scales, with the initial estimate from (SW2). All iterations use fixed $q$ and fixed weights as functions of the array, though $M$ can change between scales. On $|Y_*-z|\le1$ the clipped statistic equals $Y$. For the upper bound $w_*=1$ on $U\le H$. For the lower bound $w_*>0$ implies $G$ and $U<H_*+1$. Use $s/2$ for the strict interval. Choose $\lambda>0$ small enough for all the power thresholds, with room for this constant factor. This proves (IB1).

## 4. Acceptance of a pair of tubes

We state the upper estimate in the form needed for the comparison. Take a fixed window and a strip of length comparable to $T$ in the full units $W,A$. For every prescribed error there is a bounded deterministic list of pairs of tubes with the following properties. The two tubes of a pair use the same time interval of a fixed positive fraction of $T$ up to rounding, have disjoint counted sites, and lie in the enlargement by two of the original window. They have specified endpoint windows on each cut with fixed positive separation between the two windows in full units. Each has an acceptance test $C_{\rm tube}$ measurable on its own counted sites. Except with the prescribed error, any two disjoint geodesics staying in the original window across the strip occupy one such pair on its subinterval, including the endpoint windows, with both tests passing.

Given the exterior of a tube, take any nonempty sublists of the two endpoint windows with real offsets and compute the maximum $V$ with these offsets constrained to the tube. Then for any threshold $a_0$ fixed with these data,
$$
        \mathbb P\{C_{\rm tube},\ |V-a_0|\le s A
                         \mid\text{exterior}\}\le C_\epsilon s^{1-\epsilon}
               \qquad(T^{-\lambda'}\le s\le1) .            \tag{IB9}
$$
Here $\lambda'>0$ can be fixed independently of the geometry and $\epsilon$. One can use either raw or centered scores since the plane difference is separable at the endpoints.

**Proof.** For a given tube generate a full independent product completion on its interval outside its counted sites. Use its own duration $t$ and its own units $A_t,W_t$, with origin translated to the center of the tube. The acceptance test requires conditional probability at least $1/2$, given the tube alone, that the following three assertions hold in the completion.

* Full kernels for every endpoint pair in the windows agree with the restricted kernels.
* Every such centered kernel has absolute value at most $D_1 A_t$.
* The full cutoff (SW1) in these units is at most $H_1$.

The constants $D_1,H_1$ will be large and fixed. On success of the three assertions and the tested interval, the full optimum equals $V$. Its centered value subtracting the two largest offsets lies in $[-D_1 A_t,D_1 A_t]$, by testing the sites with those largest offsets for the lower bound. Given the original exterior, the interval with acceptance has probability at most twice the probability of the corresponding interval with these three assertions in the independent completion, by integrating over the tube. The completed slab is product even with that conditioning. For $s A/A_t\le1$ the normalized target in a nonempty event is bounded by $D_1+1$ in absolute value. Thus the upper bound of (IB1) gives (IB9) after reducing $\lambda'$ by a fixed factor to accommodate fixed duration and scale ratios. For $s A/A_t>1$ the trivial bound suffices with a geometry-dependent constant.

For the selection use [166 §§2,5](../166-separation/proof.md). We give details of the order of choices. At a cost arbitrarily small at large $T$, some separation $\delta>0$ in full units is attained by every disjoint pair in the window, and each such path has oscillation less than $\delta/1000$ on the intervals of a sufficiently fine fixed equal partition up to rounding. Take $\delta\le1$. Fix the spatial grid first, of mesh at most $\delta/1000$ over the window. Use the intervals of that partition and grid pairs of separation at least $\delta/2$, with endpoint radii $\delta/50$ and tube radii $3\delta/50$. The paths then fit a listed pair on the interval containing a separation.

For each fixed grid center the probability of any failure of kernel agreement on the partition intervals in an ordinary array can be made arbitrarily small by taking the partition sufficiently fine and then $T$ sufficiently large, by the simultaneous barrier argument of 166 §2. Namely geodesics between the two nominal positions at offsets $\pm2\delta/50$ across each interval have lower scores at least $-A$ by (CL1) up to a summable error in the partition size in the upper limit. Their simultaneous small oscillations follow from [165](../165-short-links/proof.md). Between meetings excursions across a barrier can be replaced at equal cost. Choose the error small enough to sum over the fixed spatial grid. After fixing the partition take $D_1,H_1$ large by the kernel bound of 161 and (SW5), for the now finite family. For each center concatenate the independent completions over its intervals, conditional on all the corresponding tubes of that center. The full result is an ordinary product array before conditioning. If any tube there fails acceptance, the conditional probability of some failure of the three assertions is at least $1/2$, because the relevant completion uses only its own tube and fresh weights on that interval. Markov's inequality and the simultaneous bound therefore suffice for that center. Sum over centers. This establishes the pair selection and (IB9). $\square$

The theorem does not require an estimate on unrestricted intervals in the absence of a cutoff. The acceptance test is solely an event of the tube itself, so it is retained when the exterior includes other maxima with restrictions on disjoint sites.
