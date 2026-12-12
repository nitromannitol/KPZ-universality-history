# A comparison for the clock cut

Fix a label $p$ and rates as in [the excursion lemmas](excursions.md). Split a stationary sweep process at time $-s$, observe $D_0$ at zero and put $n=W(s;p)$ as in [34](../34-ages/ancestry.md). Use $h$ for the profile at the split. The comparison is independent of the history up to that split.

## 1. The dual profile

On the clock opportunities from the split to zero run a second process in reverse time. At station $k=-j$ put $D'_k$ at the old $P_j$ site, $P'_k$ at the old $D_j$ site. Use the corresponding opportunity at each site. Thus the process has first-phase rate $b$ and departure rate $a$. Start at the terminal time from
$$
 D'_k=P'_k=
 \begin{cases}0&k\ge0,\\+\infty&k<0.\end{cases}
$$
Use the same minimum rule as in 35, with a finite number plus $+\infty$ interpreted in the extended order. At reversed duration $s$ denote the outputs by $C_k=D'_k(s),\ \bar C_k=P'_k(s)$. These are nonnegative and
$$
 C_k\le\bar C_k\le C_k+1 .
$$
In particular they are finite for $k\ge0$. The exact cut on the input is
$$
 D_0(0)=\min_{k\in\mathbb Z}\{h_{D_{-k}}+\bar C_k,\ h_{P_{-k}}+C_k\}.
 \tag{AV8}
$$
Here heights on the right are those at time $-s$. The equality is valid also for the other feasible inputs on the same sweep with the word fixed.

To verify this, the condition on the final profile that $D_0\ge m$ is exactly the condition that both heights at all $j\le0$ are at least $m$. More generally let the threshold at each coordinate be $m$ minus its current dual value at the corresponding site, allowing $-\infty$ as a threshold. This is a feasible threshold profile $x$. At a forward opportunity of site $l$, all input coordinates other than $l$ satisfying their thresholds ensure $U_l\ge x_l$ by feasibility of $x$. The weakest remaining threshold on $l$ given these others and feasibility of the input is the maximum of $x_k-d_{kl}$ over constraints $h_k\le h_l+d_{kl}$, using the costs from (SP6). It is necessary by these constraints, and permitting any value above it consistent with the input profile is sufficient. This is exactly the indicated dual update after negation and reflection. It preserves threshold feasibility. This proves the identity for finite opportunity lists, as in [C4](../../checks/c2-0411/contact.md).

For the line one can first suppress clocks outside a large finite interval. The forward observation and all dual coordinates in any fixed finite region stabilize almost surely as the interval grows, by the ordered-tuple bound of 35. On the left of the initial dual step the finite values propagate only by a nearest-neighbor ordered chain from that step, hence reach a bounded random distance in the given time almost surely, uniformly under these truncations. As $k\to+\infty$, $h_{D_{-k}}\to+\infty$ by the moment bound (ST1) and Borel–Cantelli. Since the dual values are nonnegative, the infimum uses only a finite range once the forward observation has stabilized. This proves the attained minimum (AV8), also on the sweep where all heights change by at most one.

Let $\mathcal L_s$ be the ancestor of $D_0$ in the sweep of [35](../35-order/ancestors.md). Then $\mathcal L_s$ is among the minimizing sites of (AV8). In fact in a finite backward cone of dependence for $D_0$ the identification of the raising step by its ancestor follows by the concatenation of edge images in 35. It gives a rise by one on comparing the two inputs $h^{[\mathcal L_s]}$ and $h^{[\mathcal L_s]}+e_{\mathcal L_s}$ with the same word. The values at these two inputs are respectively $D_0(0)$ and $D_0(0)+1$ by monotonicity and the output difference. Just the one term of (AV8) is changed, so it must have been a minimizing term at the first of the two inputs. Its height agrees there with its height at $h$.

## 2. Comparison with stationary data

For $K\ge1$ put $\widetilde p=p+K/\sqrt n$, taking $s$ large at fixed $K$. Run a stationary process with that label and with reversed phase rates using the same reversed opportunities, independent stationary initial data and the order of 35. Write $Y_k$ for its **downstream** departure heights at duration $s$, $\widetilde v=v(\widetilde p)$ and $\widetilde\lambda=\lambda(\widetilde p)$.

**Lemma 4.** For each fixed $B<\infty$ there is an event measurable using only the added stationary sample and the clocks after the split such that, on this event, for all integers $k<l$ in $[v s-Bn,v s+Bn]$,
$$
 C_l-C_k\le Y_l-Y_k.
 \tag{AV9}
$$
The upper limit as $s\to\infty$ of the failure probability tends to zero as $K\to\infty$. Also $|\widetilde\lambda-\lambda|\le C K/\sqrt n$.

**Proof.** First we check
$$
 \lim_{K\to\infty}\liminf_{s\to\infty}
   \frac{(\widetilde v-v)s}{n+W(s;\widetilde p)}=\infty .
 \tag{AV10}
$$
Use the measure $\nu$ and $L_p(d)$ of [33, shape](../33-growth/shape.md). By (SG6), (SG11) and the power comparison following (SG12), with $d=K/\sqrt n$,
$$
 \rho(p)-\rho(\widetilde p)\asymp L_p(d)
 \asymp L_{\widetilde p}(d),\qquad
 L_p(d)\ge c K^\beta n/s
$$
for some $\beta>0$ at all sufficiently large $s$ for fixed $K$. The first assertion uses the common interval between the two labels. The second compares $n^{-1/2}$ with $d$. If $\widetilde n=W(s;\widetilde p)\ge n$, use (SG11) at $\widetilde n^{-1/2}$ on the other label and the same power comparison to get $L_{\widetilde p}(d)\ge c K^\beta\widetilde n/s$. These constants are uniform on the compact interval of labels used for large $s$. The speed is $1/G(\rho)$, where $G'$ is positive and locally bounded above and below on the relevant range. This proves (AV10). Since $\mu_2$ is the maximum of $G(x)-px$ attained at bounded $x$ on this compact interval, $\lambda=\mu_2/p$ has the stated Lipschitz bound.

By (OR5) for the reversed-rate process, the station of the sweep ancestor of the rightmost tested $Y_l$ at the start of the reverse-time evolution lies within $O(W(s;\widetilde p))$ in first norm of $l-\widetilde v s$. To justify uniformity and the rate order here, the position bound in (OR5) uses (OR1), (OR6) and only the single-update part (AG2) of [34](../34-ages/ancestry.md). The latter uses (AG4), the stationary departure count bounds and the path estimates (SW18), (SG1), (SG7) with uniform constants, as well as the upper bound $b$ on clock rates. All hold for the swapped system by the identity of the departure law in Lemma 3. The proof of (AG2) tracing an actual advance applies in either phase order. The finite sweep requires only positive rates. Therefore by (AV10) the probability that this ancestor lies at station zero or to its right has the indicated vanishing upper limit. On the complementary event all the stationary paths from the tested sites start strictly to the left of station zero, by physical order of their ancestors.

For $k<l$ take a minimizing clock path to $C_k$ and the sweep ancestor path to $Y_l$. Both are minimizing paths by the minimum substitution rule. The first starts at a nonnegative station because of the infinite heights to the left, and the second at a negative station. At the end they are in the opposite physical order. They must meet, since only one site changes at an opportunity and a backward step from that site goes to a neighbor. Exchanging the continuations gives candidate paths for $C_l$ and $Y_k$. The sum of costs, including the initial heights in their respective systems, is unchanged. Hence $C_l+Y_k\le C_k+Y_l$. This proves (AV9). $\square$

