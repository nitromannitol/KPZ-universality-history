# Outgoing paths in an individual history

Use [57](../57-common/setup.md), its witnesses from [55](../55-center/prices.md), and the same spatial and cost units. Here $B=B_{\rm pre}$, so $B\ge100$ and $B_0,D<B/50$. Write $H_Y^{\rm old}$ for the witness terminal height, $t_1$ for the actual time corresponding to $s_1$, and $z$ for the recorded adjusted integer of this history. All local times still refer to the cell center.

## 1. The remaining geometry

Let $L=L'_0+1$ with $L'_0$ from Proposition 2 of 55. For clarity $L$ in this file is a position, distinct from the constant in the fine index gap. Take $L'_0\ge 1$. Fix $g>0$ smaller than $\min(1/16,Z b_-/10)$. Set
$$
 z_j=(1-j/N)z_T+(j/N)L,\qquad 0\le j\le N.
$$
Here $N$ is a large fixed integer, $z_T$ the positive outgoing location of 57 (the subscript $T$ there denotes the macro duration). From $s_1$ to the top time $2T$ place $N+1$ double pulses numbered $0,\ldots,N$ centered near $-z_j,+z_j$, with duration $\tau$ as in 57. Start the first at $s_1$ and end the last at $2T$. Between consecutive pulses use $N$ ordinary intervals of equal length
$$
 s=(2T-s_1-(N+1)\tau)/N,\qquad T/N\le s\le 2T/N,
 \tag{OU1}
$$
taking $M$ of [54](../54-routes/pulse.md) sufficiently large after $N$ to ensure this. Call these intervals links $1,\ldots,N$. Write $D_s=w/W(s)$. Then
$$
 cN^\eta\le D_s\le C N^{1-\zeta}.
$$
For link $j$ take tubes of radius $g$ centered on the moving lines $-z_{j-1},+z_{j-1}$ and endpoint windows of radius $2a$ at the two respective left and two respective right locations at its cuts. The displacement in moving coordinates is at most $L/N$ on a correct link, so the geometry of [54, Lemma 4](../54-routes/tune.md) is available with a fixed endpoint parameter. All these tubes lie in the box, and the two tubes at each link are disjoint. The endpoint windows contain the respective pulse windows including the allowance for rounding the pulse centers. The first pulse's two entrance windows are contained in $J_L,J_R$. All exit positions from the last pulse's two tubes lie strictly to the left of the witness site $x_F$ and strictly to the right of the witness site $x_G$, respectively, at the top time, by (CX7) and the margin of one in $L$.

Use the following requirements, which will be obtained in [the cost assignment](assignment.md).

* At each pulse take (RT4)–(RT6) with $\kappa=1/(N+1)$, $\gamma\le N^{-3}$ and $R\ge2$. Use gain $F$ as in 57, which may be increased after $N$. Denote the two free prices by $p_{j,L},p_{j,R}$ for the suffix only and set $Q=\sum_{j=0}^N p_{j,L}$.
* At every link require (RT9). On the indicated same-side endpoint windows require every extended optimum value to equal its restriction to the corresponding link tube and every such charge to have absolute value at most $20B/N$ in the macro units. From (RT9) take $N$ sufficiently large that every cross-link, and every same-side link path leaving its tube with the prescribed endpoints, costs more than $200B$ in macro units. Indeed the diameters are at least $g/2$, the starts are in a fixed compact set, and the positive coefficient tends to infinity.
* Take $a$ as small as needed for these requirements, with $a\le 1/(N+1)$. Require $N$ large enough that $(2N+1)N^{-3}<\min(b/4,1/(D+1))$ and the coefficient of $d(\pi)$ in (RT9) is at least one.

In what follows, a side $\iota=L,R$ specifies a restricted extended calculation from one of the two windows at $s_1$. It uses just the corresponding pulse and link tubes in order, with the matching sites at each cut lying in the pulse tube and the endpoint window of the link. At the top use the actual extended suffix **above** the box to either terminal. All starting sites are taken inside the first pulse tube for that side. Costs are integers before charging.

## 2. Forcing the actual winners

**Proposition 1.** Assume the prefix conclusions of [57, Proposition 1 and Corollary 2](../57-common/force.md) and the requirements of §1. For all sufficiently large $F$ after $N$, the actual sweep paths to both terminals from $s_1$ through the top are included in the respective restricted calculations, each on one single side throughout. 

**Proof.** Normalize the cost to $Y=F,G$ by subtracting $H_Y^{\rm old}$ and dividing by $\sqrt w$. The same letter $F$ denotes the gain when used as a numerical bound. For a candidate from any site at $s_1$ through the top the normalized value is its $\widehat H$ there plus its charges through the top and the price $R_Y$ of (CX6). Use either side, all its free prices, and optimum connecting paths in its link tubes. These connections exist by the requirements on the windows. By (CM4), (CX6), the sum of the $20B/N$ errors and the price matches, we get an upper bound
$$
 P_*+Q+25B .
 \tag{OU2}
