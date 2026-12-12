# Strict records of a product profile

Let the vertex weight be zero with probability $p\in[1/2,1)$ and one with probability $m=1-p$. Put $r=m/p$, and let $0<\lambda<1$. Set
$$
 a=(1-r)\lambda,\quad C=\frac{1-\lambda}{1-a},\quad
 s=\frac{r\lambda}{1-a},\quad b=\frac{s}{1-\lambda}.
$$
Use an independent sequence $x=(x_i)_{i\in\mathbb Z}$ with
$$
 P(x_i=0)=C,\qquad P(x_i=l)=C r\lambda^l\quad(l\ge1).
 \tag{SR1}
$$
Write $\zeta$ for its law, $z_i=\mathbf1_{\{x_i>0\}}$, $H_0=0$ and $H_{i-1}-H_i=x_i$. Then $E z_i=s$ and $E x_i=b$. Let
$$
 H_i^+=H_i+z_i,\qquad H_i^-=H_i-z_{i+1}.
$$
The gradients correspond respectively to sending one unit from each occupied site to the right and to the left. At $p=3/4$ these are the two orientations of [CU](cubic.md).

Fix a finite nonempty $I\subset\mathbb Z$ and integer offsets $(c_i)_{i\in I}$. Define $\Psi_c(H)=\min_{i\in I}(H_i+c_i)$. For $Q_i=H_i+c_i$, call $j\in I$ a strict record if $Q_j<Q_i$ for every $i\in I$ with $i>j$. List the record values in increasing order of site,
$$
 u_0<u_1<\dots<u_L .
$$
The first such site is the rightmost global minimizer. Define
$$
 \mathcal R(c)=s E\sum_{d=2}^L \big(1+(-1)^d r^{d-1}\big)
      \lambda^d a^{u_d-u_0-d},
 \qquad 0^0=1.
 \tag{SR2}
$$
The expectation here is over (SR1). Each exponent on $a$ is a nonnegative integer.

**Theorem SR, proved.** For every $I,c$ as above,
$$
 E[\Psi_c(H^+)-\Psi_c(H^-)]=2s+\mathcal R(c),\qquad
 0\le\mathcal R(c)\le 2(1-s).
 \tag{SR3}
$$
The formula also holds on $I=\{i:i\le n\}$ if $c_i$ are nonnegative integers. In this case let $d_i$ be any deterministic nonnegative, nondecreasing integer sequence on $I$, and $G_i$ independent with $P(G_i=l)=mp^l$, $l\ge0$, independent of $x$. Then
$$
 E_G\mathcal R(d+G)\ge\epsilon(p,\lambda)>0 .
 \tag{SR4}
$$
The positive lower bound can be chosen uniformly for $\lambda$ in any compact subinterval of $(0,1)$ at fixed $p$.

The reversed product identity in [CU, Step 1](cubic.md) extends to (SR1). As in [SX](extreme.md) one can then count ties at a minimum. Here the input is a product law, so conditioning a chosen site to be occupied just adds an independent positive geometric number of units. This identifies the entire contribution of any set of tied occupied minimizers with a term indexed by strict records. For the uniform strict bound we arrange three records at consecutive levels with positive probability. This uses two bounds on an independent profile at a selected index, each uniform in the offsets.

![A set of marked records turned into ties](records.svg)

The marked points are strict records on the left. The right profile subtracts one, then two more, at and after the respective marks. The marked heights become the only global minima.

## Step 1, proved. A signed test at a minimum

For $t\in\mathbb R$ let $T_t$ be the simultaneous move of [SI, (SI1)](signed.md), continued polynomially on finite observations. Set $q=1/r$. Under (SR1) the generating factor at $i$ is
$$
 C\frac{1-az_i'+t r\lambda(z_{i+1}'-z_i')}{1-\lambda z_i'}
