# Score intervals without a density assumption

## 1. Statement

Use the i.i.d. bounded nonconstant law with top mass below directed site criticality, compact set of difference labels away from zero and arriving layer convention of [96](../96-geometry/proof.md). Write $T,A,W,x,K$ as there. On the initial and final cuts take nonempty finite sets of stations $I,J$ with $|x|\le R$, $R\ge2$ fixed, and real offsets $p_i,q_j$ independent of the counted weights, held fixed by conditioning. Set
$$
 Y=A^{-1}\left(\max_{i\in I,\ j\in J}\{p_i+K_{0,T}(i,j)+q_j\}
                                      -\max_{i\in I}p_i-\max_{j\in J}q_j\right).
$$
For sufficiently large $T$ all pairs communicate.

**Theorem 1.** There exist $\alpha>0$, $P<\infty$ depending only on the law and the compact set of slopes such that for each $R,D\ge2$ there are $c_{R,D}>0$ and $C_R<\infty$ with the following properties. For each fixed $0<\epsilon\le1$ and all sufficiently large $T$ depending on $\epsilon,R,D$, uniformly over the above data,
$$
 \begin{split}
  \sup_{u\in\mathbb R}\mathbb P\{u\le Y\le u+\epsilon\}&\le C_R\epsilon^\alpha,\\
  \inf_{|u|\le D}\mathbb P\{u< Y< u+\epsilon\}&\ge c_{R,D}\epsilon^P.
 \end{split} \tag{S1}
$$
The lower bound still holds with the additional requirement that **all** geodesics between the listed stations stay in $|x|\le C_{R,D}(1+|\log\epsilon|)^P$, after increasing $P$ and decreasing $c_{R,D}$. It can also be imposed with
$$
      |K_{0,T}(i,j)/A-Y|\le \zeta \tag{S2}
$$
at every pair of stations in the two endpoint windows when the lists lie in those windows, each window is in $|x|\le R$ and has sufficiently small fixed diameter in $x$ depending on $\epsilon,\zeta,R,D$, for any fixed $\zeta>0$.

The length $\epsilon$ here is measured in units of $A$. In particular (S1) is compatible with lattice-valued scores. We prove the upper estimate by projecting on independent events of [98](../98-gains/proof.md) in many shorter intervals. For the lower estimate we move a cut separating two independent copies. We use no base-variable density.

## 2. Path estimates at the shorter scale

Take a large fixed integer $M$ and divide the time interval into $M$ successive pieces of sizes $h=\lfloor T/M\rfloor$ or $h+1$. Put $w=W_h$, $F=A_h$, and $\xi>0$ as in (G2) of 96, decreased if necessary so that $\xi<1/2$. We have uniformly for $T\ge2M$
$$
  c M^\xi\le W/w\le C M^{1-\xi},\qquad
            A/F=(W/w)^{1/2}.
 \tag{S3}
$$
The two shorter lengths have comparable costs and widths. Fix $\eta\in(0,\xi/4)$. Except with probability at most $C_R\exp(-c_R M^\theta)$, all geodesics between endpoints in the specified windows have full score at least $-M^\eta A$ and stay in $|x|\le M^\eta$ for all large $M$ and sufficiently large $T$. This follows from (G4) with a stretched exponential prefactor and (G3), using a smaller threshold by a fixed factor for the full lower bound in the confinement argument.

At each cut of this partition let $b$ be the integer part of the position in units $w$, using the same moving line as at scale $T$. For piece $l$ and bin $b$ of its starting station, there is a variable $U_{l,b}\ge0$ with uniform exponential tail such that every path $\pi$ through this piece starting in that bin and ending in bin $b'$ satisfies
$$
                 R(\pi)/F\le U_{l,b}-c_1|b'-b| . \tag{S4}
$$
Indeed use the first assertion of 96 at the shorter duration and take the least nonnegative multiplier, which depends only on that piece. Thus for each deterministic list $b_0,\ldots,b_M$ the $U_{l,b_{l-1}}$ are independent, $1\le l\le M$.

On the full lower score event above, each relevant geodesic satisfies
$$
 c_1 V_b\le M^\eta A/F+\sum_{l=1}^M U_{l,b_{l-1}},
                    \qquad V_b=\sum_{l=1}^M |b_l-b_{l-1}|.
