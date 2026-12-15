# Attempts and their scope

This record distinguishes an invalid inference from an open estimate. The current target is in [checkpoint.md](checkpoint.md).

## Maximum speed does not determine the score

**Proved obstruction.** For ordinary deposition, the fastest trip through $n$ new columns reaches the $n$th at time $S_n$ equal to a sum of $n$ independent mean-one exponentials. The score need not be zero. Go right at the first possible times and take every vertical mark in the current column until moving. On each leg the joint law of the duration and the number of vertical marks is that of $E$ and a Poisson count of parameter $E$, for $E$ exponential with mean one. These pairs are independent by restarting the clocks. The score divided by $n$ tends to one almost surely. It can be improved even without delaying the front. On a pair of successive legs, suppose that after entering the second column there is one more arrival there and there are three arrivals at the previous column before this extra arrival, all before the next move. This has a fixed positive probability. Delaying the first lateral move to that extra arrival earns at least two extra vertical marks with the same final arrival. Use disjoint pairs. Thus counting lateral moves alone, and even counting stays on the earliest path, misses the optimum by linear order. This does not determine the limiting boundary value.

**Numerical.** [The ring calculation](notes/tilts.c) compares affine tilts. The outputs [for the standard reward](notes/tilts.txt) and [for unit lateral reward](notes/tilts1.txt) use $65536$ columns. The last row per time starts at a tilt of $10^9$ and reports the constant part after subtracting the nearest multiple of that tilt. The evidence is compatible with a smaller growth rate near the edge than at zero velocity. It is not a bound on the shape.


## A local sign in the spatial comparison

**Proved obstruction.** The individual expression (5) in [the sweep argument](notes/sweep.md) can be negative for *every* $0<\lambda<1/16$ in the two limiting rules. This holds with genuine suffixes, including suffixes of positive probability in a Poisson slab. Write $x=i-1$, $y=i+1$ and take $s,v$ as the two variables there. Start with integer heights.

* With zero lateral reward take $A=B=0$, $C=2$ and the other heights zero. Use the suffix word $i,i+1$. Thus $Q_x=s$, $Q_y=\max(3,v+1,s,0)$, because the first clock gives $\max(v+1,s,2)$ at $i$. The determinant vanishes for $v<2$ and is one for $2<v<s<2+\lambda$. Here $L=1$, $R=F=2$. The first two integrals and the part of the last with $s<2$ vanish. The expression is $-\lambda^2/2$.
* With unit lateral reward take all heights zero and the word $i+2,i+1$. Thus $Q_x=s$, $Q_y=\max(2,v+1)$, so the determinant is $\mathbf1_{\{v>1\}}$ almost everywhere. Here $L=R=F=1$. Only the first integral contributes and the value is $-\lambda^2/2$.

It suffices to require the displayed words in columns $i-2$ through $i+3$, with no further arrivals there. Updates beyond this range cannot influence the two outputs. This refutes the pointwise sign for one term at an arbitrary cut input. It leaves open a sign after summation and averaging, in particular for the law at time $t$ from a single seed. The logarithmic loss proved in (10) of the sweep note suffices for a preliminary estimate.

## Direction at an exceptional location

**Open step.** The [contact proof](notes/contacts.md) needs control of the change of the slope over many dyadic intervals. The unconditioned exponent $1/40$ there gives an error $(\log l)^{-1/2000}$ per dyadic step. The sum over $l=2^j$ from a fixed index to an arbitrary upper index diverges by comparison to $\int^J s^{-1/2000}\,ds$. One could try using a smaller error only when a path has an appreciable nonzero local slope, exploiting the better probability of a fast crossing already proved at those slopes. In (4) this needs a stronger contact count involving the slope of the path at the larger scale. The original marking argument uses a chord much farther along the path. Being at a nonzero slope at the first scale alone does not give the needed estimate on that chord by the displayed summation. This is a limitation of this bound. A more precise use of direction, or another proof of the central estimate, remains open.


**Update.** The [rate argument](notes/rate.md) bypasses the problem with the sum at small radii. It uses only the comparison at the larger cutoff to obtain the stronger rate estimate at all slopes.

## Extension of the beta and gamma laws to every interior velocity

**Proved obstruction.** [Proposition 6.3](notes/applications/06gamma.inc) rules out the field conclusion with affine centering in the gaps between curved velocity intervals, including their endpoints. For beta with gamma base the score is the logarithm of the probability of the target. For zero temperature beta and geometric strict-weak growth all rewards are nonpositive and there is always a zero-reward choice. The corresponding random path is an ordinary Bernoulli walk after averaging the environment, with mean velocity in the gap. At a fraction $1-\delta$ of the total time, with probability tending to one, some reachable station within $o(n)$ of the mean has conditional path probability at least $1/(2n+2)$. Continue from this station for $\delta n+O(1)$ steps on prescribed edges. Only $O(\delta n+1)$ is lost in expectation on this event, in addition to a logarithm. Hence the linear growth is zero in probability, yet no score is positive. This is incompatible with the unbounded right support of the landscape at the origin with unit duration. The nearby problem is to describe the fluctuations exactly at transition velocities.
