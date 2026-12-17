# A covariance bound for signed weights

Let $Y$ be a nonconstant integrable weight with finite variance. Use independent copies on the arrival sites of directed paths of length $T$ to or from a fixed point. Select one optimizing path $\pi$ by a fixed priority at ties. Let $V$ be its score with deterministic prices. Let $\mathcal C$ be a deterministic set of sites, $S=\sum_{z\in\mathcal C}(Y_z-\mathbb EY)$, and let $a$ and $\eta>0$ satisfy $p=\mathbb P(Y>a+\eta)>0$.

**Lemma, proved.** For every $B>0$,
$$
 \frac{2B}{p\eta^2}\operatorname{Cov}(V,S)
 \ge aT-\mathbb E\sum_{z\in\pi}Y_z
       -T\mathbb E(a-Y-B)_+ -BT\mathbb P(\pi\not\subset\mathcal C).
 \tag{SL1}
$$
Here membership of a path refers only to the counted arrivals.

**Proof, proved.** Once all other weights are fixed, the event that the selected path uses $z$ is increasing in $Y_z$. Hence
$$
 \mathbb E\sum_{z\in\pi}(a-Y_z-B)_+
 \leq\mathbb E(a-Y-B)_+\sum_z\mathbb P(z\in\pi)
 =T\mathbb E(a-Y-B)_+ .
$$
Use $a-y\leq B\mathbf1_{\{y\leq a\}}+(a-y-B)_+$ and discard at most $T$ sites on a path leaving $\mathcal C$. In twice the covariance with $Y_z$ use the product of the two changes on replacing $Y_z$ by an independent copy. It is nonnegative, and at least $\eta^2$ if $z\in\pi$, $Y_z\leq a$ and the copy exceeds $a+\eta$. Summing proves (SL1).

**Application, proved given confinement and the mean shape.** Use $V$ equal to the largest score to a fixed terminal after subtracting the supporting plane. On a compact interval of slopes whose contacts stay strictly below the essential supremum, choose $\delta,\eta>0$ and $a$ uniformly with every contact shape below $a-2\delta$ and $\mathbb P(Y>a+\eta)>0$. By uniform convergence of the raw scores divided by $T$ to the shape, the maximizing velocity has supporting loss tending to zero in probability. Uniform integrability gives $\mathbb E\sum_{z\in\pi}Y_z\leq(a-\delta)T$ for all sufficiently large $T$. Choose $B$ with $\mathbb E(a-Y-B)_+\leq\delta/4$, then a tube of radius $CW_T$ with exit probability at most $\delta/(4B)$. The covariance is at least $cT$. If $\|V\|_2\leq C A_T$, then Cauchy--Schwarz gives $T\leq C A_T^2W_T$.

**Application to minimization, proved.** Reversing signs proves the counterpart for minimizing fixed-length path sums in an independent environment. For nonconstant lengths the same one-site argument uses $\mathbb E|\pi|$ in the truncation term, $\mathbb E[|\pi|\mathbf1_{\{\pi\not\subset\mathcal C\}}]$ in the exit loss and $a\mathbb E|\pi|$ in the raw-score difference. For this extension take a finite family of simple paths, so each path uses each coordinate at most once. For a countable family it suffices that the selected path exists, the value is square-integrable and the three displayed expectations are finite. The sums of nonnegative tail terms then pass by monotone convergence.
## A shorter estimate using convexity

**Proved.** With the notation of (SL1) put $\Phi(y)=\mathbb E(Y'-y)_+^2$ for an independent copy $Y'$. The same product of differences in the covariance identity gives
$$
 2\operatorname{Cov}(V,S)\geq\mathbb E\sum_{z\in\pi\cap\mathcal C}\Phi(Y_z).
$$
Indeed every increase of a visited weight increases the maximum by at least the increase. Since $\Phi$ is convex and nonincreasing, the last sum is at least $T\Phi(a)$ on the event of confinement and raw score at most $aT$. This event has probability at least $1/2$ for all large $T$ by uniform convergence in probability to the mean shape, with $a$ strictly between the largest contact shape and the essential supremum. This proof needs no uniform integrability of the maximal raw sum divided by $T$. For paths of variable length use $|\pi|\Phi(a)$ on the corresponding event with average score at most $a$ and length bounded below. The version (SL1) needs only a bound on the expectation of the raw sum and an estimate of the length lost on exit.