$$
for test variables $z_i'\in(0,1]$ equal to one off a finite set. At $t=-q$ the numerator without $C$ is $1-\lambda z_{i+1}'+r\lambda z_i'$, the numerator for a leftward simultaneous move at $i+1$. Their products agree. As in CU, coefficient comparison gives $\zeta T_{-q}=\zeta T^\ell$ on cylinders, with $T^\ell$ the leftward move. On rings the same proof and (SI2) show $\zeta T^\ell P=\zeta$ with $P$ the rightward geometric pass of parameter $p$. This latter identity holds on the line by the reset argument in CU.

Let $M\subset I$ be the set of minimizing sites for $Q$, $D=|M|$, and $E_*$ the event $z_i=1$ for every $i\in M$. Adding one to each selected height as in $T_t$ raises the minimum by one exactly when every minimizer is selected. Thus, as in [SX, proof](extreme.md), the signed mean change in $\Psi_c(H)-H_0$ given $x$ is
$$
 t^D\mathbf1_{E_*}-t z_0 .
$$
This test of the counts is an integrable cylinder, with the signed finite update justified by the finite first moments. The mean height changes at the anchor in the two actual orientations are $s$ and $-s$. Consequently
$$
 E[\Psi_c(H^+)-\Psi_c(H^-)]-2s
 = E[(1-(-q)^D)\mathbf1_{E_*}]-(1+q)s .
 \tag{SR5}
$$

## Step 2, proved. From ties to records

Under (SR1),
$$
 \mathcal L(x_i\mid z_i=1)=\mathcal L(x_i+Y),
 \qquad P(Y=l)=(1-a)a^{l-1},\quad l\ge1,
 \tag{SR6}
$$
where $Y$ is independent of $x_i$. Indeed the generating function of the sum is $C(1-az)(1-a)z/((1-\lambda z)(1-az))=(1-\lambda)z/(1-\lambda z)$.

Fix a nonempty set $A=\{i_1<\cdots<i_k\}\subset I$. Its contribution to $E[t^D\mathbf1_{E_*}]$ from $M=A$ is $(st)^k$ times the probability that $A$ is exactly the minimizing set after adding independent copies $Y_1,\ldots,Y_k$ of $Y$ to the respective counts. Up to a common shift this subtracts $Y_l$ at and after $i_l$ from the old heights. For the marked set to be precisely the new minimum, every marked site must be a strict record of the old heights $Q$. For $l\ge2$ one must have $Y_l=Q_{i_l}-Q_{i_{l-1}}$. These conditions suffice for all sites at or after $i_1$. They ensure equality at the marked sites and strict inequality at every intervening unmarked site by the strict record property. For earlier sites the condition is $Y_1>Q_{i_1}-u_0$. This holds automatically if $i_1$ is the first record, including when an earlier site ties its value.

First take $0<r<1$. If the last selected record has value $u_d$, then given $Q$, the probability of these requirements on the $Y_l$ is
$$
 a^{u_d-u_0}\big((1-a)/a\big)^{k-1}.
$$
There are $\binom{d}{k-1}$ possible earlier marks. Summing over $A$ therefore gives
$$
 E[t^D\mathbf1_{E_*}]=st\, E\sum_{d=0}^{L}
    \big(1+t r/(1-r)\big)^d a^{u_d-u_0}.
$$
In (SR5) the term $d=0$ cancels the subtracted constant and the term $d=1$ vanishes. The remaining terms are (SR2). The formula extends to $r=1$ by continuity, since on the finite set of relevant indices the input laws converge in total variation and the summands in (SR2) are uniformly bounded with the stated convention. Equivalently, at this endpoint all the $Y_l$ in (SR6) equal one. The terms in (SR2) are nonnegative. The two orientations change a minimum by at most one each, proving the upper bound.

For the infinite prefix, $H_i\to+\infty$ as $i\to-\infty$ by the strong law, and $c_i\ge0$. There are almost surely finitely many strict records, all lying between the rightmost minimum and $n$. Along increasing finite prefixes with right endpoint $n$ the list stabilizes. The sum in (SR2) before multiplication by $s$ is bounded by $2\sum_{d\ge2}\lambda^d$. The two minima change by at most one as before, so dominated convergence proves (SR3).

