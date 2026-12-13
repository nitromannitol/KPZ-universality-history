# The same terminal increment for a whole interval of distant inputs

Use the general weight hypotheses of [117](../117-limits/proof.md) and **assume (UM1)** as in [161](../161-conditional-motion/proof.md), locally uniformly on an open set of slopes. Let the terminal stations at zero be $0,k$, $k\ge1$. For $m\ge1$ write $L_j^m(i)$ for the ordinary uncentered continuation to $j$ from $i$ at time $-m$, charging only the arrivals in the intervening $m$ layers. Put $A=A_m$, $W=W_m$ and $\mathcal R=W/k$ using the scales in (G1) of [96](../96-geometry/proof.md). Let $q_k^{\ge T}$ denote the old mass as in [178](../178-future-density/proof.md).

**Theorem.** There exist $\delta,c>0$ such that for large $\mathcal R$, except with probability $C\mathcal R^{-c}$, all continuations below are finite and
$$
     L_k^m(i)-L_0^m(i)\quad\text{is constant for }
                   |i+vm|\le W\mathcal R^\delta .           \tag{OA1}
$$
Consequently, for some $c'>0$ and all $T,k\ge1$,
$$
       q_k^{\ge T}\le C\log(2+k)(k/W_T)^{c'} .               \tag{OA2}
$$
This gives the late age part of (N2) of [107](../107-age/proof.md), including the zero-slope case.

## 1. Two paths at slightly different labels

We may assume $\mathcal R$ arbitrarily large. Choose $0<\rho<\xi/16$, with $\xi$ from (G2), making $\xi$ smaller than $1/2$ if necessary. Set
$$
           D=\mathcal R^\rho,\quad h=D/A,\qquad
                            e_-=d-h,\quad e_+=d+h .
$$
These labels are in the enlarged compact since $\mathcal R\le W$. Use the joint stationary fields on the same ordinary weights. Select the lower parents on ties. Let $\pi_-$ go from terminal $0$ towards earlier times at label $e_-$, and $\pi_+$ from $k$ at $e_+$. In increasing time their velocities are respectively higher and lower than $v=v(d)$. By (UM2), with $\Delta=m(d,h)$ denoting the velocity spread,
$$
       m\Delta\ge c W D^\alpha,\qquad
                     |v(e_\pm)-v|\asymp\Delta.              \tag{OA3}
$$
For the first bound use $m(d,1/A)=W/m$ and the upper ratio bound at $1/D$. For the second, both half-intervals have comparable mass by (UM2) at their midpoints.

With error probability at most $C D^{-p}$, the two paths at age $m$ straddle the entire input window of (OA1) with $\pi_-$ on the left, for any $\delta$ sufficiently small compared to $\rho\alpha$. Indeed at the two labels apply (CM5)–(CM7) of 161 with tilt radius $\epsilon h$, $\epsilon$ a sufficiently small constant. The comparison parameter $\epsilon h\sqrt{m\,m(e_\pm,\epsilon h)}$ is at least $c_\epsilon D$ by (UM2) and (OA3), hence the parameter $\epsilon h A_m(e_\pm)$ is large by (G2) as in [177 §2](../177-shift-moderate/proof.md). The displacement bound $C m\,m(e_\pm,\epsilon h)$ is less than half the corresponding shift $m|v(e_\pm)-v|$ by the upper ratio power for $\epsilon$ small. Thus the straddling follows. Take $\delta$ also small enough for $W\mathcal R^\delta=o(m)$ by (G2). All the stated continuations communicate for large $\mathcal R$ by the interior velocities.

If on this event the paths meet by age $m$, exchange at their meeting. Their portions up to age $m$ are ordinary maximizing paths between their respective endpoints. Let their earlier stations be $i_-,i_+$. The exchange gives
$$
           L_k^m(i_-)+L_0^m(i_+)
                    \ge L_0^m(i_-)+L_k^m(i_+).
$$
The reverse inequality holds by crossing. All intermediate starts can reach both terminals, since the crossed assignments are feasible. The function $L_k^m(i)-L_0^m(i)$ is nondecreasing on this interval by crossing, so the equality gives (OA1). We next bound the probability of no meeting, without any conditioning on the straddling.

## 2. Finding a separating cut

Take all dyadic $S$ in the band
$$
                 m\mathcal R^{-1/2}\le S\le
                             m\mathcal R^{-1/4}.             \tag{OA4}
$$
Their number $N$ is comparable to $\log\mathcal R$. The times grow uniformly, and $2S<m$ for large $\mathcal R$. At each such $S$,
$$
      k/W_S\le C\mathcal R^{-1/2},\qquad
          h A_S\le C\mathcal R^{\rho-\xi/8},\qquad
                         W_S\ge c\mathcal R^{1/2}.           \tag{OA5}
$$
Indeed use the two ratio powers in (G2), and $k\ge1$. The same bounds up to constants hold at any time between $S$ and $2S$. In particular $W_S(e_\pm)\asymp W_S$ by (UM2), since shifting the center by at most $1/A_S$ gives comparable time at height $A_S$ and (G2) converts back. Also $S|v(e_\pm)-v|\le C W_S$.

Apply [180, (An1)](../180-annuli/proof.md) at each terminal with its own label on these levels, taking allowed loss $N/8$ per path. Except with probability $C\mathcal R^{-c}$, at least $3N/4$ levels have both pieces at ages $[S,2S]$ inside
$$
                         |i+vt|\le B W_S
$$
where $t$ here denotes **age**. We used (OA5) for the shift of frame and of terminal. The constant $B$ is fixed.

By [166 §5](../166-separation/proof.md), for each such deterministic strip one has a fixed finite list of cuts and pairs of station windows, except on an event of arbitrarily small probability for all sufficiently large $S$, with the following implication. Any two disjoint ordinary geodesics staying inside the strip are in two of the listed windows at a listed age $t\in[S,2S]$. The two windows are in an enlarged fixed strip and have a gap at least $c_B W_S$. Indeed use a cut in a separated pair of tubes there. The strip assertion uses only the ordinary layers with ages in $[S,2S)$, since the paths are tested between their own endpoints and it is the arriving convention. Thus the failure events for different $S$ are independent. Taking their individual probabilities sufficiently small, a union over subsets bounds the probability of failure at $N/2$ or more levels by $C e^{-c N}$. This use of independence concerns the strip tests alone.

It follows that except with probability $C\mathcal R^{-c}$, no meeting by age $m$ implies that for some one of at most $C\log\mathcal R$ deterministic choices the paths at the given cut of age $t$ have $\pi_-$ in the left window $I$ and $\pi_+$ in the right window $J$. The ordering follows from their terminal stations and disjointness.

## 3. The two values on these windows

For one deterministic choice let $H^\pm$ denote the ordinary profiles at time $-t$ of the two labels. Put
$$
                  M_E=\max_{i\in E}\{H^-_i+L_0^t(i)\}.
$$
All continuations from the two windows to either terminal are finite. If the two paths use the prescribed windows then
$$
     0\le M_I-M_J\le
       \operatorname{osc}_{I\cup J}(H^+-H^-)
                  +\operatorname{osc}_{I\cup J}(L_k^t-L_0^t).
 \tag{OA6}
$$
The first maximum is the global optimum for its label at terminal zero. Test the position of the second path against that of the first in the problem with $H^+,L_k^t$ for the upper bound.

The first oscillation has mean at most $C h W_t$. Indeed by label order of the two edge types in 117, $H^+_i-H^-_i$ is nondecreasing in $i$ since the antidiagonal increment is a horizontal edge minus a vertical one. Its increase has mean $2h$ per station. Thus by (OA5) and Markov the oscillation is at most $\mathcal R^{-c_1} A_t$ with error $C\mathcal R^{-c_1}$ for small $c_1>0$. For the other oscillation use (CM2) of 161 at duration $t$ in a fixed window containing both input lists and outputs, comparing $0,k$ at each common starting site. The plane difference is independent of that site. The bound is $C A_t u(k/W_t)^\theta$ except with probability $C u^{-\delta_1}$ for some $\theta,\delta_1>0$. Take $u=\mathcal R^{\theta/4}$ and decrease $c_1$ as needed. All constants are uniform over the deterministic choices.

Now use [162, (TL1)](../162-translated-lists/proof.md) in its ordinary stationary part with label $e_-$, offsets $L_0^t$ independent of the cut input, and center zero. The scale $W_t(e_-)$ is comparable to $W_t$ as in (OA5). The lengths, gap and span therefore obey the hypotheses for a large fixed window parameter. It follows that the event $|M_I-M_J|\le 2\mathcal R^{-c_1} A_t$ has probability at most $C\mathcal R^{-c_2}$ for some $c_2>0$. Here (OA5) absorbs the finite-size error in (TL1). We used (OA6) as an inclusion in a union of exceptional events and this short interval test, so no independence from the path positions or from $H^+$ is required. Summing over the deterministic choices leaves a negative power. This proves (OA1) and also the meeting estimate for the two tilted paths.

## 4. From agreement to old displaced mass

At a fixed $m$ with $\mathcal R$ large, take the two terminal maps $F,G$ with the common future layers as in 178. Let $X=G-F$. Given the future, let $c_m^*$ be a median of the conditional law of $X(H)$, for instance its lower median. The latter satisfies
$$
                 \|c_m^*-kd\|_q\le C\sqrt k
$$
for some $q>2$ as in (FDen5), since the conditional $q$th moment of $|X_0-kd|$ bounds half the corresponding power of the distance of any median from $kd$, and the unconditioned output is stationary.

In fact, on (OA1) let $C_m$ be the common difference there, and take $C_m=0$ otherwise. By the confinement in [179 §1](../179-young-age/proof.md) at radius $\mathcal R^\delta/2$ and the position of the second terminal,
$$
       \mathbb P\{X\ne C_m\text{ somewhere on }\gamma\}
                           \le C\mathcal R^{-c_3} .           \tag{OA7}
$$
Indeed if both winning starts are in the window then both maximizations can be restricted to the window and the difference is constant there. For any separate translate the same bound holds. Consequently except on a future event of probability at most $2C\mathcal R^{-c_3}$, the conditional probability of $X_0=C_m$ exceeds $1/2$, so $c_m^*=C_m$. This supplies the leading term test of (FDen6) with $c_m^*$ and the same order of failure probability. The other tests require (OA7) and its version at a single translate, separately for each dyadic shift.

For large integer $T$ take $m$ uniformly in $[\lfloor T/2\rfloor,2\lfloor T/2\rfloor)$, so $W_m\asymp W_T$ and $q_k^{\ge T}\le\mathbb E b_m$ at each such $m$ by nonnegativity. Apply (FDen6) with the median and the above estimates, decreasing $q$ if necessary and using $a=q/2$. This proves (OA2) at large $W_T/k$. For a bounded ratio or bounded $T$ use $q_k\le C$ as in 179. Taking $T=\lceil t_* n^{\chi/4}\rceil$ of 107 gives the late exception in the displaced measure by (G2), and (CM3) of 161 does so for the ordinary meeting. $\square$
