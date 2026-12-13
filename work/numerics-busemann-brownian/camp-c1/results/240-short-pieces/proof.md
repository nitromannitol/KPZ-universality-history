# Short passage pieces at the selected radii

Use the general moment and top-mass law and assume **(UM1)** throughout an open interval with compact uniformity. We impose a condition at the length $k$ and the label $d$, namely (ST4) of [232](../232-separate-tails/proof.md). In particular the conclusions apply under (ST3) at the retained indices there. Use its constants $\zeta,c_0,\chi,\chi_0$ with $0<\chi<\min(1,\zeta)$ sufficiently small for (ST5). Here
$$
  M=\log_2 k,\quad A_*=\sqrt k,\quad
  H=A_* M^{-\chi},\quad U=k^{1/2-\chi_0},\quad
  q=\lfloor\log_2 t_*\rfloor,\quad W_{t_*}=k .
$$
Write $s$ for age, $y=i+vs$ in these coordinates and $R$ for a path's centered score with arrivals charged. Test in
$$
    0\le s\le 2 t_* M^{\chi/2},\qquad |y|\le 2 k M^{\chi/2}.
                                                               \tag{SPa}
$$
Fixed enlargements of these constants are allowed.

Use either experiment of [239](../239-tiny-windows/proof.md) and also an independent full product sample. Take any family of at most $M^C$ **deterministic** choices of subsets on which to use the second sample in place of the ordinary background. This includes redrawing a fresh box at each possible reported cell in a family of that size. Include both full arrays. The switched graphs of [94, (AR2)](../94-rectangles/proof.md) are allowed in the upper assertion below. They make a change at any single layer with new marks in $[-C' H,C' H]$ for fixed $C'\ge1$.

**Theorem.** Put $h_0=2^{q-\lceil P\log_2 M\rceil}$, $F=A_{h_0}$, $w=W_{h_0}$, and $E=A_* M^{-\chi/2}$. For every sufficiently large fixed $P$, simultaneously in these samples except on probability and mass $C_1 M^{-c}$, we have the following estimates.

1. All ordinary weights in (SPa) are at most $2H$ and there are no two distinct ones within any prescribed fixed lattice distance $J$ both below $-U$. At any prescribed list of at most $M^C$ cuts in this region every ordinary weight is at least $-U$. In the displaced experiment the actual marks are in $[-H,H]$ when the actual age is in this time range.
2. For any portion of at most $8 h_0$ steps staying in (SPa), even with a switched graph as above,
$$
            R(\pi)\le E-c_2\operatorname{diam}_y(\pi)/F
                                                               \tag{SPb}
$$
for a fixed $c_2>0$. Here diameter is in unscaled transverse coordinates.
3. For ordinary steps, at **all** pairs of cuts separated by $h_0\le h\le 8h_0$, every pair of stations with $|\Delta y|\le W_h/2$ in (SPa) admits a path staying within $C_2 W_h$ of the initial moving line such that
$$
    \sum_{\text{strictly internal}}\omega_z
               -d\,\Delta i-b(d)\Delta t-D_{\rm end}\ge -E.    \tag{SPc}
$$
Use the penalty $D$ of [222](../222-paired-lower/proof.md) in the array tested. We can require (SPa) enlarged for the tests used in this estimate. No assertion about large negative individual weights at arbitrary cuts is needed.

Section 4 explains the resulting conditional estimate for redraws given their own exteriors.

## 1. Weight restrictions

Use (ST5) of 232 for the actual background, including both marks at relevant ages. In (SPa) the widening factor there need not be bounded. Instead to get the uniform $2H$ bound here apply (ST1) with the time and width factors both $O(M^{\chi/2})$ and (ST4) at $H$. This gives an error $O(M^{\chi-c_0})$ for each of the two full samples and covers arbitrary mixtures. Decrease $\chi<c_0/2$ if needed. The actual mark bound also follows directly from (ST1)–(ST2).

Within a single sample the pair restrictions follow from 232. For a pair from two different samples use independence of the second sample and the one-site fixed-age estimate of 232 §1 with just one conditioned weight. This estimate is $C\mathbb P(\omega<-U)$ at each specified source age. Its proof uses the same argument there, with at most two unused positions. Restrict the actual age to at most $t_* k^{\chi_0}$ by 238. Thus summed mixed pair costs are at most $C k^{5+3\chi_0}U^{-2r}$, a negative power as in 232. In the ordinary measure the mixed pair estimate follows directly. This proves the required assertion for all choices of mixtures. For the fixed cuts apply [236, (WR1)](../236-ordered-response/proof.md) to the whole interval in (SPa). With $p>4$ there, $(s+1)^{2/p}\le C k$ in this range. The cost per cut in either measure for both samples is at most $C(k M^{\chi/2} U^{-r}+ U^{2-r})$, a negative power of $k$ for our choices. This pays the entire count of cuts.