## Step 3, proved. The selected index and the near minima

Now use $Q_i=H_i+d_i$ on the infinite prefix, $U=\min Q$ and $J$ the rightmost minimizer. Two elementary estimates hold for integers $l\ge0$, $k\ge1$ and $h\ge0$:
$$
 P(x_{J-l}\ge k)\le(k+1)\lambda^k,\qquad
 E\#\{i:Q_i\le U+h\}\le(h+1)/(r\lambda^{h+1}).
 \tag{SR7}
$$
For the first estimate, on $J=j$ and $x_{j-l}\ge k$ remove $k$ units from $x_{j-l}$. This adds $k$ to the heights at and after $j-l$, up to a common shift. Site $j$ is still a strict record and within $k$ of the new minimum. At each given $j$ the original probability is bounded by $\lambda^k$ times the probability of this last event in the unmodified law, since $P(x_i=v+k)\le\lambda^k P(x_i=v)$ for all $v\ge0$. There are at most $k+1$ strict records in this range of heights. Summing over $j$ proves the first bound.

For the second estimate fix $i$ with $Q_i\le U+h$ and add $h+1$ units to $x_i$. This lowers the suffix from $i$ by $h+1$. Write $v=\min_{t\ge i} Q_t-U\in\{0,\ldots,h\}$. In the image, $i$ is the leftmost site within $h-v$ of the new minimum. Indeed its excess is at most $h-v$, whereas the excess of any earlier site is at least $h+1-v$. Thus for each fixed $v$ the images for different $i$ are disjoint. Since $P(x_i=w+h+1)\ge r\lambda^{h+1}P(x_i=w)$, summing the bounds for the $h+1$ classes gives the second estimate.

## Step 4, proved. Forcing the first three records

Choose $k$ so large that $2(k+1)\lambda^k\le1/4$, and $B$ an integer so large that $3/(r\lambda^3 B)\le1/4$. With probability at least $1/2$ the two variables $x_J,x_{J-1}$ are both below $k$ and there are at most $B$ sites within two of $U$, by Step 3. On this event, with $j=J$, replace
$$
 x_j\mapsto d_j-d_{j-1},\qquad
 x_{j-1}\mapsto d_{j-1}-d_{j-2},\qquad
 x_{j-2}\mapsto x_{j-2}+x_j+x_{j-1}-(d_j-d_{j-2}).
 \tag{SR8}
$$
All resulting counts are nonnegative, by monotonicity of $d$ and $Q_{j-2}\ge Q_j$. This preserves the sum of the three counts and makes $Q_{j-2}=Q_{j-1}=Q_j$ without changing other values, up to a common additive constant. In particular $j$ remains the rightmost minimum, and at most $B$ sites strictly to its right are within two of the minimum. The image has probability at least $r^3/(2k^2)$. Indeed for fixed $j$ the probability of any output triple is at least $r^3$ times that of any preimage triple, by the preserved total in (SR1). There are at most $k^2$ preimage triples given the other coordinates. Images of different $j$ are disjoint by the retained rightmost minimum. This comparison uses only countably many choices of $j$ and integrates over all other counts for each fixed $j$.

In this image set prescribe $G_{j-2}=0$, $G_{j-1}=1$, $G_j=2$ and $G_i\ge3$ for all sites to the right within two of the minimum. The conditional probability of these restrictions is at least $m^3 p^{3+3B}$. All other sites strictly to the right of $j$ already have height at least three above the minimum. No earlier site can go below the minimum. Thus the first three strict records after adding the capacities have values $u_0,u_0+1,u_0+2$. Keeping just $d=2$ in (SR2) gives (SR4) with
$$
 \epsilon(p,\lambda)=s(1+r)\lambda^2\frac{r^3}{2k^2}m^3p^{3+3B}.
 \tag{SR9}
$$
The choices and the positive lower bound can be made uniform on the compact intervals indicated.

## Scope

The current consequence is in [SRJ](record-current.md). Formula (SR3) concerns a change of absolute height. Subtracting a second height introduces another nonnegative record term with the opposite sign.
