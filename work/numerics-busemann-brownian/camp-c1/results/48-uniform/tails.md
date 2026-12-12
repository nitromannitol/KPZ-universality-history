# Uniform estimates for the charged kernel

Use [43](../43-kernel/extended.md) and write $t\ge1$, $w=W(t)$. Take windows $|j(l)|\le Bw$, $|j(k)-vt|\le Bw$, with common translations allowed. Constants refer to the same fixed model and label. We quantify the short list of bounds needed to apply [47](../47-lattice/mass.md) at arbitrary levels. The exponents in this note are finite and may be enlarged.

**Lemma 1.** Some $H<\infty$ has the following properties for every $R\ge2$ and $t\ge C R^H$.

1. With $B\le R$, except with probability $C_q R^{-q}$ for any fixed $q\ge1$, all the charged costs on the windows have absolute value at most $C R^H\sqrt w$.
2. With $B\le R$, the probability that **all** these costs are at least $R\sqrt w$ is at least $\exp(-C R^H)$.

## 1. Upper tail

We detail the polynomial dependence in [43, Lemma 2](../43-kernel/extended.md). By (SG1), (SG7) and $w\ge c\sqrt t$, choose $H$ large so the pairs are reachable for $t\ge CR^H$ and the following tilts are within the chosen compact label interval. Use $p\pm A/\sqrt w$ with $A=C R^L$, $L$ a sufficiently large **fixed** exponent. In both rate orders we have
$$
 |\widetilde v-v|t\ge c A^\beta\max(w,\widetilde w),
 \quad |\widetilde\lambda-\lambda|\le C A/\sqrt w,
 \qquad \widetilde w=W(t;\widetilde p)
$$
for a fixed $\beta>0$, by [RA6 and its proof](../40-rates/position.md) with the same doubling comparison for all such $A$. Explicitly the half-interval of labels between $p,\widetilde p$ gives a length comparable at the two bases by (SG6), and for $\widetilde w\ge w$ one uses the power lower bound at $\widetilde p$ comparing the radius $A/\sqrt w$ to $1/\sqrt{\widetilde w}$. Take $A^\beta$ large compared with $R^2$. The required bracketing for the two gradients at radius $(R+3)w$ therefore fails with probability at most $C_q R^{-q}$ by the extreme paths and (OR5). The stationary bounds in this comparison are uniform also in the swapped order as in [37, Lemma 4](../37-avoidance/dual.md).

On each tilted profile the centered spatial oscillation at this radius has every fixed $q$-norm at most $C_q\sqrt{Rw}$. After adding the slope difference the gradient bound in each variable for the charge has size at most $C(R^2+RA)\sqrt w$ except with the same type of loss, by taking high moments. Anchor one entry at the actual stationary input to the central output as in 43. That input is in the enlarged window except with probability $C_q R^{-q}$ by (OR5), and its absolute charged cost is at most $C R^2\sqrt w$ with the same probability allowance, by the characteristic and spatial moments. This proves the first assertion, with $H$ sufficiently large. All such moments used before taking the probability bound are available in every fixed order.

## 2. A simultaneous high event

Take $M=\lceil C_0 R^2\rceil$, $u=t/M$ and $w'=W(u)$. We have $w'\ge c w/M$ by (SG1), and $u$ is sufficiently large by increasing $H,C$. On each step of duration $u$ divide the input stations into bins of width $w'$ relative to the predicted center $viu$ at step $i$, starting at $i=0$. Write $b$ for the resulting integer bin index. By (KE3), with probability at least $1/2$ we have simultaneously over all steps, all inputs and outputs,
$$
 E_{iu,(i+1)u}(l,k)/\sqrt{w'}
 \ge c\,|j(k)-j(l)-vu|/w'- C_1(M^2+\sqrt{|b|}) .
 \tag{UN1}
$$
Indeed sum the intercept tail bounds over all indices and the $M$ steps, with a moment larger than four and $C_1$ sufficiently large. This is an increasing event in the opportunities, since each uncharged entry can only increase upon insertion. Infinite entries satisfy the bound automatically.

Let $x_i=(j_i-viu)/w'$ be a sequence of positions of a candidate path through the cuts, beginning inside the required input window. Then $|x_0|\le C R M$. If $X=\max |x_i|\ge D$ for $D=C_2 M^6$ and large fixed $C_2$, (UN1) bounds the total cost in units of $\sqrt{w'}$ below by
$$
 c(X-C R M)-C_1 M(M^2+\sqrt{X+1})\ge M.
$$
For positions within this range impose on **each** step the fast flat event (CE1) of [38](../38-cells/flat.md), with $F=4$, on all terminal stations of that step within $D w'$ of the corresponding center. Cover by $C(D+1)$ translates of intervals of $w'$ stations and take the flat profile in the coordinates of the translate. The path inequality at every prescribed input, using the rounding error of the flat initial heights, gives charged cost at least $\sqrt{w'}$ to every such output including first phases. The events each have probability bounded below by a fixed positive constant. All are increasing, so they occur together with (UN1) with probability at least $\exp(-C M(D+1))$, by Harris. This use of Harris follows by finite clock bins and finite station truncation as in 43. For (UN1) one may first test a finite list of inequalities and then take the decreasing intersection.

Thus all paths through the word from the input window have total charged cost at least $M\sqrt{w'}$, which is at least $R\sqrt w$ for large enough $C_0$. This proves the second assertion with a common sufficiently large exponent $H$. $\square$

