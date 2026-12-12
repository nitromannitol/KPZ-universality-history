# Spectral densities of limits at a single mean

Use the assumptions of [Theorem 34](one-mean.md) with $\alpha=1/2$, specifically
$$
 c\sqrt n\le\mathbb E|S_n|\le C\sqrt n\qquad(n\ge1).
 \tag{MV92}
$$
We use the covariance bound [(WC8)](../../results/21-counts/counts.md) and (MV87). Uniform versions of the conclusions apply for uniform constants in (MV92) on a fixed compact set of means. Write $S(x,y)=\sum_{i=x}^{y-1}(I_i-a)$ for integer $x\le y$, extending antisymmetrically. Use the continuous interpolation $P_n(x)=n^{-1/2}S(0,nx)$ on the mesh $n^{-1}\mathbb Z$.

**Theorem 36. Conditional author proof pending check.** The sequence $c_k=\operatorname{Cov}(I_0,I_k)$ has a nonnegative even spectral density $f$ with convention
$$
 c_k=\int_{-\pi}^{\pi} e^{i k \theta} f(\theta)\,\frac{d\theta}{2\pi}.
$$
For every finite $p\ge1$,
$$
 \int_{-r}^{r} |f(\theta)|^p\,d\theta \le C_p r
 \qquad(0<r\le\pi).
 \tag{MV93}
$$
If $P_n$ converges along a subsequence to $P$ in distribution locally uniformly on $\mathbb R$, there exists a nonnegative even $s$ such that along that subsequence
$$
 f(\cdot/n)\longrightarrow s\quad\text{in }L^p_{\rm loc}(\mathbb R),
 \qquad \int_{-R}^R |s(\xi)|^p\,d\xi\le C_p R
 \quad(0<R<\infty,\ 1\le p<\infty).
 \tag{MV94}
$$
This density satisfies
$$
 \operatorname{Cov}(P(y)-P(x),P(v)-P(u))=
 \int_\mathbb R
 \overline{\left(\int_x^y e^{it\xi}\,dt\right)}
 \left(\int_u^v e^{it\xi}\,dt\right)
 s(\xi)\,\frac{d\xi}{2\pi}.
 \tag{MV95}
$$
No Gaussianity of the subsequential limit is assumed. Let $g$ be smooth and of compact support, and put $C g(x)=\frac{d}{dx}\operatorname{Cov}(P(x),\int g\,dP)$, defining the integral by parts. For each integer $m\ge0$ and $R\ge2$,
$$
 \begin{split}
 \int_{R\le|x|\le 2R}|\partial_x^m Cg(x)|\,dx &\le C_{m,g},\\
 \sup_{R\le|x|\le2R}|\partial_x^m Cg(x)|
 &\le C_{m,g,\epsilon} R^{-1/2+\epsilon}\qquad(\epsilon>0).
 \end{split}
 \tag{MV96}
$$
These bounds in particular put each derivative in $L^r(\mathbb R)$ for every $r>1$. The two-sided profile bounds in (MV92), and convergence of the spectrum to a unique positive constant, are unproved at the selected mean.

## Proof

**Step 1. The covariance of one translated window.** For $n\ge1$, fixed $b>0$ and $j=\lfloor nb\rfloor\ge1$, set
$$
 K_{n,b}(k)=\frac1n\operatorname{Cov}(S(0,j),S(k,k+j)).
$$
These numbers are uniformly bounded by a constant depending on $b$ by [(PF3)](../../results/20-profile/proof.md) at the exponent of (MV92). For $R\ge 4(1+b)$ we have
$$
 \frac1n\sum_{Rn\le |k|<2Rn}|K_{n,b}(k)|\le C_b,\qquad
 \sup_{Rn\le |k|<2Rn}|K_{n,b}(k)|\le C_{b,\epsilon} R^{-1/2+\epsilon}.
 \tag{MV97}
$$
Indeed after expanding both sums into unit coordinates, for each fixed pair of relative coordinates the sum over $k$ of the absolute covariances is bounded by a fixed number of applications of (MV87) over comparable lags. There are $j^2$ pairs, and the two normalizations divide by $n^2$. The supremum bound follows from (WC8) applied to the two windows. Taking for example $\epsilon=1/4$ and summing geometrically gives, for every $r>1$,
$$
 \frac1n\sum_k |K_{n,b}(k)|^r\le C_{r,b},\qquad
 \lim_{H\to\infty}\sup_n\frac1n\sum_{|k|\ge Hn}|K_{n,b}(k)|^r=0 .
 \tag{MV98}
$$

**Step 2. Scaled densities.** At $n=b=1$ this gives $(c_k)\in\ell^2$, so its Fourier series $f$ exists in $L^2$ with the stated convention. It is nonnegative since its Fejér approximations are variances of normalized exponential sums of the centered increments, and it is even by symmetry. For general $n,b$ the Fourier series of $K_{n,b}$ is
$$
 F_{n,b}(\theta)=\frac1n\left|\sum_{l=0}^{j-1}e^{il\theta}\right|^2 f(\theta).