We shall use product failures of probability smaller than every inverse power of $k$ for deterministic mixtures. For any such mixture its unrestricted background law before summing over sources is product. In the displaced experiment one can drop success and multiply those errors by the polynomial number of candidate sources up to $t_* k^{\chi_0}$ and the finite full mark integral. This reasoning applies only to these small joint errors, with the weight restrictions charged separately.

## 2. Upper bound

Take $K=6$ in [239](../239-tiny-windows/proof.md), and put $U_1=A_* M^{-6}$. Choose $P$ sufficiently large for that theorem and for the estimates below. The number of weights above $U_1$ on any tested piece is at most $C(1+\log M)$ in all mixtures simultaneously, using (HW1) with a fixed enlargement. Their total positive contribution is at most $2 C H(1+\log M)=o(E)$ on the preceding event.

It remains to bound the score excluding this positive excess. Work first with ordinary graphs. Apply [164, (GT4)](../164-grid-travel/proof.md) on slabs of duration $8h_0$ including each possible piece. One may use one slab per possible first time, extending the independent product array if necessary. Throughout, the scales of height and width of $8h_0$ are comparable to $F,w$. All possible times and starting bins number at most a polynomial in $k$. The variable with the exponential tail in (GT4) can be bounded simultaneously by $M^2$ except for product probability smaller than every inverse power of $k$, at any large fixed excess threshold $D_1$. Its contribution to the score is $O(M^2 F)=o(E)$ by $F/A_*\le C M^{-P\xi/2}$.

For each starting bin group the possible pieces according to
$$
              B\le 1+\operatorname{diam}_y(\pi)/w<2 B
$$
with $B$ a dyadic integer. Use the strip of $C_3 B$ bins containing these paths, within that time slab. To bound the contribution through $U_1$, sum on the entire strip the variables
$$
              Y_z=(\omega_z-D_1 A_{8h_0})^+
                              \mathbf1_{\{\omega_z\le U_1\}}.
$$
By [145, (PP1)](../145-power-passage/proof.md) their total expectation is at most $C B F D_1^{-3}$. They are independent, in $[0,U_1]$, under the product law. Thus for any fixed $\delta>0$ and a sufficiently large fixed $D_1$,
$$
 \mathbb P\{\textstyle\sum Y_z>\delta(E+B F)\}
        \le \exp(-c_\delta(E+B F)/U_1)
        \le \exp(-c_\delta M^{6-\chi/2}).
$$
This follows by the exponential Markov bound at $1/U_1$, using $e^x-1\le(e-1)x$ on $[0,1]$. Take $\delta$ so small that the term $\delta B F$ is absorbed by half the diameter penalty of (GT4) plus $O(F)$. Use the finite speed bound to limit $B$ to $O(h_0+1)$. The sum of errors still permits the multiplication in §1. This proves (SPb) in the ordinary case with $E/4$ in place of $E$, by decreasing $\delta$ as needed. For one switched transition, use the ordinary bound on its two sides. The transition costs at most $C' H+2H+C$ in upper score, and the diameter sum is short of the full diameter by at most two. Absorb these errors in $E$ to obtain (SPb).

## 3. Lower bound

Take $\epsilon>0$ sufficiently small relative to $\chi_0$ for (PL9) of 222. For every $h\in[h_0,8h_0]$,
$$
     U h^\epsilon\le A_h,\qquad
      E/A_h\ge c M^{P\xi/2-\chi/2}
$$
by $h\le C k^2$ and $A_h\ge c A_* M^{-P/2}$ for fixed $P$. For each pair in (SPc) test a unit moving window centered at the first station. The strips required by (PL9) are inside a fixed enlargement of (SPa). Choose $J$ at least as large as needed there. The probability of a failure together with its own pair exclusion is bounded by $C\exp(-c M^{\theta(P\xi/2-\chi/2)})$. Take $P$ large after the exponent in (PL9) to make the power in this exponent greater than two. All possible choices of times, stations and deterministic mixtures can now be paid for as in §1. This proves (SPc). $\square$

## 4. Conditional use

For the assertions that involve only the array tested, let $E_I$ denote failure on redrawing a specified deterministic subset $I$. The union of failures is tested using **one** common independent sample. If $u_I$ denotes the conditional product probability of $E_I$ given the unredrawn weights, then pointwise in the original array,
$$
                   \sup_I u_I\le
         \mathbb P_{\rm second}\{\textstyle\bigcup_I E_I\}.
$$
Consequently under either original experiment the cost of $\sup_I u_I>\delta$ is at most $C_1\delta^{-1} M^{-c}$. This use requires no conditional product assumption on the original experiment. In particular, if $I$ is a fresh box and a test needs no data before the initial cut, $u_I$ is determined by its exterior report. The same conclusion applies to the universal upper test for all bounded layer options. The assertion about the actual marks in part 1 is used only on the real displaced experiment.
