# Exact boundary law in the Bernoulli crossing process

Consider the update [Theorem 1](process.md) on a stationary, shift-invariant line or ring as in [Theorem 3](rings.md). Use $p\in(0,1)$ for the parameter of the split, $b=1-p$, and $\beta=b/p$. The application to the fixed Bernoulli law has $p=1/4$. At the input to a parallel step write
$$
 G_i=U_{i-1}+V_i,\qquad a_i=\mathbf 1_{\{U_{i-1}>0\}},
$$
and denote the output by primes. In particular $a'_{i+1}=\mathbf 1_{\{U'_i>0\}}$.

**Proposition 6.** For nonzero complex $z_i$ with $|z_i|\le1$, equal to one off a finite set on the line, set $r_i=z_{i-1}/z_i$. Then
$$
 \mathbb E\prod_i z_i^{G_i}\prod_i(1-\beta(r_i-1)a_i)
  =\mathbb E\prod_i z_i^{G_i}\prod_i(1+(r_i-1)a_i).
 \tag{BD1}
$$
For $S=G_1+\cdots+G_n$, with $1\le n<N$ on a ring of $N$ sites, every bounded function $F$ on the nonnegative integers satisfies
$$
 \mathbb E[(a_1-a_{n+1}) F(S)]
 =
 \mathbb E\big[a_{n+1}(1+(\beta-1)a_1)(F(S+1)-F(S))\big].
 \tag{BD2}
$$
In particular, writing $\alpha=\mathbb E a_1$, $c_n=\mathbb E[a_1 a_{n+1}]$,
$$
 \operatorname{Cov}(a_1-a_{n+1},S)=\alpha+(\beta-1)c_n .
 \tag{BD3}
$$
If $\alpha>0$ and $p\le1/2$, the law of $S$ given $a_1=1$ stochastically dominates the law of $S+1$ given $a_{n+1}=1$. The order reverses when $p\ge1/2$. The two laws agree for $p=1/2$.

**Proof.** For a geometric variable $D$ with mass $p b^d$ at $d\ge0$, an integer $m\ge0$ and $r\ne0$, the finite sum identity
$$
 \mathbb E\big[r^{\min(m,D)}
    (1-\beta(r-1))^{\mathbf1_{\{D<m\}}}\big]
 = (br)^m+(1-br)\sum_{d=0}^{m-1}(br)^d=1
$$
uses $p(1-\beta(r-1))=1-br$. Set $m=G_i-a_i$. By conservation and (CR4),
$$
 \mathbb E\left[z_i^{U_i'} z_{i-1}^{V_i'}
       (1-\beta(r_i-1))^{a_{i+1}'}\mid U,V\right]
   =z_i^{G_i} r_i^{a_i}.
 \tag{BD4}
$$
Use conditional independence and multiply. The output product of powers is $\prod_i z_i^{G_{i+1}'}$. Stationarity followed by a single simultaneous spatial shift thus proves (BD1).

Take $z_i=z$ for $1\le i\le n$ and one elsewhere, $0<z<1$. The two ratios different from one are $1/z$ and $z$. Expanding both products in (BD1) and dividing by the nonzero common scalar gives
$$
 \mathbb E[z^S(a_1-z a_{n+1})]
 = (\beta-1)(z-1)\mathbb E[z^S a_1a_{n+1}].
$$
Compare power series coefficients and use bounded linear combinations and dominated convergence. This gives both (BD2) and
$$
 \mathbb E[a_1 F(S)-a_{n+1}F(S+1)]
 = (\beta-1)\mathbb E[a_1a_{n+1}(F(S+1)-F(S))].
$$
The latter proves the asserted stochastic orders on testing nondecreasing $F$ and dividing by $\alpha$. For (BD3) truncate the identity function in (BD2), use finite first moments of $S$ and boundedness of the truncated first differences, and then use $\mathbb E(a_1-a_{n+1})=0$. $\square$

**A single-site form.** Differentiating the finite polynomial in the geometric identity also gives a martingale difference
$$
 M_i=V_i'-\beta a'_{i+1}-a_i,\qquad
 \mathbb E[M_i\mid U,V]=0,\qquad
 \mathbb E[M_i^2\mid U,V]=\beta(1+\beta)(1-b^{G_i-a_i}).
 \tag{BD5}
$$
For the last equality put $t=\min(m,D)$ and $e=\mathbf1_{\{D<m\}}$. The first two derivatives give $\mathbb E t=\beta\mathbb E e$ and $\mathbb E(t^2-t-2\beta te)=0$. Now expand $(t-\beta e)^2$. Given the past layer these variables are independent, and the same centering holds given the entire past through the old layer. Taking expectations yields $\mathbb E V=(1+\beta)\alpha$.

**A check on what this controls.** With $C(k)=\operatorname{Cov}(a_0,G_k)$, (BD3) gives $\sum_{k=0}^{n-1} C(k)-\sum_{k=-n}^{-1} C(k)=\alpha+(\beta-1)c_n$. For $n\ge2$ this fixes $C(n-1)-C(-n)=(\beta-1)(c_n-c_{n-1})$. It does not fix the sum of those two covariances. In particular (BD2) compares two different conditional laws of the *same* block. Neither is the law tilted by its total mass.

**Whole-proof check.** The case $G_i=a_i$ in (BD4) has a zero-length geometric sum and $U_i'=0$, including when the common mass is one. The retained variable in (BD4) carries $z_{i-1}$, so the output exponents pair $U_i'$ with $V_{i+1}'$, giving the same spatial shift for $G$ and the indicator. The extraction of (BD2) uses power series only inside the disk and needs no exponential moments. In (BD5) the variance is conditional on the old layer and no space-time independence of the $M_i$ is asserted.
