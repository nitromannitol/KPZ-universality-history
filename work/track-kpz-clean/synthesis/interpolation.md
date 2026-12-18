# Comparing three heights by conditioning on two

One calculation gives the estimate for a maximum in [Section 12](../manuscript/unified/unified.pdf) for both particle systems. It also gives that estimate for simultaneous updates of real or integer heights. All proofs here are unrefereed.

## One update

**Hypotheses.** On the line consider finitely many updates, with fresh independent marks, given the schedule. A new height with parents $L,R$ is
$$
 h'=h_L+F(h_R-h_L).
 \tag{EI1}
$$
The function $F$ can depend on the location, time and mark. For $a<b$ in its domain suppose $0\le F(b)-F(a)\le b-a$. The schedule can have parallel layers of independent updates. Assume the evolution preserves the allowed interval of nearest neighbor increments and their coordinatewise order, using the same marks on all profiles. The parents are ordered in space. The initial values are independent of the marks given the schedule.

For one deterministic $\lambda>0$, test every triple $a<u<b$ of possible parent differences. Write
$$
 s=\frac{e^{\lambda u}-e^{\lambda a}}{e^{\lambda b}-e^{\lambda a}}.
$$
The test is
$$
 \mathbb E[e^{\lambda F(u)}\mid F(a),F(b)]
 \le (1-s)e^{\lambda F(a)}+s e^{\lambda F(b)} .
 \tag{EI2}
$$
It is equivalent to the same inequality after dividing inside and outside by $e^{\lambda F(a)}$. Thus no exponential moment of an additive height is needed. When $a=b=u$, use equality.

**Proved.** Let $A,B,U$ evolve from $f,g,f\vee g$ with $\nabla f\le\nabla g$. Given the histories of $A,B$ through an update, the probability at its output that $U-(A\vee B)>l$ is at most $2e^{-\lambda l}$, for every $l\ge0$.

Indeed, the increments of $U$ lie between those of $A,B$ initially and hence at every step. This also holds for the parent differences, denoted by $a,u,b$ in the order $A,U,B$. Write $\mathcal H$ for the observations of $A,B$ so far, including their initial values and the schedule. We claim
$$
 \mathbb E[e^{\lambda U}\mid\mathcal H]\le e^{\lambda A}+e^{\lambda B}
 \tag{EI3}
