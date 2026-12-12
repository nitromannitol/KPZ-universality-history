# Forcing a meeting in a small cell

Use the setup of [Lemmas 1 and 2](pulses.md) and [Proposition 3](corridors.md). For definiteness take dyadic records $T$, use $h=T/8$, and take the center time to be zero with any deterministic integer station as the center of the moving coordinates. Given $0<\epsilon_x\le1/64$, use the region
$$
 |s|<h/3,\qquad |x|<\epsilon_x/8
 \tag{P13}
$$
inside $I=[-h,h]$. A path is selected from initial heights if each of its backward steps follows the maximizing predecessor for heights computed forward from those data. We assume the selected predecessors are unique on the paths.

**Proposition 4.** There are $0<z<1/4$, $0<\sigma<z/8$, $C_*<\infty$ and $p_*>0$ such that for every sufficiently large $T$ a product array on $I$ has, with probability at least $p_*$, the following property. In any array agreeing with it on $|x|\le C_*$, consider two paths selected from the same initial heights, both staying in that common region, whose starts at $-h$ are in $|x|\le\sigma$ and whose respective ends at $h$ are in $|x+z|\le\sigma$ and $|x-z|\le\sigma$. Their first meeting going backwards lies in (P13).

The time and space requirements are strict. The conclusion is uniform over the heights giving rise to the stated paths. We do not require every choice of initial heights to give such paths.

## 1. The intervals

We specify constants along with the probability estimates. First choose a record $H$ by (E13) at $T$ with a large fixed parameter $L_2$. Use $u=w_H$. Require $2H<h/4$. Use the following layout, with $s_f$ a short final link length and with all pulses of length $\tau<H/10$.

| Interval | Portion used |
|---|---|
| $[-h,-2H-\tau]$ | initial connection |
| $[-2H-\tau,-2H]$ | single pulse at zero |
| $[-2H,-H]$ | additive rectangle between two windows at zero |
| $[-H,-H+\tau]$ | single pulse at zero |
| $[-H+\tau,H]$ | connection from zero to either side |
| $[H,h-s_f]$ | the two routes of Proposition 3 at $z_1=z_2=z$ |
| $[h-s_f,h]$ | final link at the same two sides |

At the two connections around time zero, meaning the additive interval and $[-H+\tau,H]$, require all maximizing paths between endpoints in $|x|\le u/W$ to lie within $|x|\le C_*' u/W$, with scores in absolute value at most $C_*' A_H$ before division by $A$. By (K1),(K2) of [67](../67-kernels/regularity.md) at $H$ and comparable lengths, this holds with failure probability at most $1/40$ on each interval, for fixed $C_*'$ independent of $L_2$. The interval lengths are between $H$ and $2H$, uniformly in the later choice of $\tau$. Thus we can fix $L_2$ large enough that $C_*' u/W<\epsilon_x/16$ by (E5). Since $u/W$ is also bounded away from zero after this choice, fix $z>0$ with $z<u/(4W)$ uniformly.

The additive rectangle is for all input and output sites within $|x|\le 2\alpha$, with $\alpha$ the radius of the pulses to be fixed later. By (C5) in [68](../68-counts/proof.md), its failure probability is at most $C(1+\alpha W)/u<1/40$ for sufficiently small $\alpha$ and large $T$. On the initial interval require a connection with $e\ge-C$ between all endpoint pairs in $|x|\le1$. On that interval and both connections near zero require on every piece
$$
 e(\pi)\le C-b\,d(\pi)+\gamma |x_0(\pi)| ,
 \tag{P14}
$$
with $0<b\le1$ fixed and $0<\gamma<b/100$. These requirements have total failure probability at most $1/10$ by (K1),(K2), using (P3) or (K1) at scale $2T$ with a fixed shift in time. In particular $b$ can be chosen independently of short durations. Increase $C\ge2$ to bound the absolute scores in $A$ units just required near zero. All three ordinary connections have their optimizers for the tested windows in a bounded region, by (P14).