$$
The first term is at most $M$ for large $M$ by (S3). For a large fixed $C_1$, the probability that some such list with $|b_0|\le(R+1)W/w$ has $\sum U_{l,b_{l-1}}>C_1 M$ is at most $C_R\exp(-c M)$. Indeed the sum would be at least $(C_1-1)M/2+c_1 V_b/2$. Apply exponential Markov with a sufficiently small fixed parameter $\lambda>0$ for each list and sum, at cost at most
$$
 C_R M e^{-\lambda(C_1-1)M/2}
  \left(C_\lambda\sum_{j\in\mathbb Z}e^{-\lambda c_1 |j|/2}\right)^M .
$$
Here $C_\lambda$ bounds the individual exponential moments. Choose $C_1$ large. It follows that both $V_b$ and $\sum U_{l,b_{l-1}}$ are bounded by a constant times $M$ on all relevant paths up to the stated error. Thus for some fixed $B\ge1$, on at least $M/2$ of the pieces of every such path,
$$
        |b_l-b_{l-1}|\le B,\qquad R(\pi_l)\le B F,\qquad
        |b_{l-1}|\le 2 M^\eta W/w. \tag{S5}
$$
Here $\pi_l$ is its restriction. The last inequality uses confinement.

## 3. Upper concentration bound

For each piece $l$ and bin $b$ in the range of the last condition of (S5), let $H_{l,b}$ be the event of the following simultaneous gains. From every starting station in bin $b$ to every end in the bins $|b'-b|\le B$ there is a connection of score at least $(B+2)F$ inside the tube of radius $C_2 w$ about the line through bin $b$ with velocity $v$. By [98, Theorem 1](../98-gains/proof.md), with $C_2$ fixed sufficiently large, the probabilities are at least $p_*>0$ for both shorter lengths at all sufficiently large $T$. The events are increasing and use only the weights in their respective tubes and counted layers. By taking bin indices modulo a fixed integer larger than $2C_2+3$, we divide these events into a bounded number of classes of independent events.

Fix a real $u$ and $0<\epsilon\le F/A$. Use the increasing event $E=\{Y>u+\epsilon\}$. On $\{u\le Y\le u+\epsilon\}$ choose a maximizing pair and path by a deterministic rule. Call $(l,b)$ available if the chosen path satisfies (S5) at $l$ and $b_{l-1}=b$ on that event. Then
$$
 \operatorname{Cov}(\mathbf1_E,\mathbf1_{H_{l,b}})
                   \ge p_*\,\mathbb P\{(l,b)\text{ available}\}. \tag{S6}
$$
Condition on every weight outside this tube in the piece, including those in the other pieces. On each such fiber the two events are positively associated, and the conditional probability of $H_{l,b}$ is its unconditional probability. If availability has positive conditional probability, some old path as in the definition is possible. Keep its parts before and after this piece and replace the whole connection by the one on $H_{l,b}$. The old endpoints of the piece are allowed, regardless of the route of the old path inside the piece. The part before the piece counts its ending site and the part after the piece omits its starting site. Thus the sum gains at least $2F$ under every filling satisfying $H_{l,b}$ with this exterior. In particular $H_{l,b}$ implies $E$ on this fiber. The conditional covariance is then the conditional probability of $H_{l,b}$ times the conditional probability of $E^c$. This proves (S6) by averaging.

The number of events is at most $C M^{1+\eta} W/w\le C M^{2+\eta-\xi}$. In each independent class the centered indicators are orthogonal with norms at most one. Hence the sum of squared covariances in a class is at most one by Bessel's inequality, omitting the zero variance indicators. By Cauchy–Schwarz the sum of all covariances is at most $C M^{1+(\eta-\xi)/2}$. From (S5)–(S6) we obtain
$$
 \mathbb P\{u\le Y\le u+\epsilon\}
       \le C M^{-(\xi-\eta)/2}+C_R\exp(-c_R M^\theta).
$$
For sufficiently small $\epsilon$ take $M=\lceil\epsilon^{-1}\rceil$, giving $\epsilon\le F/A$ by (S3). The trivial bound suffices for larger $\epsilon$. This proves the upper estimate of (S1).

## 4. Moving a cut between two independent arrays

Take independent arrays of the weights and use the same $M$ pieces as in §2. Let array $l$, for $0\le l\le M$, use the first $l$ pieces from the second copy and the rest from the first. Each has the original law. Use $K^{(l)}$ for the full kernel in array $l$ and $Y_l$ for the corresponding statistic with the same fixed lists and offsets. We claim there is $\kappa>0$ depending only on the compact slopes and law such that for large $M$ and then sufficiently large $T$, except with probability $C_R\exp(-c_R M^\theta)$,
$$
   \max_{1\le l\le M}\ \max_{i\in I,\ j\in J}
             |K^{(l)}(i,j)-K^{(l-1)}(i,j)|/A\le M^{-\kappa}.
 \tag{S7}
