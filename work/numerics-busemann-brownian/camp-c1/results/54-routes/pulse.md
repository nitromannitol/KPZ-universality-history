# A short interval giving a localized cost decrease

Use the units of [Lemma 1](lower.md). A tube of radius $a$ about $z$ consists of $|x-z|\le a$, with both phases, allowing limiting sites at changes of the tube as in [43](../43-kernel/extended.md). A subpath visits the tube if any of its positions is in it.

**Lemma 2.** Fix positive constants $F,R,\gamma,\kappa,a$ with $\gamma\le1$, and one or two bounded centers $z$ at mutual distance greater than $4a$ in the two-center case. Round their lines at the start of the interval to integer stations, parallel to speed $v$. Use these exact translated centers in defining their tubes. With $M$ sufficiently large and fixed, set
$$
 s=T/M,\quad D_s=w/W(s),\quad P=\lceil F\sqrt{D_s}\rceil,\quad \tau=P s.
$$
Then $\tau/T$ can be made arbitrarily small. Consider an interval of length $\tau$. On an event of probability bounded below by a positive constant the following properties hold.

1. Each center has a **free price** $p_z$, the minimum of $e$ over full-interval paths in its radius-$a$ tube with arbitrary endpoints therein, satisfying
$$
 -C_F(1+\log M)^H\le p_z\le -F .
 \tag{RT4}
$$
For two centers, $|p_z-p_{z'}|\le\kappa$. These prices use just the radius-$a$ tubes.
2. Around each center there is a deterministic core of radius at most $a/4$. For **any** subpath avoiding all the cores,
$$
 e(\pi)\ge R\,d(\pi)-\gamma(1+|x_0(\pi)|).
 \tag{RT5}
$$
For any subpath visiting a core and going outside that center's radius-$a$ tube,
$$
 e(\pi)\ge R(1+d(\pi)).
 \tag{RT6}
$$
Thus a full path visiting a core and staying in the corresponding tube pays at least its free price. No such last conclusion for a partial time interval is needed.

Here and below the positive probability can depend on all fixed parameters and the choice of $M$, but is uniform as $T\to\infty$. One may also specify a deterministic region of fresh clocks containing the tubes, and keep fixed the exterior clocks of the interval. Except for an event of arbitrarily small probability in the exterior alone (with its original product law), the same positive lower bound, with changed constants, holds conditionally in this experiment. A simultaneous version holds for two such exteriors with the same fresh region and **common** fresh clocks. The two individual exterior tests can be chosen so any two passing exteriors work. The lower bounds then apply in both completions, with the same prices.

**Proof.** As $M$ is increased and then $T$ taken sufficiently large, (SG1) and [SG7](../33-growth/shape.md) give
$$
 c M^\eta\le D_s\le C M^{1-\zeta},\qquad
 \tau/T\le C_F M^{-(1+\zeta)/2}.
$$
In particular $D_\tau=w/W(\tau)$ grows at least as a positive power of $M$, and is at most a fixed polynomial in $M$. All durations used below tend to infinity for each fixed $M$.

Divide the interval into $P$ consecutive slices of length $s$. Take as the core at a center the tube of radius $D_0/D_s$, where $D_0$ is a fixed large constant independent of $M$. At each slice boundary select the departure nearest to the center, using translation-consistent rounding. On every slice at each center require a path between these selected sites in the core, of charged cost at most $-\sqrt{W(s)}$ before division by $\sqrt w$. Each requirement has probability at least $c_0>0$, by [NG1](../46-negative/negative.md) and [43, Lemma 3](../43-kernel/extended.md) on choosing $D_0$ large. The displacement errors are at most one station. The events use disjoint core clocks across centers and slices, so their joint probability is at least $c_0^{2P}$ (decreasing $c_0$ below one). They are independent of any fixed exterior in the assertion. Concatenation gives $p_z\le-P/\sqrt{D_s}\le-F$.

Use (RT2) on each slice and also on the whole interval with the core clocks replaced by independent copies. Set $A=(2+\log M)^{L}$ and $\omega=M^{-3}$, with $L$ large enough that the failure in each test is $O(M^{-30})$. On averaging over just the exterior, the unconditional failure probability is this small for each test. Thus we may require that for the given exterior all the separate failure probabilities under fresh clocks and auxiliary core replacements are at most $M^{-10}$. The excluded set of exteriors costs at most $C(P+1)M^{-20}$ by Markov. With no fixed exterior the same bounds hold directly. Conditional on all core requirements, a slice failure probability increases at most by $c_0^{-2}$ since other slices are independent. The test with replacement cores is independent of the requirements. Consequently for either one or two passing exteriors all the lower bounds hold together except with conditional probability $O((P+1)M^{-10})$. We have used the unconditional product law for the *individual* exterior tests. The good-exterior assertion itself is a pointwise implication.

On these tests (RT5) follows from the whole interval bound. Indeed avoiding paths still work with replacement cores, $c\sqrt{D_\tau}\ge R$, and $C D_\tau^{-1/2}(2+\log M)^{H'}\le\gamma$ for large $M$. For a path visiting a core, divide at the slice boundaries and apply (RT3) about that visit. The sum of all losses independent of positions is at most $C_F(2+\log M)^{H'}$ since $P/\sqrt{D_s}\le F+1$ for large $M$. The position terms use $P M^{-3}=o_M(1)$. In particular
$$
 e(\pi)\ge (c/2)\sqrt{D_s}\,d(\pi)-C_F(2+\log M)^{H'} .
$$
Enlarging a constant accommodates the fixed compact set of centers. A path going outside the radius-$a$ tube has diameter at least $a/2$. This proves (RT6). For paths not visiting a core use (RT5) inside the prescribed tube to get the same needed price lower bound. Increase the exponent in (RT4) as necessary.

It remains to impose the price comparison. Given all core requirements, before restricting the tests of the preceding paragraphs, the two free prices are independent and identically distributed. Indeed the corresponding larger tubes are disjoint and exactly translated, including their core conditions. This is why the centers were rounded first. The lower and upper bounds in (RT4) have conditional probability at least $1-O((P+1)M^{-10})$. Partition this range into at most $C_{F,\kappa}(2+\log M)^H$ intervals of length at most $\kappa$. The sum of the squares of the probabilities of the bins is at least the square of the total probability divided by the number of bins. Hence the chance of the same bin dominates the failure estimate for all the lower bound tests, once $M$ is large. Intersect and multiply by the probability of the core requirements. This gives a uniform positive constant. Any use of auxiliary clocks can be removed by keeping the asserted properties, which are measurable in the actual words. This proves the lemma. $\square$

The exceptional exterior tests concern only the same time interval as the pulse. Given any fixed desired small exceptional probability, and any fixed finite number of pulses with the indicated parameters, $M$ may be increased to meet that tolerance in all tests.