Fix $B\ge100(C+1)$ and $g<\min(z/8,1/32)$. Take a further record $s_f\le h/10$ from (E13) at $T$ with sufficiently large fixed parameter. For the final link apply Lemma 2 at this duration, with the parameter $N_f=\lfloor T/s_f\rfloor$ large enough for (P8) to imply (P14) with constant one, coefficient $b$ and the given $\gamma$, and to make every cross connection or excursion out of the tube on the same side have $e<-200B$. Take ordinary prescription zero and tolerance one on both sides. This gives absolute kernel values in $A$ units at most one on windows sufficiently small, by (P2). Use windows of radius $2\alpha$ on input and $\sigma$ on output, both at $\pm z$.

For the two routes choose $N$ by Proposition 3 with the above $B,g$, and large enough that $(2N+1)N^{-3}<b/10$. It applies uniformly since $h-s_f-H$ is within fixed multiples of $T$. Take all the window sizes sufficiently small as already specified, including $\alpha<z/16$, $2\alpha< u/(4W)$, $\sigma<z/8$ and the inequalities for the final link. The first two single pulses use Lemma 1 with $R=2$ and coefficient $\gamma$. Take a common $F_0$ larger than
$$
 1000(B+1)(N+1)(1+K_0)
$$
for every possible $N$, with $K_0$ the bound of Proposition 3. Then choose $M$ large enough for all pulses, including their duration bound. The two uses of Lemma 1 and the pulses of Proposition 3 may use the same $s$ in (P4). For these deterministic durations and choices, each link or pulse experiment and the ordinary interval tests involve disjoint layers between the different rows of the table. Thus the joint event has uniformly positive probability. For the routes only items 1–2 of Proposition 3 are needed.

## 2. Path comparisons

The following proof is in the full product array. All candidate paths used against a selected path stay in $|x|\le C_*$ by taking $C_*$ larger than the preceding connection radii, the specified tubes, and one extra unit. Thus they are available in any agreeing array. The selected paths to be tested also lie in the common region. Each of their portions is optimal for its endpoints there.

Say a pulse is used if the path visits one core and stays in that core's full tube throughout the pulse. The contribution to $e$ of a used pulse is at most its free maximum $f$ and also at most $f+2\alpha b-b\,d(\pi)$ on that portion since its diameter is at most $2\alpha$. On an unused pulse (P6),(P7) imply (P14) with constant one and the pulse's position coefficient. Let $f_1,f_2$ be the single pulse maxima and $Q$ the left total of Proposition 3. For each pair of required endpoints we have a competing path of score at least
$$
 f_1+f_2+Q-3C-20B-2
 \tag{P15}
$$
in $A$ units. Use all the free maxima on the prescribed side, and join successive endpoints by the ordinary connections and the links of that side. This uses the total mismatch at most one, the lower bounds on all route links, and the lower bound on the final link.

On the other hand, summing (P14), the pulse estimates and (P8) by (P1) from a starting position in $|x|\le1$, the score in $A$ units is at most the sum of the used maxima plus
$$
 3C+4(N+4)+N K_0+2 .
$$
Indeed the sum of position coefficients is below $b/2$, and each pulse contributes at most two extra units. Missing even one pulse makes this upper bound less than (P15), since the sum of any complete choice differs from $f_1+f_2+Q$ by at most one, and each free maximum is at least $F_0$. Once all pulses are used, a switch on any link, including the final link, costs a penalty of more than $200B$. All other full links give at most $20B+1$ in total. The first three ordinary pieces give at most $3C$ plus a bounded position allowance since their initial points are in $|x|\le1$. Such a switch or excursion leaving a link tube would again fall below (P15). Thus the pulse choices on the two routes agree with the respective prescribed endpoints. In particular at $H$ the paths are in distinct tubes.

At both ends of $[-2H,-H]$ the selected paths lie in the prescribed windows. The full kernels in the product array between these windows are realized in the common region. The selected portions therefore attain them. To see that the two inputs at $-2H$ agree, compare their two actual initial heights there with the additive kernel on the rectangle. The two winning inputs would also win at each other's outputs, which is impossible under uniqueness unless they are identical. This uses only the finite candidates in the common region. Since the selected predecessors are unique and shared in the same height evolution, the first backward meeting lies from $-2H$ to $H$. Throughout that interval, both paths are in $|x|<\epsilon_x/8$ by the confinement of the two connections near zero, the single pulse between them and the tube endpoints, including rounding for large $T$. This proves (P13) and the proposition.