$$
In particular this bounds the successive absolute differences of the $Y_l$.

Here are the simultaneous estimates used in (S7). Use a sufficiently small fixed $\delta>0$. Constants $P_1,P_2,\ldots$ below are independent of $\delta$ for $0<\delta<1$. In each array require the following conditions.
* For all the full geodesics between the indicated windows, require score at least $-M^\delta A$ and confinement to $|x|\le M^\delta$. Require (G3) with $X\le M^\delta$.
* For all pairs of cuts at distance at least $T/4$, in $|x|\le 3M^\delta$, require the spatial modulus in (G4) with prefactor $C M^{P_1\delta}$ and exponent $\theta_1>0$.
* In each individual piece at the shorter scale, require score at least $-C M^{P_2\delta}F$ for all connections starting with $|x|\le 2M^\delta$ and ending within one station of the line of speed $v$ from that start. Here and below a lower bound on the score of a connection means existence of such a path, equivalently a lower bound on the kernel.

The first two conditions hold at the stated probability cost by (G3)–(G4). For the last, cover the starting positions by $C M^\delta W/w$ windows of width $w$ stations and apply (G4) at each individual duration in a window of radius $C M^\delta$ in short units about its own center. This gives the required prefactor and a stretched exponential error in $M$, for $T$ sufficiently large depending on $M$. All polynomial unions over pieces, arrays and positions in this cover preserve such an error after changing exponents and constants.

Fix two successive arrays and a full geodesic in the first. On their differing piece its score is at least $-C M^{2\delta} A$ by subtracting the two complementary scores, using (G3) and confinement. By (G3) on the piece, for some $\theta_0>0$ its displacement in $x$ is at most $C M^{2\delta-\theta_0}$ and the score divided by $A$ is at most $C M^{2\delta-\theta_0}$. If the suffix has duration at least $T/4$, preserve the prefix, and in the new array cross the changed piece from the same beginning to the station nearest its line of speed $v$. This costs at most $C M^{P_2\delta}F$. The suffix is common to the two arrays, and the modulus changes its optimal score in units of $A$ by at most
$$
       C M^{P_1\delta}\big(C M^{2\delta-\theta_0}+1/W\big)^{\theta_1}.
$$
The new endpoint is inside the required window. If the suffix is shorter, the prefix has length at least $T/4$ for large $M$. Use the connection to the old end of the changed piece from the station nearest its backwards characteristic line. Its start is within $2M^\delta$ in the original units and the prescribed displacement tolerance is satisfied. Keep the suffix and adjust the prefix by the modulus at its final site.

The errors in units of $A$ are bounded by a sum of the displayed modulus error, $C M^{2\delta-\theta_0}$ and $C M^{P_2\delta-\xi/2}$ by (S3). Choose $\delta$ so small that all powers are strictly negative and then $T$ large for fixed $M$. The same comparison starting from a geodesic in the second array proves (S7), decreasing $\kappa$ as needed.

## 5. Lower interval probabilities

For every fixed $R,D$ with probability at least $p_{R,D}>0$ we have both $Y_0<-D-1$ and $Y_M>D+1$ for large $T$. The first uses the all-path loss of 96. For the second apply 98 with gain $D+2$ to the two sites of maximal offsets. The two arrays are independent. Choose $M=\lceil C_{R,D}\epsilon^{-1/\kappa}\rceil$ with the constant sufficiently large so the exceptional probability in (S7) is less than $p_{R,D}/2$ and $M^{-\kappa}<\epsilon$. For every $|u|\le D$ at least one $Y_l$ then lies in $(u,u+\epsilon)$ on the intersection of the good events. Indeed take the first strict excess of $u$. The union bound and equality of the marginal laws give a lower bound $p_{R,D}/(2(M+1))$. This proves (S1).

Confinement of all listed geodesics follows at a cost less than one quarter of this lower bound by (G3)–(G4) with the stretched exponential prefactor for fixed $R$, choosing the radius stated in the theorem with sufficiently large constant and power. For (S2), take the spatial modulus at cost less than another quarter of the lower bound, then reduce both window diameters so the oscillation of $K/A$ is at most $\zeta$. The variable $Y$ is between the smallest and largest listed kernel values in these units, by testing the two largest offsets together for the lower bound. This proves the remaining assertions.
