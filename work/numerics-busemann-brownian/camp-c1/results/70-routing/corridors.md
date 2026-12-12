# Two prescribed routes through an interval

Use the notation and [Lemmas 1–2](pulses.md). Fix numbers $0<z_1\le z_2\le L$, a fixed $g<\min(z_1/8,1/32)$ and an interval of integer length $b_1 T\le l\le b_2 T$ for fixed $0<b_1<b_2$. Use two rows of centers, one on each side of zero, with positions
$$
 \pm z^{(j)},\qquad z^{(j)}=(1-j/N)z_1+(j/N)z_2,\quad 0\le j\le N .
$$
Here $N$ is large. At these pairs of centers put $N+1$ successive double pulses with the same duration $\tau$ and radius $\alpha$, separated by $N$ links of almost equal lengths (differing by at most one). The first pulse starts at the initial cut, the last ends at the final cut. For each side of each link take as windows those of radius $2\alpha$ about the unrounded centers at the preceding and following pulses. Each link tube has radius $g$ from the unrounded input center. Use $L$ for a bound on positions of centers and use the letters $\mathrm L,\mathrm R$ for the two sides.

On each side consider paths confined to its pulse and link tubes throughout in their order, using at each pulse endpoint any station in that pulse tube. These sites are in their respective windows at the link cuts for large $T$. The maximum of $e$ for these paths with input and output rewards $p_\iota(i),q_\iota(j)$, in **units of $A$**, is denoted by $V_\iota$, $\iota\in\{\mathrm L,\mathrm R\}$. The rewards are arbitrary fixed lists on the full two end tubes of each side, with absolute values at most $B\ge 2$. Here $V_\iota$ includes the rewards. For a Borel set $U$ let $|U|$ denote Lebesgue measure.

**Proposition 3.** Fix $B\ge2$, $D_{\rm box}\ge L+2$, and any desired fixed small exterior error. There are choices in the following order with the indicated properties.

* Take a sufficiently large $L_1$ and choose $H$ by (E13) of [65](../65-records/scales.md) at $T$ with $L_1$ in place of $L$ there. Use $N=\lfloor T/H\rfloor$. In particular $N$ is between two sufficiently large finite constants, uniformly for large $T$.
* Take a sufficiently small $\alpha>0$. Use any fixed sufficiently large $F_0$, and use sufficiently large $M$ for (P4). We may require $\tau/T$ smaller than any further prescribed positive constant. All statements are for sufficiently large $T$. Bounds are uniform for $z_1\ge z_{\min}>0$ with $g<z_{\min}/8$ and $z_2\le L$.

Use fresh samples on any fixed region containing all the tubes. Except on an exterior set of at most the prescribed product probability, the following simultaneous requirements have probability at least $c>0$ under the fresh sampling, with a uniform lower bound after the choices.

1. Each pulse satisfies (P5)–(P7) with the given $F_0$, $R\ge2$ fixed, $\kappa=1/(N+1)$ and $\gamma=N^{-3}$. Write $f_{j,\iota}$ for its free maxima. Put $Q=\sum_{j=0}^N f_{j,\mathrm L}$. For *any* choices of one side at each pulse their sum is within one of $Q$.
2. Each link satisfies (P8) with diameter coefficient at least one and constant term at most a fixed $K_0$, independent of $F_0,M,\alpha,N$. For every tested pair on the same side, the full and restricted kernels agree and their scores in $A$ units have magnitude at most $20B/N$. Every path on the full link from a tested input to the opposite output window or to its own output window while leaving its own tube has $e<-200B$.
3. One can additionally impose $V_{\mathrm L}-V_{\mathrm R}\in U$ for any Borel $U\subset[-4B,4B]$. With this test the lower probability bound is $c |U|$. The exterior tests do not depend on the rewards or $U$.

We can insist on $\alpha\le 1/(N+1)$, and $(2N+1)N^{-3}$ smaller than any fixed positive constant, in particular $1/(D_{\rm box}+1)$. This proposition prescribes a density lower bound on the actual weighted difference while keeping the restrictions on all link values.

### Proof

