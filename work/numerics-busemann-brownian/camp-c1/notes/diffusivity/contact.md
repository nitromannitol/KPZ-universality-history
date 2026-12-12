# A common terminal in a conditional covariance

This note concerns the selected uniform model. As in [the pair of profiles](twofields.md), observe the antidiagonal heights at $(-m,m)$, $(0,0)$ and $(n,-n)$, with $m,n\ge1$. Write $F,G$ for the first height minus the second and the second minus the third, using the convention $h(x)=B(x,0)$. Use $\mathcal H_s$ for the sigma algebra of the weights on layers $0,\ldots,s-1$ counting upwards from the observation layer. Let
$$
 \Delta_s F=\mathbb E[F\mid\mathcal H_{s+1}]-\mathbb E[F\mid\mathcal H_s],
 \qquad
 d_s=\mathbb E[\Delta_s F\,\Delta_s G].
$$
Then $\operatorname{Cov}(F,G)=\sum_{s\ge0}d_s$ by the martingale decomposition and the deterministic Busemann limit. We give an exact formula for $d_s$ with two different terminal profiles, and a summable bound on one of its two negative terms.

## The formula

Translate the observation layer to $s$ levels below a base at zero. For the contribution of terminal site $j$ and a correlation parameter $r\in[0,1]$ do the following.

1. Use independent environments strictly above the base for the two copies, and a common independent environment below.
2. At site $j$ of the base use independent uniform weights $u,v$ in the two copies. At each other site of the base independently use the same uniform weight in both copies with probability $r$, and two independent uniforms otherwise. The base choices are independent of the other layers.
3. Write $P_s^1,P_s^2$ for the two endpoint index maps to the base, as in [the one-target proof](basin.md), and $I_s^l(j)=\{i:P_s^l(i)=j\}$. For this term let
$$
 y_1=\mathbf1_{\{-m\in I_s^1(j)\}}-\mathbf1_{\{0\in I_s^1(j)\}},\qquad
 y_2=\mathbf1_{\{0\in I_s^2(j)\}}-\mathbf1_{\{n\in I_s^2(j)\}} .
$$

**Lemma 1. Author proof.** With $K(u,v)=\min(u,v)-uv$ one has
$$
 d_s=\int_0^1\sum_{j\in\mathbb Z}\mathbb E[K(u,v)y_1 y_2]\,dr . \tag{TC1}
$$
For fixed $s$ the sum is finite.

**Proof.** Condition on the common slab. Both predictors as functions of the next layer depend only on the finite cones of endpoints of the three starts, since the profile strictly above that layer is integrated against its independent law. To check this, normalize the base heights relative to a fixed site in the layer strictly above. Each base height is a sum of its own uniform and the maximum of its two parent heights. Changes of common additive constant cancel in differences. Each predictor is Lipschitz separately in each weight and its corresponding partial derivative is the expectation of the relevant difference of endpoint indicators. Indeed all maxima choose unique paths almost surely, and the difference quotients are bounded by two. Fubini and dominated convergence apply.

For two functions $f,g$ of a finite collection of independent variables, take the product expectation in the two copies with each coordinate retained with probability $r$. Its derivative in $r$ is the sum over coordinates of the product-expectation change from forcing that coordinate independent to forcing it shared. This follows by differentiating the multilinear polynomial in the coordinate retention probabilities and then setting all equal. Conditional on all other coordinates the change for a uniform variable is the covariance of two functions of this single uniform. For Lipschitz functions $A,B$ this covariance is $\int_0^1\int_0^1 K(u,v)A'(u)B'(v)\,du\,dv$, by writing the functions with their almost-everywhere derivatives and taking the covariance of the two threshold indicators. Integrate the retention derivative over $r$ and apply the preceding identities to the two predictors. Independent upper histories realize their derivative product, giving (TC1).

## Two kinds of negative terms

The product $y_1y_2$ equals $-1$ precisely on the union of these disjoint cases.
$$
 \begin{array}{ll}
 E_s^{\mathrm{in}}(j):& 0\in I_s^1(j)\cap I_s^2(j),\
       -m\notin I_s^1(j),\quad n\notin I_s^2(j),\\
 E_s^{\mathrm{out}}(j):& -m\in I_s^1(j),\quad n\in I_s^2(j),\
       0\notin I_s^1(j)\cup I_s^2(j).
 \end{array} \tag{TC2}
$$
Use $b_s^{\mathrm{in}}(m,n),b_s^{\mathrm{out}}(m,n)$ for the nonnegative expressions on the right of (TC1) replacing $y_1 y_2$ by the respective event indicator. Thus $d_s=d_s^+-b_s^{\mathrm{in}}-b_s^{\mathrm{out}}$ with $d_s^+\ge0$ the contribution when $y_1y_2=1$.