$$
For $2\le p<\infty$ use Hausdorff–Young at $r=p/(p-1)>1$ in (MV98). This gives
$$
 \int_{-\pi n}^{\pi n}
   |F_{n,b}(\xi/n)/n|^p\,d\xi\le C_{p,b}.
$$
At $b=1$ the multiplier $n^{-2}|\sum_{l<n}e^{il\xi/n}|^2$ is bounded below by a positive constant for $|\xi|\le1$, so $\int_{-1/n}^{1/n}|f|^p\le C_p/n$. For $r\le1$ take $n=\lfloor1/r\rfloor$, and for larger $r$ use $n=1$ in the full density bound. This proves (MV93), including smaller powers by Hölder.

**Step 3. Strong convergence.** Local uniform convergence in law along the given subsequence implies for each fixed $x$,
$$
 K_{n,b}(\lfloor nx\rfloor)\ \longrightarrow\
 K_b(x)=\operatorname{Cov}(P(b)-P(0),P(x+b)-P(x)).
$$
This uses uniform integrability from (PF3) at exponent $1/2$ for arbitrarily large moments. By boundedness and (MV98) the step functions converge strongly in $L^2(\mathbb R)$. Their Fourier transforms, with convention $\widehat h(\xi)=\int e^{-ix\xi}h(x)\,dx$, are
$$
 \left(\int_0^1 e^{-it\xi/n}\,dt\right)
    F_{n,b}(\xi/n)/n.
$$
For an infinite sum this follows by truncating the step functions in $L^2$ and using periodicity of the Fourier series on every bounded frequency interval. By Plancherel the transforms converge strongly in $L^2$ to $\widehat K_b$. On $[-R,R]$, choose $b>0$ with $bR<1$. The multiplier of $f(\xi/n)$ in this transform converges uniformly there to $|\int_0^b e^{it\xi}\,dt|^2$, bounded away from zero. Thus $f(\cdot/n)$ converges there in $L^2$ to a limit $s$. These limits agree on nested intervals. By (MV93) the scaled functions are bounded in every finite $L^p$ on any compact interval, so interpolation proves all of (MV94).

For arbitrary fixed $b>0$ the same transform formula now gives $\widehat K_b(\xi)=|\int_0^b e^{it\xi}\,dt|^2 s(\xi)$. This lies in $L^1$ by (MV94) on dyadic intervals. Fourier inversion applies pointwise since $K_b$ is continuous. At $x=0$ the result is the variance of $P(b)-P(0)$. The limit has stationary increments by mesh translations and convergence, and polarization of this variance formula gives (MV95), since the right side is real by symmetry of $s$.

**Step 4. Smooth tests.** By (MV95), (MV94) and integration by parts, $Cg$ is smooth with Fourier multiplier $s$, and $\partial_x^m Cg=C(g^{(m)})$. To prove (MV96) for $m=0$ first use
$$
 \frac{1}{h}\operatorname{Cov}\left(P(x+h)-P(x),\int g\,dP\right)
 \quad (0<h\le1).
$$
For the integral estimate take $R$ larger than four times the support radius plus four. Approximate the covariance by the lattice covariance of the $n^{-1/2}$-normalized increment on $[\lfloor nx\rfloor,\lfloor nx\rfloor+\lfloor nh\rfloor)$ against
$n^{-1/2}\sum_j g(j/n)(I_j-a)$. Convergence follows by summation by parts and (PF3). In the integral of its absolute value over $R\le |x|\le 2R$, each of the at most $\lfloor nh\rfloor$ relative indices in the first block and $O_g(n)$ indices in the test contributes at most $C_g/n^2$ by (MV87), using the spatial mesh $1/n$ and the covariance normalization. This bound divided by $h$ is uniform. Apply Fatou, first in $n$ and then as $h$ decreases to zero.

For the pointwise estimate use a fixed spatial average. Write $U(x)=Cg(x)$. Then
$$
 U(x)=\int_0^1 U(x+s)\,ds
      -\int_0^1 (1-s) U'(x+s)\,ds .
$$
The first term is $\operatorname{Cov}(P(x+1)-P(x),\int g\,dP)$. The second is $\int_0^1 \operatorname{Cov}(P(x+s)-P(x),\int g'\,dP)\,ds$ by $U'=C(g')$ and integration by parts in $s$. Each of these covariances is bounded by $C_{g,\epsilon} R^{-1/2+\epsilon}$ for $R\le |x|\le 2R$, uniformly in $0\le s\le1$, by (WC8) and integration by parts against $g$ or $g'$. Indeed anchored partial increments over the fixed support interval and the unit or shorter increment near $x$ correspond to lattice intervals of length at most $C_g n$ and separation at least $R n/2$ for large $R$, using the same convergence of covariances as in Step 3. For bounded $R$ use smoothness and (MV94). Replacing $g$ by $g^{(m)}$ proves (MV96).
