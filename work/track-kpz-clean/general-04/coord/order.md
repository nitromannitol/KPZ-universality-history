# A growth rule that tests the need for order

Let $\eta_i=H_i-H_{i-1}$ be zero or one. Across a bond $i,i+1$, with outer occupations $a=\eta_{i-1}$ and $b=\eta_{i+2}$, exchange $10$ to $01$ at rate $r(a,b)$ and $01$ to $10$ at rate $u r(b,a)$. Thus a right jump lowers $H_i$ by one. Take
$$
 r(a,b)=1+\tfrac12(k-1)(1+a-b),\qquad k=e^{-\beta},\qquad
 \beta\in\mathbb R,\quad 0\leq u<1\,.
 \tag{SO1}
$$
This is [Ferrari and Liu, equations (2.5), (2.6) and (3.52)](https://arxiv.org/pdf/2412.11626) with $u=e^{-E}$. Their Lemma 3.10 gives the current and susceptibility. We use height increments equal to occupations.

**Proved.** At each density $\rho\in(0,1)$ the process has an equilibrium satisfying both [static tests](response.md). At $\rho=1/2,\ \beta=\log 4,\ u=0$ the variance per site is $1/2$ and the second derivative of the mean growth speed is $5/12$. Even stochastic order for heights fails. In general the evolution admits an order-preserving coupling of all initial heights precisely for $\beta\leq0$.

**Numerical evidence.** The case $\beta=\log 4,\ u=0$ appears in [Section 4.2.1 and Figure 9 of Ferrari and Liu](https://arxiv.org/pdf/2412.11626). Their numerical test concerns particle fluctuations for a flat start. Convergence to the KPZ fixed point for this case remains open in our argument.

## Equilibrium and speed

**Proved.** On a finite cyclic lattice of at least five sites give configurations probability proportional to
$$
 \exp\left(\beta\sum_i\eta_i\eta_{i+1}+h\sum_i\eta_i\right)\,.
 \tag{SO2}
$$
A right jump multiplies this weight by $\exp(\beta(b-a))$. Since $e^{\beta(a-b)}r(a,b)=r(b,a)$, the net outward flux at a configuration divided by its weight is
$$
 (1-u)\sum_i\left[r(a,b){\bf1}_{10}-r(b,a){\bf1}_{01}\right]\,.
 \tag{SO3}
$$
The constant part cancels. The remainder is proportional to $\sum_i(\eta_{i-1}-\eta_{i+2})(\eta_i+\eta_{i+1}-2\eta_i\eta_{i+1})$, which vanishes by translation of the three products. This proves invariance.

Put $s=e^{\beta/2}$ and $w=\sqrt{1+4(s^2-1)\rho(1-\rho)}$. Take a stationary binary Markov chain with mean $\rho$ and probabilities $p$ of each of $10,01$, where
$$
 (\rho-p)(1-\rho-p)=s^2p^2,\qquad
 p=\frac{2\rho(1-\rho)}{1+w}\,.
 \tag{SO4}
$$
Its transition matrix $P$ is strictly positive. The product of its transition probabilities on a cycle has the form (SO2) up to normalization, since the coefficient of $xy$ in $\log P(x,y)$ is $\beta$. The normalized cyclic laws tend locally to the chain by convergence of the powers of $P$. For the infinite dynamics use independent Poisson clocks with a bound on the rates and thin their marks. Information from outside distance $R$ at fixed duration $t$ needs an ordered chain of at least $\lfloor R/3\rfloor$ nearby clock rings. For one observed bond the probability is bounded by $\sum_{n\geq\lfloor R/3\rfloor}(C t)^n/n!$ with $C=10(1+k)$, by counting adjacent choices and ordered times. This proves local convergence and invariance. The Markov chain test in (SR6) applies uniformly in a neighborhood of every interior density.

The other eigenvalue of $P$ is $1-p/(\rho(1-\rho))$. Summing the resulting geometric covariances gives $D=\rho(1-\rho)w$. Given $10$, the conditional mean of $a-b$ is $1-p/(\rho(1-\rho))$. Reflection gives the mean current $J$ and mean growth $B$ as
$$
 -B(\rho)=J(\rho)=(1-u)p
 \left(k-\frac{(k-1)p}{2\rho(1-\rho)}\right)\,.
 \tag{SO5}
$$
Write $x=2\rho-1$. Inserting $w=\sqrt{s^2+(1-s^2)x^2}$ gives
$$
 J(\rho)=\frac{1-u}{2s(1+s)}
 \left(1+\frac{1-3s}{2s^2}x^2+O_s(x^4)\right)\,.
 \tag{SO6}
$$
This gives the asserted values at $s=2,\ u=0$.

## Order

**Proved.** At a contact of two ordered heights, if the upper one can jump down then both have the pattern $10$. If the lower one can jump up then both have the pattern $01$. In either case their heights also agree at the neighboring vertices. The upper profile therefore has a smaller or equal $a$ and a larger or equal $b$. For $k\geq1$ its downward rate is at most that of the lower profile, and its upward rate at least that of the lower one. The common marked Poisson construction preserves order. At positive integer gaps a single jump cannot reverse order and the clocks are separate for the two directions.

For $k<1$ take the four occupations $0101$ above and $1101$ below, pin both heights to zero at $i$ and use identical occupations outside. These heights are ordered. The chance that the upper height becomes negative at $i$ at time $t$ is $t+O(t^2)$, while for the lower height it is $(1+k)t/2+O(t^2)$. The discrepancy contradicts stochastic order for small positive $t$. The expansions use only that two or more influencing rings in the fixed neighborhood have probability $O(t^2)$. The example refutes the microscopic assumption of exact order. It leaves open comparison with a height error negligible on the fluctuation scale.
