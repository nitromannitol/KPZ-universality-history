# Local agreement after a common word

Keep the stationary system of [35](../35-order/ancestors.md) at a fixed label $p$. The local state on a station interval consists of **all** the heights there up to a common translation and the restriction of the total order of all its coordinates.

**Theorem 4.** Take any coupling of two initial stationary sweeps with the ordinary label $p$ law and with the estimates of 35–38, using independent fresh clocks common to the two processes for duration $s$. The initial coupling can vary with $s$. With $n=W(s)$, the local states of their outputs on $[-m,m]$ agree with probability tending to one for every $m=o(n)$. More precisely,
$$
 \lim_{\epsilon\downarrow0}\limsup_{s\to\infty}
 \ \sup_{\text{couplings}}
 P\{\text{local states differ on }[-\epsilon n,\epsilon n]\}=0 .
 \tag{WO12}
$$
There is also a version for an arbitrary second input already close on an input window, proved first below. The labels and rates are held fixed. The result concerns agreement for a window small compared with a width. It gives no limit for an order comparison at separation comparable with $n$.

## 1. Stability close to one stationary profile

Use one stationary sweep as the reference and the clock word of duration $s$. For fixed large $B$ consider the input stations in $I_B=[-vs-Bn,-vs+Bn]$. Take a second feasible profile and sweep, required only to have
$$
 \max_{i:\,j(i)\in I_B}|H'_i-H_i-z|\le d\sqrt n
 \tag{WO13}
$$
for some common $z$, and to have the ancestors of its two bounding terminal departures inside $I_B$. For the terminal station window $[-\epsilon n,\epsilon n]$ use as bounding departures those at stations $-\lfloor\epsilon n\rfloor-1,\lfloor\epsilon n\rfloor$. These bound the whole tested list in physical order. We show that, apart from events of vanishing probability, the two local outputs agree for **all** such choices. More precisely for any prescribed tolerance one can first choose $B$ sufficiently large, then $\epsilon$ and $d$ sufficiently small depending on $B$ and the tolerance, so that for large $s$ the exception probability is below the tolerance. The high probability events involve the reference and the word only.

For the reference the probability of an ancestor of either bounding departure lying outside $I_B$ can be made arbitrarily small by (OR5). The probability the two reference ancestors differ is at most $C(\epsilon+1/n)$ by the same estimate. Thus usually both are the ancestor of $D_0$ itself. Choose a parameter $0<\alpha<1$ independently of $\epsilon,d$ for now. For each bounding departure, on the event in (WO13) and the specified localization, the two ancestors in the two systems both give values within $2d\sqrt n$ of the ordinary height minimum on the reference input, with the ordinary integer word costs and with no extra initial walks. Indeed both minimize for their own initial profiles. If their stations are separated by more than $\alpha n$, two deterministic intervals from a grid on $I_B$ with mesh at most $\alpha n/4$ contain them and have gap at least $\alpha n/2$. The minima on these two sets with the ordinary reference offsets therefore differ by at most $2d\sqrt n$. Conditional on the word those offsets are independent of the reference input. Apply [SP2](../36-separation/ties.md) with the two ordinary input collections with finite costs, omitting a grid pair if either list is empty. A finite union bound shows that at fixed $B,\alpha$ the upper limiting probability can be made arbitrarily small as $d\downarrow0$, uniformly in the two terminal positions. This event excludes **every** competing second profile giving such separated ancestors.

It follows that the terminal ancestors for all sites and both inputs lie within $\alpha n$ stations of the reference ancestor of $D_0$, outside the indicated exceptions. Cover $I_B$ by $O_B(1/\alpha)$ deterministic intervals of length at most $5\alpha n+5$ so that the $\alpha n$ neighborhood of every station in $I_B$ is contained in one such interval. Use the terminal window in (WO12) with $\epsilon\le\alpha$. By [WO4](rank.md) the expected number of these input intervals making an exceptional rectangle with this terminal window is at most $C_B$ uniformly for large $s$. The list of such intervals is measurable from the word. By [WO10](reverse.md), the probability the reference ancestor lies in **any** interval of this list can be made arbitrarily small by choosing $\alpha$ small. Indeed first truncate the list size at a large constant using its expected bound and then use the expected conditional supremum in (WO10) at radius $6\alpha n$ for each center. Changing the spatial indexing to downstream does not affect this estimate. Thus with the indicated probability a nonexceptional rectangle contains all the ancestors. The exact agreement conclusion following (WO3) now applies.