$$
Here $P_*$ is the prefix price sum of (CM3). The bound is negative when the gain is large. A path avoiding the box has normalized cost at least zero, so it suffices to consider the segment from its first to its last contact as in (CX8).

Divide the segment at $s_1$ if traversed. Use (CM5) on its prefix part. On the suffix, count a pulse as used when the full interval is present, its core visited and the path stays in that side's tube. As in (CM6), on a partial pulse with a cut interior to the pulse that cut is lateral, since $s_1$ is the start of a pulse and the top time its last end. Hence an unused pulse piece satisfies a lower bound $d(\pi)-1-N^{-3}|x_0(\pi)|$ by (RT5)–(RT6). A used pulse contributes at least $p_{j,\iota}-2a+d(\pi)$, using its diameter in the tube. At a link use (RT9), with the position loss $N^{-3}|x_0|$. For this preliminary estimate take $K_N<\infty$ bounding the absolute constant loss of (RT9), uniform over the length range (OU1) and independent of $F,a,M$. The part before the first contact and after the last costs at least $-2B_0$ in total by (CX8). Omitted intervals have zero contribution.

When applying (RT3) include the possible prefix term with its coefficient $b/2$ in (CM5), without a further position loss for that term. The path starts at a contact within $D+1$, and the total remaining position coefficient is at most $(2N+1)N^{-3}$. Thus if $J$ is the set of used suffix pulses the lower bound on the full normalized value is at least
$$
 P_*+\sum_{j\in J}p_{j,\iota(j)}
                  -B-2B_0-4(N+1)-N K_N-2 .
 \tag{OU3}
$$
This includes the possibility of no prefix portion and also of no suffix portion, using $P_*<0$ for the former. If any pulse is missing the sum is at least $Q+F-1$ since the total price mismatch is at most one. Choose $F$ larger than $100 B+10(N+1)(1+K_N)$. Then (OU3) contradicts (OU2). Thus every suffix pulse is used by a winning path.

In particular the path is in $J_L\cup J_R$ at $s_1$ and in one of the two exit windows at the top. We now use those cuts and their prices directly. A link connecting different sides or leaving its designated tube costs more than $200 B$, and at every other link the charge is at least $-20 B/N$, since the endpoints there are on the same side. If even one expensive link occurs, a lower bound from (CM4), (CX6) and the free prices is
$$
 P_*-B+Q-1+200B-20B-B_0>P_*+Q+25B,
$$
a contradiction. The path therefore stays on one side in the indicated tubes. $\square$


## 3. The two scalar calculations

Use the relative lists $(r_l)$ from (CM8) as the input offsets, and write $A_{\iota,Y}$ for the integer minimum in the restricted calculation to $Y$, for side $\iota$. This minimum is finite by the candidates with all free prices and the finite suffix prices. In the notation of (CT3) put
$$
 a_\iota=A_{\iota,F},\qquad b_\iota=A_{\iota,G}.
$$
The four costs use the fixed exterior, relative lists and the outgoing clocks after $s_1$ alone. Proposition 1 implies
$$
 H_F^{\rm new}=\min(U+a_L,V+a_R),\qquad
 H_G^{\rm new}=\min(U+b_L,V+b_R).
 \tag{OU4}
$$
Indeed any restricted extended candidate gives an upper bound on the ordinary output and the actual raw path attains that output, including the minimum for its suffix above the box. In a tie, one extended minimizer at the $s_1$ cut is available from each tied group. The actual ancestor is last among **all** extended minimizers by [49, Lemma 2](../49-arms/gap.md). Thus the later group in the common order wins, by Corollary 2 of 57. When the groups selected at the two terminals differ, their comparison is inherited from that common order. The left group is then selected at $F$ and right group at $G$ by order preservation in physical space.

The two computations for one side have exactly the same set of restricted paths up to the top. From (CX7) at all their possible exits,
$$
 a_L-b_L\le z<a_R-b_R .
 \tag{OU5}
$$
For example each cost to $F$ on the left is at most that of the same path to the top followed by the suffix to $G$, plus $z$. On the right each such comparison has difference at least $z+1$. Take minima.

If both selected sites are from the same group their meeting occurs at or later than $h+\tau$, strictly after all times in the recorded cell. If the selections differ, the meeting-in-$d$ test for any descendant $d$ is exactly the one for the common reference pair, and $\chi=\chi_0$. Apply [50, Lemma 1](../50-conditional/adjust.md) to (OU4)–(OU5). We obtain the exact equivalence
$$
 \begin{split}
 &\{\text{actual merger in }d,\ Z^\#=z\}\\
 &\hspace{5mm}\Longleftrightarrow\
   \{\text{reference meeting in }d,\quad m^\circ=z-a_L+b_R\},
                      \qquad \chi=\chi_0\ \text{on success}.
 \end{split} \tag{OU6}
$$
All tie choices are accounted for in $m^\circ=U-V-\chi_0$. This implication uses the good prefix and suffix events. It does not claim that a typical unrestricted realization has this form.