**Theorem 2. Author proof.** Let $p_s$ be the probability that two adjacent paths in a single field have distinct positions after $s$ steps. For integers $k\ge1$, $T\ge2$,
$$
 \sum_{s=T}^{2T-1}\max_{1\le m,n\le k} b_s^{\mathrm{in}}(m,n)
 \le C k^3(k+\log(2T))\log^{12}(2T)\, p_{\lfloor T/2\rfloor}. \tag{TC3}
$$
In particular the sum over all $s\ge1$ is finite for fixed $k$, by [(B1)](basin.md). No such estimate is established here for $b_s^{\mathrm{out}}$.

**Proof.** For fixed $j$ normalize the two upper height profiles $h,\tilde h$ by subtracting their respective base heights at $j$. Take their pointwise maximum at the base and evolve it in the common slab. At a start $i$, the paths with endpoint $j$ have the same optimal value in both normalized profiles. Consequently the preimage interval of $j$ under the combined optimization is precisely
$$
 I_s^1(j)\cap I_s^2(j). \tag{TC4}
$$
Indeed the score to another endpoint in the combined problem is the maximum of its scores in the two original problems. Strict comparisons of the $j$-score with all alternatives hold simultaneously almost surely. Ties among other endpoints do not affect this assertion. Existence of the base normalization and uniqueness follow as in [the one-target proof](basin.md), separately in each field. For the combined problem all comparisons involving a path to $j$ are strict unless no such path wins, up to null events. At an intermediate layer every combined optimal path to $j$ still uses only sites in the combined preimage interval on each higher layer. The own terminal score occurs twice at the common endpoint, but the optimizing path to that endpoint is unique.

On the first event of (TC2), this intersection has width at most $2k-1$ and contains zero. The condition for this first event is increasing in $m,n$, since $I_s^l$ are intervals containing zero. Translation to place $j$ at zero changes the observed site to $-j$ and yields the same joint law with its special base weight pair now at zero. Since $0\le K\le1/4$, summing over $j$ and taking $m=n=k$ counts at most $k/4$ times the probability under that joint law that the intersection at zero has width in $[1,2k-1]$. In fact the observed site has to be both among the first $k$ and last $k$ sites of the intersection.

We now apply the predictable scoring bound of [the growing-width proof](growing.md) to this single target, with the combined profile in place of the individual one. For clarity, the needed conclusion is that the sum of probabilities of visits to widths $1,\ldots,K_0$ over a dyadic time interval $[D,2D)$, $K_0=2k-1\le 4D$, is bounded by
$$
 C K_0^2(K_0+\log(2D))\log^{12}(2D)
 \mathbb P\{I_D^1(0)\cap I_D^2(0)\ne\varnothing\}+O(D^{-6}). \tag{TC5}
$$
The proof of (TF6) in [the pair argument](twofields.md), Step 2, applies with the following changes. The base interval is the singleton $\{0\}$ at layer zero and we use the ordinary joint probability, with $J_0=[D,2D)$ in the live prefix decomposition. The score, visits, test functions and derivative bounds use only the single combined profile. At a scored vertex belonging to the intersection the suffix ends at the target. Increasing that weight cannot decrease the descendant interval, and reference sites outside it have no optimal path through that vertex. All errors in the gap bound follow using that each centered gap of the combined maximum lies between the two individual centered gaps. Each original field is marginally stationary and has the increment tails (M1) of [01](../../results/01-moments/proof.md). All weights below zero are still fresh and common, so the same path counts and the same conditional exponential moment estimates for the score hold. Thus all constants in (TC5) are independent of $r$. The live-prefix upper bound now uses probability of life at the start $D$.

By (TC4) that probability is bounded by $\mathbb P\{I_D^1(0)\ne\varnothing\}=p_D$. We have $p_D\ge 1/(D+1)$ by (B3), so the error is absorbed. For $2k-1>4D$ the trivial bound by $D$ suffices. Cover $[T,2T)$ by the two dyadic intervals starting at the largest power of two at most $T$ and its double. Monotonicity of $p_s$ and integration in $r$ finish (TC3).

**Scope.** The outer event forces the preimages in (TC4) to be disjoint. The corresponding gap between them need not be a descendant interval of any single target, and the scoring argument does not apply to that gap. The integrability in (TC3) is for one negative contribution to (TC1). The signed covariance of the full observables is not bounded here by that contribution.
