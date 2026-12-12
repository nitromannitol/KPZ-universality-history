# Forcing paths through prescribed windows

Throughout 70 use independent uniform weights at $t_*$, the record $T$, $W=w_T$, $A=A_T$, layer coordinates, scores and notation of [67](../67-kernels/regularity.md). In the transverse variable $x=(i-vs-c_*)/W$ use
$$
 e(\pi)=\operatorname{score}(\pi)/A,\qquad
 d(\pi)=\operatorname{diam}_x\pi,\qquad x_0(\pi)=\text{initial position in }x.
$$
Here $d(\pi)$ is a nonnegative diameter, distinct from the signed mean $d$ of [63](../63-shift/proof.md). Cuts are at integer layers and an interval uses all layers strictly after its first cut through its last. We say an exterior passes a test if it belongs to a measurable set specified in the statement, with the given bound on its failure probability under the product law. The fresh set is a deterministic subset of the counted vertices. It can be the entire array in the interval.

Two observations will be useful repeatedly.

* In a concatenation of pieces with bounds $e_i\le f_i+C_i-b_i d_i+\gamma_i|x_{0,i}|$, if one position is within $D$ of zero then
$$
 e\le\sum_i(f_i+C_i)+D\Gamma-\sum_i(b_i-\Gamma)d_i ,
 \qquad \Gamma=\sum_i\gamma_i .
 \tag{P1}