The choices in this proof are first $B$, then $\alpha$, then upper bounds on $\epsilon\le\alpha$ and on $d$. These bounds hold for all smaller $\epsilon,d$, with $\epsilon$ determining the deterministic terminal window. All local approximation arguments preceding (WO3) choose an input rectangle only. On that rectangle both the order and all integer height differences agree without approximation.

## 2. Two stationary inputs become close

For a common word of duration $a\ge1$ put $N=W(a)$. Write $U_l$ for the difference of the two output heights at coordinate $l$, with arbitrary common pins in each profile. On a deterministic window of $N$ consecutive stations,
$$
 E\sum_{l,l'\ \mathrm{consecutive}} |U_l-U_{l'}|\le C\sqrt N ,
 \tag{WO14}
$$
where a pair of consecutive sites refers to the physical order on both phases. No spatial invariance of the joint coupling is required.

To see this, take the alternating extrema of $U$ as in (AV4) of [37](../37-avoidance/excursions.md). At maxima use the minimizing ancestor in the **second** system if $U$ is the first height minus the second, and at minima use that in the first. This ensures that at a maximum $U$ is bounded above by the input difference there, and at a minimum bounded below by the selected input difference. Two consecutive chosen paths cannot meet. If they did, exchanging the tails would yield an assignment with the two input systems interchanged and with the same sum of costs and initial values. The minimum property would then contradict the strict change of $U$ between those extrema. Thus the list of selected input sites is strictly increasing. Its length is bounded in second norm by [CE4](../38-cells/count.md) for the two stationary sweeps. Its entire range lies in a neighborhood of radius $R N$ about the predicted input center, except for probability $C_q R^{-q}$ for each $q$, by applying (OR5) to the extreme bounding departures in both systems. For $R\ge 3$, the maximum absolute difference on this larger interval of the two input profiles, after pinning them at the same station nearest the center, has $u$-norm at most $C_u\sqrt{RN}$ by (ST1) and dyadic summation. The linear slopes cancel. Dyadic subdivision in $R$ and Hölder give second norm at most $C\sqrt N$ over just the selected sites. The variation is at most twice that maximum times the length of the list, proving (WO14) by Cauchy–Schwarz.

For the localized form we will need invariance of the coupling under spatial shifts. If the inputs are independently sampled, the coupled processes are jointly translation invariant in their height differences and order. In that case (WO14) implies
$$
 E\sum_{l,l'\ \mathrm{consecutive\ in\ }J}|U_l-U_{l'}|
       \le C (1+\# J)/\sqrt N
 \tag{WO15}
$$
for every deterministic interval $J$ of stations. Indeed each adjacent pair type has a common mean variation and both appear at least $N-1$ times, using large $N$.

## 3. Splitting the common word

First take independent stationary inputs. For a small fixed $\lambda_0\in(0,1/2)$ use the last $b_0=\lambda_0 s$ units of the common word in Section 1 after evolving for $a=s-b_0$. Write $n'=W(b_0)$. By (SG1) we have $N=W(a)\asymp n$ and
$$
 c_{\lambda_0} n\le n'\le C\lambda_0^\eta n .
$$
At time $a$, apply (WO15) to $[-vb_0-Bn',-vb_0+Bn']$. It gives (WO13) at the new width $n'$ except with probability at most $C_B\sqrt{n'/N}/d$ for large $s$, by pinning at one site of the interval. By (OR5) both sets of bounding ancestors for the last word are localized as required with high probability for large $B$. The intermediate states are individually stationary and independent of the last word.

Given a tolerance, choose $B$, the local window fraction and $d$ as in Section 1. Then choose $\lambda_0$ small for the variation error. Finally $\epsilon$ in (WO12) can be taken small enough that $\epsilon n$ lies within that local fraction of $n'$ for large $s$. This proves (WO12) for independent stationary inputs. For an arbitrary coupling use a third independent stationary sweep, common clocks for all three and a union bound on the two comparisons with this third sweep. This removes all requirements on the joint initial law beyond the marginals and independence of the fresh word. $\square$

