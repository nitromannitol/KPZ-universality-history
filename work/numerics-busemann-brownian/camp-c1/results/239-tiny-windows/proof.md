# Counting large positive weights on short time windows

Assume **(UM1)** and the full moment hypotheses with compact uniformity as in [238](../238-relative-age/proof.md). Use either experiment at separation $k$ with measure $\mathfrak m$. No special tail assumption at the current radius is needed here. As in [232](../232-separate-tails/proof.md), put $M=\log_2 k$, $A_*=\sqrt k$, $W_{t_*}=k$, $q=\lfloor\log_2 t_*\rfloor$. We work with large $k$. Fix constants $K>0$ and $C_0\ge1$. Test ordinary weights in
$$
                0\le s\le C_0 t_* M^{C_0},\qquad
                         |i+v s|\le C_0 k M^{C_0}             \tag{HW1}
$$
in age coordinates $(i,-s)$. Retain the unused weights.

**Theorem.** For every fixed sufficiently large $P$, write $D_0=\lceil P\log_2 M\rceil$, $h_0=T_{q-D_0}=2^{q-D_0}$. Except on probability and mass $C M^{-c}$, every time interval of length at most $10 h_0$ in (HW1) contains at most $C(1+\log M)$ sites satisfying
$$
                           W_i(-s)>A_* M^{-K}.                \tag{HW2}
$$
The count can include an independent full product sample as well with a changed constant. Thus it also controls **all** arrays formed by choosing at each site between two such samples, the first being the actual background.

We use the following general consequence of [235](../235-outside-cells/proof.md). Fix $C_1>0$ and restrict centers to
$$
                t_* M^{-C_1}\le \tau\le t_* M^{C_1},\qquad
                               |y_O|\le k M^{C_1}.            \tag{HW3}
$$
This has cost $C M^{-c}$ by (RA1) of 238. There are a fixed integer $J_0>4$ and a fixed $C_2$ such that for
$$
            C_2\log_2 M\le D\le q/(2J_0)
$$
and integer $D$, the following bound holds. Suppose $E$ implies on (HW3), whenever an index $p$ in
$$
                       [q-J_0 D,q-3D)                         \tag{HW4}
$$
passes the tests of 235 at the actual cell $c$, an event $F_{p,c}$ on the exterior of its fresh box with product probability at most $\delta$. Then
$$
          \mathfrak m(E,\ \mathrm{(HW3)})
                        \le C\big(2^{-D}+2^{C_3 D}\delta\big)   \tag{HW5}
$$
for a constant $C_3$. Extra independent product samples may be included in the exterior, in which case product probability includes their law.

Indeed take $n=q-\lceil H\log_2 M\rceil$ with $H$ sufficiently large depending on $C_1$. For the centers in (HW3) the endpoint allowance in (XC1) holds by $R_n\ge c M^{\xi H}k/t_*$ from (G2). Take $H$ also large enough for the time allowance. Counting the time and space intervals as in 237 §1 gives $B\le C M^{2C_1+2H}$ in (XC1). Choose $C_2$ large enough that $b=q-3D\le n$ and $B\le C2^D$. Then $V_n/V_b\le4^{3D}$, and (XC3) with $a=q-J_0D$ has first term at most $C2^{-D}$ on taking $\gamma(J_0-3)\ge8$. The other term has the stated exponential factor. The lower index is at least $q/2$ here, above the fixed threshold of 235. Extra independent samples can be integrated last in the proof of (XC3), since they are independent of the fresh integral.

## 1. Counting on annuli of times

Take for example $C_1=1$ in (HW3). By (PP1) of [145](../145-power-passage/proof.md) at height $A_* M^{-K}$ and (UM2) of [139](../139-one-moment/proof.md),
$$
                t_* k\,\mathbb P(\omega>A_* M^{-K})\le C M^{C_4}
                                                               \tag{HW6}
$$
for fixed $C_4$. This uses the volume ratio at the two heights bounded by $C M^{(4+\beta)K}$ and permits integer rounding by (G2).

For an integer $D$ in the indicated range, let $u_D=2^{q-D}$. With product weights, the probability of some time interval of length at most $10u_D$ containing at least $r_*$ sites of (HW2) in (HW1) is bounded by
$$
        C M^{C_5}2^D\,\big(C M^{C_5} 2^{-D}\big)^{r_*} .    \tag{HW7}
$$
Cover the ages by intervals of $12u_D$ steps with successive starts $u_D$ apart, count the sites at each step, and use independence on distinct subsets and (HW6). The bound holds with the same constants for counting only the sites outside any one fixed fresh box.

In the actual measure restrict the count at depth $D$ to sites also satisfying
$$
                             |s-\tau|\ge u_{2D}.
$$
At any pass in (HW4) all such sites are outside its fresh box by the time error of the cell and $T_p\le 2^{q-3D}$. Thus the event that the restricted count is at least $r_*$ somewhere implies the exterior event bounded in (HW7), dropping the relative-time condition and counting only outside that box. For $D\ge D_0$ with $P$ sufficiently large the bound in (HW7) is at most $C 2^{2D-r_*D/2}$. Fix $r_*$ large enough to absorb $2^{C_3 D}$ and leave $C2^{-D}$. By (HW5) this gives failure cost $C2^{-D}$ on (HW3).

## 2. Restoring the remaining short intervals

Take $D=D_0,2D_0,4D_0,\ldots,D_f$ up to the last value at most $q/(2J_0)$. Sum the preceding failure bounds. At the first depth we have controlled every interval of the required size except for its part within $u_{2D_0}$ of $\tau$. At the next depth take the whole remaining interval, of length at most $2u_{2D_0}$. Continue to the end. Thus each depth contributes at most $r_*$ sites and only the interval of radius $u_{2D_f}$ remains.

For this last interval use the product bound (HW7) at $D=2D_f$ with an arbitrarily large fixed count threshold, using directly the same covering argument. Here $2D_f>q/(2J_0)$ and $u_{2D_f}$ grows. This gives any prescribed inverse power of $k$ by increasing the threshold. In the displaced case we may multiply this by the polynomial number of possible sources in (HW3) and by $\operatorname{Var}\omega$, dropping success. The event used is the existence of an interval anywhere in the deterministic region, so this summation is valid. Restore the cost of (HW3). Since $q\le 2M+C$, the number of depths is at most $C(1+\log M)$, proving the theorem for the actual background. For an additional product sample one can simply apply (HW7) at $D_0$ on its own. A sum of the two counts suffices for all mixtures. $\square$