$$
This follows since $\max |x|\le D+\sum_i d_i$. The bound works also with endpoint displacements in place of diameters throughout, if the bounded position is one of the cuts.
* If $s$ is a record with fixed parameters and $1\le s\le T$, put $M'=T/s,\ F=A_s,\ u=w_s$. From [65, (E1),(E5)](../65-records/scales.md),
$$
 c(M')^{-1+\eta}\le \min(F/A,u/W)
 \le \max(F/A,u/W)\le C(M')^{-\eta},\qquad
 (F/A)(W/u)\ge c(M')^\eta .
 \tag{P2}
$$
Here and below $\eta>0$ can be decreased to take a common exponent. In particular the first two bounds with the same order apply to both ratios. For any $0<\gamma\le1$ there is a prefactor $X\ge1$ with stretched exponential tail, uniform in $s,T,\gamma$, such that on one fixed interval of length $s$ all pieces have
$$
 e(\pi)\le C(F/A)\big(X+1+\log M'+|\log\gamma|\big)^P
                   -c (F/A)(W/u)\,d(\pi)+\gamma |x_0(\pi)|.
 \tag{P3}
$$
Use (K1) at $s$ with the same moving line, ignoring the further powers in the duration. The position logarithm becomes $\log(2+(W/u)|x_0|)$. Use $W/u\le C M'$, $\log(2+z)\le|\log\gamma|+\log(2+\gamma z)$ and $\log(2+z)\le C(1+\sqrt z)$, absorbing a linear term by the quadratic inequality. The variable can be chosen from the score tests on the interval alone. The same proof works on intervals of lengths within fixed factors of $T$, with all factors in (P2) then comparable to one.

## 1. A large positive score in a tube

We call the short interval of the following lemma a pulse. Use one or two prescribed centers in $|x|\le L_0$ separated by more than $4\alpha$ in the two-center case, and a radius $0<\alpha<1/8$. At the beginning of the interval round each to the nearest station, with consistent tie rule. Use tubes of radius $\alpha$ in $x$ about lines of velocity $v$ through these rounded centers. The free maximum $f_z$ is the largest $e$ over paths traversing the whole pulse inside the tube of center $z$, both endpoints free there.

**Lemma 1.** Fix $F_0,R\ge2$, $0<\kappa,\gamma\le1$ and the above geometric bounds. For all sufficiently large fixed $M$ and then sufficiently large records $T$, use (E13) at $T$ with $L=M$ to take
$$
 c T M^{-P_0}\le s\le T/M,\qquad
 F=A_s,\quad P_s=\lceil F_0 A/F\rceil,\qquad \tau=P_s s.
 \tag{P4}
$$
Thus $\tau/T$ can be made arbitrarily small. On a pulse of length $\tau$ one can impose all the following with probability bounded below by a positive constant, uniform in $T$ and the allowed centers after fixing the parameters including $M$.

1. Each free maximum satisfies
$$
 F_0\le f_z\le C(2+\log M)^P ,
 \tag{P5}
$$
and in the two-center case their difference in absolute value is at most $\kappa$. Constants in the upper bound may use the fixed parameters apart from $M,T$.
2. For a deterministic smaller concentric tube at each center of radius at most $\alpha/4$, called its core, every subpath avoiding the cores has
$$
 e(\pi)\le \gamma(1+|x_0(\pi)|)-R d(\pi) .
 \tag{P6}
$$
Every subpath visiting a core and going outside the corresponding tube of radius $\alpha$ has
$$
 e(\pi)\le -R(1+d(\pi)).
 \tag{P7}
$$
These conclusions hold under fresh sampling in a deterministic region containing the tubes, outside an exterior failure event of arbitrarily small product probability on taking $M$ sufficiently large. For any two passing exteriors on the same region one can impose all the conclusions simultaneously with one shared draw and a uniform positive lower probability. The maxima and all paths inside those tubes are then common.

### Proof

By (P2) $P_s\le C_{F_0}(T/s)^{1-\eta}$, so $\tau/T\le C_{F_0} M^{-\eta}$. Divide into $P_s$ slices of length $s$. At each center and on each slice require a path within the core from the site nearest the line at the initial cut to the nearest one at the final cut, scoring at least $F$. Use core radius $D_0 w_s/W$ for a fixed $D_0$. By (K10) of [67](../67-kernels/density.md) at $s$ the unrestricted probability is bounded below uniformly, since the displacement error is at most one station. By (K1) the probability of any such scoring path leaving this core can be made less than half this lower bound for sufficiently large $D_0$. Fix it, then take $M$ large so that the core condition on the radius holds. Each requirement has probability at least $c_0>0$. They depend on disjoint sets of weights by the endpoint convention and spatial separation. Their joint probability is at least $c_0^{2P_s}$, uniformly positive at fixed $M$. They give $f_z\ge P_s F/A\ge F_0$.

Impose (P3) on each slice using $\gamma_s=M^{-K}$, where $K>4+2P_0$. Also require, with all core weights replaced by independent copies, (K1) on the whole pulse for all its pieces, using the original $T$ as scale. This last condition means just the indicated inequalities for pieces of that interval. Its probability is estimated by extending to a length $T$ interval. On all tests bound the prefactors by $(2+\log M)^{K'}$, $K'$ sufficiently large that each product failure is at most $C M^{-6K}$. For each exterior require that its conditional failure probability on the fresh and auxiliary draws for each test be at most $M^{-2K}$. The excluded product probability is at most $C(P_s+1)M^{-4K}$ by averaging and Markov's inequality. Condition now on the core events. A single slice failure increases by a factor at most $c_0^{-2}$ by independence of the other slices. The replacement test is independent of all core requirements. Thus even for two exteriors sharing the fresh region the joint conditional failure is at most $C(P_s+1)M^{-2K}$.

A path avoiding the cores remains available under replacement. In (K1) its duration is at most $C_{F_0} M^{-\eta} T$. The diameter coefficient eventually exceeds $R$ and the remaining prefactor times the logarithm is bounded by $\gamma(1+|x_0|)$. This proves (P6). On any subpath visiting a core, sum (P3) using (P1) at the visit. Since $P_s F/A\le C(F_0+1)$, $\log(T/s)\le C(1+\log M)$, and (P2) gives the diameter gain, we obtain
$$
 e(\pi)\le C(2+\log M)^P-c M^\eta d(\pi).
$$
Leaving the tube costs diameter at least $\alpha/2$, proving (P7) for sufficiently large $M$. These bounds also give the upper bound in (P5) for every path traversing a tube.

Conditional on the core events alone, the two free maxima in the two-center case have the same law and are independent. Both claims follow from the integer translation between the tubes and independence on disjoint sets. By the preceding estimates their common law gives the interval in (P5) mass at least $1-C(P_s+1)M^{-2K}$. Partition this interval into at most $C_\kappa(2+\log M)^P$ bins of length at most $\kappa$. The sum of the squares of the bin probabilities is bounded below by the square of the total probability divided by the number of bins. This lower bound exceeds twice the conditional failure bound for the other tests when $M$ is sufficiently large. Thus a positive mass remains. Forget the replacement variables and multiply by the core probability lower bound, proving the lemma.


## 2. A connection with a specified score

Call the following time interval a link. Take a record $s$ with fixed parameters, $c_1 T/N\le s\le c_2 T/N$, where $N$ is large. Put $u=w_s,F=A_s$. Use one or two connections, each with input and output windows in $|x|\le L_0$, with centers $z,z'$ satisfying $|z-z'|\le B u/W$ and with radii at most $\nu u/W$. Here $L_0,B$ are fixed. Each tube is $|x-z|\le g$ for its own initial center with $g>0$ fixed. In the two-connection case assume initial center distance at least $4g$. Take $N$ large enough that the windows lie strictly inside their respective tubes for $\nu\le1$. All geometry is deterministic.

**Lemma 2.** Fix $D_0\ge2$. For all sufficiently large $N$, then $0<\xi\le1$, sufficiently small $\nu>0$ and large $s$, the following holds when drawing fresh weights on a deterministic region containing the tubes. Outside an exterior failure set of product probability at most $C N^{-10}$, independently of $\xi$ and the data below, we can impose the following with probability bounded below as specified.

* Every subpath of the link satisfies
$$
 e(\pi)\le C(F/A)(2+\log N)^P
     -c(F/A)(W/u)\,d(\pi)+N^{-3}|x_0(\pi)|.
 \tag{P8}
$$
Every kernel value across the link for a pair in the two windows of one connection agrees with its restriction to that tube.
* On each connection we can prescribe $y$ with $|y|\le D_0 F$ and require
$$
 |K(i,j)-y|\le \xi F
 \tag{P9}
$$
throughout the two windows, where $K$ denotes the unscaled centered kernel on the link. We call this an ordinary prescription. The lower probability bound for all the tests is $c_\xi>0$.
* Alternatively, on the last connection use nonempty lists within its windows and arbitrary real offsets, defining $m_*$ as in 67 and $V^{\rm loc}$ as the maximum with those offsets and restricted paths in its tube. Prescribe a Borel set $E\subset[-D_0 F,D_0 F]$ and require
$$
 V^{\rm loc}-m_*\in E,\qquad
 |K(i,j)-(V^{\rm loc}-m_*)|\le \xi F
 \tag{P10}
$$
on all pairs in those windows, including the omitted sites. Then the lower bound for all the tests is $c_\xi |E|/F$. In this case the data in (P10) can use the actual weights of the first tube if present. The hypotheses on the data need only hold on success of (P9) for the first **restricted** kernel, with $|E|$ before division by $F$ replaced in the lower probability by any deterministic common lower bound on its length. All adaptive choices are understood to be measurable.

The constants can depend on the geometric bounds and on the uniform record parameters. The choice of sufficiently large $N$ is independent of $\xi$.

### Proof

Use independent full reference arrays for the connections, putting each inside its own actual tube. Fill the remaining fresh weights independently. Before imposing any requirements this gives the product law on the fresh set.

On each half of the actual link impose (P3) at its duration, with the original units $T,W,A$ and coefficient $N^{-4}$. Use prefactor $(2+\log N)^{P'}$ with fixed $P'$ large enough for each product failure to be at most $C N^{-32}$. Require for the actual exterior that each failure probability given it be at most $N^{-12}$, with product exclusion at most $C N^{-20}$. Require the same half tests in each reference array. For any array passing the two tests, use (P1), comparability of the half scales and (P2) to obtain (P8). In particular a crossing from one input window to the other output window, or from the input to its own output but leaving its tube, has $e$ bounded above by a quantity tending uniformly to $-\infty$ as $N$ grows. Indeed such a path has diameter at least $g/2$ and bounded starting position.

In a reference array with an ordinary prescription, fix one pair of sites in the windows and condition on its full score in $[y-\xi F/3,y+\xi F/3]$. This has probability at least $c\xi$ by (K10) in 67, centering the smaller-scale coordinate at the initial window. For (P10), use the full value with the offsets, conditioning on $V-m_*\in E$. The probability is at least $c|E|/F$ by the same result. We can assume the required lower length is positive. Use the last conditioning after the other, with a default central prescription of the required length if the first restricted test on which the data depend fails. More explicitly take default singleton lists and an interval of that length inside the permitted range. In both cases (K11) and (K10) give the bound
$$
 \mathbb P(G\mid\text{prescription event})\le C\,\mathbb P(G)^{1/2}
 \tag{P11}
$$
for a test on either half of the reference array. This is uniform in the lists, the target and $\xi$. By (K12) with tolerance $\xi/3$, each full reference prescription, meaning (P9) or (P10) with full kernel and full maximum, then holds with probability at least $19/20$ after conditioning, for sufficiently small $\nu$ and large $s$. All estimates for the last reference array apply conditionally on the earlier array.

The failure of any reference half test under these draws has probability at most $C N^{-16}$. For an actual half test of ordinary conditional failure probability $p_0\le N^{-12}$ at this exterior, its failure after the normalized draws has probability at most $C p_0^{1/4}$. Indeed with the remaining weights and the first reference array fixed, it is a half test on the second array. Apply (P11) to remove that conditioning and Jensen's inequality to take the square root outside the remaining average. With the second array now ordinary, the test uses only a half of the first array, so (P11) and Jensen again give the claim. For one tube just one square root suffices. This argument uses the fact that the actual half tests themselves do not depend on the prescriptions.

For $N$ sufficiently large, all these requirements hold with conditional probability at least $1/2$ in the sequential experiment. In each reference array the tested full values are within $(D_0+1)F$ of zero. The preceding excursion estimate therefore forces maximizing paths for the windows into their tube. The actual tube has the same weights, and the actual excursion estimate excludes improvements from outside. Thus the full and restricted values agree and the default, if provided, is unnecessary on success. The density of the sequential experiment with respect to the original independent draws is at most the product of reciprocals of the lower bounds on the conditioning probabilities. Returning to the original law and projecting away the unused reference weights gives the claimed lower probabilities. The estimates on exterior failure are independent of all prescription data.

