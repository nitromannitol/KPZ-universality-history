# Simultaneous passage estimates on the range of report durations

Use the assumptions, constants, samples and region (SPa) of [240](../240-short-pieces/proof.md), in particular **(UM1)** and **(ST4)** at the length being tested. Take small fixed $\chi$ as there. Work in the region
$$
                   0\le s\le t_* M^{\chi/2},\qquad
                                 |y|\le k M^{\chi/2}.          \tag{BL0}
$$
Fixed multiplicative enlargements are permitted, with (SPa) enlarged as well. Take the dyadic durations
$$
                 t_* M^{-\chi/2}/4\le h\le 4 t_* M^{\chi/4}.
                                                               \tag{BL1}
$$
As usual $A_h=\sqrt{W_h}$, $M=\log_2 k$, and $A_*=\sqrt k$.

**Theorem.** For every fixed $\delta>0$, except for probability and mass $C M^{-c}$ the following bounds hold simultaneously under the two experiments in the sense of 240. They apply at every $h$ of (BL1), all the indicated integer times, and every deterministic mixture in the family of 240.

* For all pieces of at most $8h$ steps in (BL0), including any option of 240 with at most one altered layer,
$$
                  R(\pi)\le A_h M^\delta
                                  -c_1\operatorname{diam}_y(\pi)/A_h.
                                                               \tag{BL2}
$$
* For every pair $p,q'$ in (BL0) with time separation in $[h,8h]$ and $|\Delta y|\le W_h/2$, in the ordinary graph there is a connection in a strip of radius $C_1 W_h$ around the initial moving line satisfying
$$
     \sum_{\text{strictly internal}}\omega_z
               -d\,\Delta i-b(d)\Delta t-D_{q'}\ge -A_h M^\delta .
                                                               \tag{BL3}
$$
Here $q'$ is later in physical forward time, and $D$ is the penalty of 222. In particular (BL3) gives the indicated lower score with both endpoint weights omitted.

A fixed number of durations within bounded factors of the stated bounds is harmless. The exponent $\delta$ may be arbitrarily small, with constants depending on it. We include the proof to specify how product tests are used on intervals that might overlap the actual center.

## 1. Tests outside one very small box

Use $P$ of 240 as large as needed. Increase it also for [239, (HW5)](../239-tiny-windows/proof.md), taking $C_1=1$ there. Write $D_0=\lceil P\log_2 M\rceil$, $h_0=2^{q-D_0}$ with $q=\lfloor\log_2 t_*\rfloor$ as there. We retain (HW3). At a pass of (HW4) with $D=D_0$ the entire fresh box has time projection of length at most $4 T_{q-3D_0}=o(h_0)$. Its exterior may include the full second sample.

For each $h$ in (BL1) use the following tests on the layers **outside this time projection**. In each of the two remaining time intervals of (BL0), cover by slabs of length $16h$ with starts spaced at most $8h$, restricting the end slabs to the interval as necessary. Thus every piece of length at most $8h$ there fits one test. Use starting bins of width $W_{16h}$ covering the enlarged region. Require
$$
            R(\pi)\le C_2 M^{\delta/2} A_h
                                - c_2\operatorname{diam}_y(\pi)/A_h
                                                               \tag{BL4}
$$
on every ordinary such piece in the enlarged region which uses only weights at most $2H$, with $H=A_* M^{-\chi}$. By (G2) and $W_t/t$ decreasing we have $A_h\ge c A_* M^{-\chi/4}$ throughout (BL1). Hence (GT4) of [164](../164-grid-travel/proof.md) with its threshold one implies (BL4) at product error $C\exp(-c M^{\delta/2})$ for each starting bin. For a short end slab one can extend the product array in estimating probability only, since the tested paths and charged weights are restricted to the given interval. The count of bins and slabs is polynomial in $M$ by the scale ratios.

Use a second family of tests at every dyadic length $l$ between $h_0$ and $8h$ on blocks aligned on the global time grid with step $l$. For blocks within the enlarged time region disjoint in their charged layers from the fresh time projection, require ordinary links as in (SPc) of 240 for $|\Delta y|\le W_l/2$, with bound $-M^{\delta/2} A_l$ and fixed confinement in their own units. Use a grid of centers of spacing $W_l/4$ to cover the required windows. Test failures together with the pair exclusion in each testing strip at bound $U=k^{1/2-\chi_0}$. As in 240 §3, (PL9) of [222](../222-paired-lower/proof.md) applies at the full normalized threshold with $\epsilon$ small enough, since $U l^\epsilon\le A_l$. The product errors are at most $C\exp(-c M^{\delta\theta/2})$ per test. There are still at most polynomially many choices in $M$, as $h_0$ differs from $t_*$ by a fixed power of $M$ up to rounding. The enlarged region of 240 covers all required strips since $W_l\le C k M^{\chi/4}$. In all the time restrictions one can add a layer on either side of the deleted projection, still keeping its length below $h_0/2$.

For each proposed passing cell the failure of any of these tests in any mixture is an exterior event. In estimating it each deterministic mixture is product and there are at most $M^C$ of them. Thus its probability is smaller than every inverse power of $M$ by the preceding estimates. By (HW5), except with cost $C M^{-c}$, there exists a pass with all these tests. Indeed if there is none, every proposed pass has the corresponding exterior failure, including vacuously when no index passes. Restore the restrictions in part 1 of 240 on all samples and impose (SPb)–(SPc) as well. In what follows use the resulting single pass, with its deleted time interval.

## 2. Restoring the central pieces

First consider ordinary pieces for the upper estimate. Split across the time interval deleted in §1, using the charge convention so that every counted layer contributes exactly once. The two outer portions satisfy (BL4). On the intervening one apply (SPb). Its constant term $E=A_* M^{-\chi/2}=o(A_h)$ and its diameter coefficient is at least $c/A_h$, since $F=A_{h_0}\le A_h$. The sum of diameters dominates the diameter of the concatenation. This proves (BL2) with $C M^{\delta/2}$ as the factor in the positive term before increasing $k$. For the altered case, split off the one changed arrival as in 240 §2. Its upper cost $O(H+1)$ and the possible change of diameter by two are absorbed.

For the lower estimate interpolate linearly between the two given endpoints in transverse coordinate. Use two end links of durations in $[h_0,2h_0]$ to line up with the $h_0$ grid. In the remaining interval set aside every $h_0$ block meeting the deleted time interval. There are at most three, and these and both end links can use (SPc) of 240. In each of the at most two remaining intervals use maximal aligned dyadic subblocks, subdividing further to lengths at most $\lambda h$ for a sufficiently small fixed $\lambda>0$. This leaves a bounded number at each length. At joins choose the better of the nearest station to the interpolated line and the next station. Since the displacement over length $l$ is at most $W_h l/(2h)+4$, it is at most $W_l/2$ by (G2) for the chosen $\lambda$ and all large $k$. This includes the end links. The lower score contributions add since the charge $-D_z$ at each join is at most the actual weight there. The sum of the ordinary dyadic link costs is bounded by
$$
            C M^{\delta/2}\sum_{\text{dyadic }l\le h} A_l
                                 \le C' M^{\delta/2} A_h
$$
by (G2). The bounded number of links using 240 cost $O(E)=o(A_h)$. Confinement follows by keeping the fixed enlargements around each interpolated position. This proves (BL3) and the theorem. $\square$