$$
at each current site. Initially this holds. At the next update expose just $F(a),F(b)$. Their joint law given the full past depends only on $\mathcal H$, so this exposure leaves (EI3) at both parents unchanged. The line $\alpha+\beta z$ through $(e^{\lambda q},e^{\lambda F(q)})$ for $q=a,b$ has nonnegative coefficients by the two bounds on $F(b)-F(a)$. Use a constant line at a tie. By (EI2), given the full past and the new exposure,
$$
 \mathbb E[e^{\lambda U'}\mid\text{past},F(a),F(b)]
 \le \alpha e^{\lambda U_L}+\beta e^{\lambda U_R}.
$$
For $A,B$ the same formula holds with equality. Average over unobserved variables and use (EI3) at the parents. This proves the induction and the probability bound by Markov's inequality. In fact, with $\Gamma=U-(A\vee B)$,
$$
 \mathbb E[e^{\lambda\Gamma}-1\mid\mathcal H]\le e^{-\lambda|A-B|}.
 \tag{EI8}
$$
At integer heights the probability of any error at a separation at least $w$ is therefore at most $e^{-\lambda w}/(e^\lambda-1)$. Taking $w=N^\chi$ for any $\chi>0$ gives the stronger estimate used for point sources in Section 17 when $1/\lambda$ grows at most as a power of $\log N$.

For parallel layers retain the old parents until the end of the layer. The same argument applies up to the first update whose outer parent differences leave the tested range. This stopping rule uses only the observations of $A,B$.

## Arbitrary profiles

**Proved.** On a finite initial interval of $m$ sites take any finite list of admissible profiles. Let $H$ be their maximum. Choose allowed lower and upper bounds $l_i,r_i$ for all their increments at $i$, for example their minimum and maximum. Represent $H$ as the maximum over sites $j$ of
$$
 H(j)-\sum_{i<k\le j}r_k+\sum_{j<k\le i}l_k
 \qquad\text{at site }i.
 \tag{EI4}
$$
Each function is dominated by a single input, one realizing $H(j)$. Merge consecutive groups in a balanced binary tree. The maximum of the left group has increments at most those of the right since the left maximum has increments $l_i$ after its last site and the right maximum has increments $r_i$ up to its first. Extend with common increments outside the interval when needed.

At each node compare the evolution of its initial maximum with the maximum of the two child evolutions. Apply (EI3) to each comparison separately. At any of $P$ observed outputs the errors add along just one branch. Thus the nonnegative error for the full list exceeds $l\lceil\log_2 m\rceil$ at some output with probability at most $2Pm e^{-\lambda l}$. For $m=1$ it is zero. Integrating this tail gives the bound
$$
 C_k\,\lambda^{-1}\log(2m)\log(2Pm)
 \tag{EI5}
$$
in every $L^k$, $1\le k<\infty$. When stopping is needed add the probability that any of the tests is left. This last event can be bounded using any common upper and lower evolutions of increments.

## The two particle systems

**Proved under the rate assumptions in Section 12.** For exclusion combine both attempts at one bond into a clock of rate $2a+b_*$. Use parents $i-1,i+1$. Then $F(0)=0$, $F(2)=1$, and $F(1)$ is a Bernoulli variable with mean $a/(2a+b_*)$. The only inequality is
$$
 \frac{a}{2a+b_*}\le\frac1{1+e^\lambda}.
$$
This allows a fixed positive $\lambda$, also for Section 13 by using the upper bound on $a$.

For zero range use parents $i-1,i$ and $F(j)=j-\mathbf1_{\{Z\le g(j)\}}$ with an independent uniform $Z$ on $[0,\sup g]$. For $a,a+u,a+n$ only the event $g(a)<Z\le g(a+n)$ needs checking. On an event of this form of positive probability, (EI2) is exactly
$$
 \frac{g(a+u)-g(a)}{g(a+n)-g(a)}
 \ge \frac{1-e^{-\lambda u}}{1-e^{-\lambda n}}.
 \tag{EI6}
$$
If $a+n\le M$, take $e^{-\lambda}=1-c M^{-m_0}$, where $m_0$ is the rate exponent in Section 12. Indeed the successive differences of $g$ divided by the corresponding geometric terms form a nonincreasing sequence. Comparing the first $u$ terms with the last $n-u$ gives (EI6).

The chronological chain and occupancy bounds of Section 12 let us use an enlarged interval of polynomial size and $M=C_k\log(N+2)$ up to time $N$, at a cost smaller than any prescribed inverse power by choosing the constants. For zero range use the refinement of (EI4) in (12.6) there. Use an independent stationary row of higher density for the upper increments and zero for the lower increments. Each leaf lies below a single input up to a logarithmic error with arbitrarily high polynomial probability, by the negative mean of the increment difference and its exponential moments. The maximum of the leaves dominates the input maximum. This gives (EI5) with the extra logarithmic error. In exclusion take increments one and zero. The total number of attempts in the enlarged box has a Poisson law of polynomial mean. Condition on their times and locations, leaving the marks unrevealed. Observe every changed site immediately after its update. Between attempts at that site nothing changes. The good range for the occupancies is used by stopping each comparison, without conditioning on future occupancies. On failure the error at a site is at most twice its number of attempts since time zero. Hölder's inequality and (EI5) therefore give $O_k(\log^{2+m_0}(N+2))$ in (1.6), using $m_0=0$ for exclusion. The other assumptions are checked as in Sections 12–13.

## A finite test

**Proved.** For integer heights with finitely many possible differences and finitely many marks, (EI2) for some $\lambda>0$ is equivalent to the following test whenever $0<F(b)-F(a)<b-a$ and $a<u<b$,
$$
 \mathbb E[F(u)-F(a)\mid F(a),F(b)]
 <\frac{u-a}{b-a}\big(F(b)-F(a)\big).
 \tag{EI7}
$$
Indeed, with $x=F(b)-F(a)$ the function $x\mapsto\lambda^{-1}\log(1-s+s e^{\lambda x})$ is strictly convex and takes values $0,u-a$ at $0,b-a$. Jensen's inequality proves necessity. Sufficiency follows by the first derivative at zero in (EI2) after division, since the list is finite. For $x=0,b-a$ the bounds on $F$ force equality in (EI2).

## Real slopes and curvature

**Proved.** For $F$ on an interval, convexity of $z\mapsto e^{\lambda F(\log(z)/\lambda)}$ for every mark implies (EI2). A markwise test is unnecessary. In either case the mean of $F$ is convex by the necessity argument of (EI7), with strict inequality on any triple whose endpoint change has positive probability of being strictly between zero and the length. Assume finite means.

Consider independent nonconstant $X,Y$ with exponential moments near zero and $V=X-Y$ independent of the update. Suppose $(F(V),F(V)-V)$ has law $(X,Y)$. Then the mean of $F$ cannot be affine on the support of $V$. Indeed that support has at least three points. Affineness forces $F$ to be constant or of slope one on its convex hull, by applying the preceding strictness to a countable sequence of intervals between support points containing an interior point and exhausting the hull. Use continuity at finite endpoints. The probability $p$ of slope one is $\operatorname{Var}X/\operatorname{Var}V$ by covariance with $V$. Hence
$$
 \mathbb E\operatorname{Var}(F(V)\mid F)=p\operatorname{Var}V=\operatorname{Var}X .
$$
The conditional mean is therefore constant. On the first event $F(V)=\mathbb EX$, and on the second $F(V)-V=\mathbb EY$. Independence and nonconstancy require positive probability that neither equality holds.

For simultaneous parents $i-1,i$ this pair identity yields independent stationary increments by regrouping the two outputs. Tilting by $\exp(tV)$ keeps both independence and the identity. At slope $d=\mathbb E V$ the speed is $b(d)=\mathbb E Y$. As in the integer calculation, the residual
$R(v)=\mathbb EF(v)-v-b(d)-b'(d)(v-d)$
is convex and nonzero in law. It has zero moments against $1,V$ by differentiation in $t$. Thus it changes sign twice, with its negative values between the two changes. Multiplying by a monic quadratic vanishing at those changes gives
$(\operatorname{Var}V)^2 b''(d)=\mathbb E[V^2 R(V)]>0$.
If the product vanished almost surely, the two zero moments would force $R$ to vanish at the two possible remaining points as well. The same argument applies at every interior tilt. This part proves the sign and gives the stationary family. To apply (EI5) one still needs gap order, an invariant interval and a value of $\lambda$ valid on the tested range.