Choose $M$ large enough after the earlier choices that $(N+1)\tau\le b_1T/4$. The link lengths $s_i$ are then between $c T/N$ and $C T/N$, hence within fixed factors of the earlier record $H$. In particular they have uniform record parameters independent of $N$. With $F_i=A_{s_i},u_i=w_{s_i}$ the bounds (P2) hold with $N$ up to fixed factors. The step displacement is at most $L/N\le u_i/W$ for large $N$. The tubes are separated as required for Lemma 2 and the endpoints covered for small enough $\alpha$. Use $D_0=2$ in that lemma. Choose $L_1$ sufficiently large that part 2 except for the window scores and agreement follows from (P8), using the diameter lower bound $g/2$ for the penalized paths. For the constant term use $F_i/A\le C N^{-\eta}$ and the logarithmic factor in (P8). All link exterior failures together cost at most $C N^{-9}$ in product probability. This can be made as small as needed. The pulse tests with their own exterior exceptions can then meet the remaining probability requirement by the choice of $M$. Pulse durations determine the exact links, but the bounds are uniform over this deterministic length range.

At passing exteriors draw the pulses first, imposing part 1 at a uniformly positive probability by Lemma 1 and independence on the disjoint time strips. For these realized pulses compute $V_\iota^0$ using the two respective constrained calculations with all link entries changed to zero in $A$ units. The pulses can now be optimized separately, with the indicated rewards at the ends. Hence
$$
 \big|V_\iota^0-\textstyle\sum_j f_{j,\iota}\big|\le2B .
 \tag{P12}
$$
To treat part 3, first take $U$ in a subinterval of length at most $N^{-3}$ in the designated range and choose a deterministic point $y_0$ of that subinterval. Let
$$
 b_* =y_0-(V_{\mathrm L}^0-V_{\mathrm R}^0),\qquad |b_*|\le 10 B.
$$
Use ordinary prescriptions on links $1,\ldots,N-1$ with unscaled targets $A b_*/N$ on the left and zero on the right. These are within $F_i$ for large $N$ because $N F_i/A\ge c N^\eta$. Use tolerance $\xi=N^{-3}$ in Lemma 2. For each such link, every score on the specified windows, in $A$ units, differs from the target in the same units by at most $C N^{-3}$, since $F_i/A\le C$. The window radii condition of that lemma follows by taking $\alpha$ sufficiently small after $L_1$, since $N$ has a finite upper bound and the allowed $\nu$ can be chosen for each of these finitely many $N$. All the tests on these links succeed with uniform positive probability, even though the prescriptions use the pulse data, by independence.

For the last link take the right tube first with ordinary prescription zero. Under its restricted success the right value $V_{\mathrm R}$ is known and finite. In the left calculation use unscaled offsets, maximizing over all preceding and following confined pieces for each site at the two cuts of this last link, with their given rewards included. Discard infeasible sites. The resulting lists are nonempty because the free pulse maxima are attained and the earlier links connect every pair of cut sites between pulses. Their centering $m_*$ divided by $A$ is the value with this last link left at zero. Since varying all entries of a link by at most $a'$ changes the maximum by at most $a'$,
$$
 \left|y+ V_{\mathrm R}-m_*/A-b_*/N\right|
     \le C N^{-2}\quad (y\in U).
$$
Here the total error includes the first $N-1$ links on both sides, the final right link and $|y-y_0|$. Thus the Borel set
$$
 E=\{ A(y+V_{\mathrm R})-m_*:y\in U\}
$$
has length $A |U|$ and is in $[-2F_N,2F_N]$ for large $N$. Use the adaptive case of (P10) in Lemma 2 on the left with this target set. It gives exactly $V_{\mathrm L}-V_{\mathrm R}\in U$ and ensures the final left window scores in $A$ units have magnitude at most $10B/N+C N^{-2}+C N^{-3}\le20B/N$. All other prescribed scores also obey this bound. The lower probability on this last link is at least $c_\xi A|U|/F_N\ge c'_\xi |U|$. These uses of $N$ sufficiently large were all independent of the final choice of radii and pulse parameters.

The actual test in part 3 has disjoint outcomes for disjoint target sets, and parts 1 and 2 themselves do not involve $y_0$. Partition a general $U$ by deterministic subintervals of length at most $N^{-3}$ and sum the lower bounds. This proves part 3 and also the first two parts without the extra test, by taking a fixed subinterval of positive length. All constants can use the finite range of $N$ once $L_1$ is fixed. The proof permits conditioning on independent data fixing the rewards, since the lower bound holds for every choice and the exterior test is fixed beforehand.

