# A cap on the vertical edge at a corner

Take independent uniform $[0,1]$ weights at the selected direction of [01, Corollary 2](../../results/01-moments/proof.md). Let $I:=B(0,e_1)$ and $J:=B(0,e_2)$. Put $a:=\mathbb E I$, $\alpha:=a-1/2$ and $\beta:=\mathbb E J-1/2$. All proofs have author status pending check.

**Theorem 1.** Proved. For every $r>0$ one has
$$
 \operatorname{Cov}(I,\min(J,r))>0.
 \tag{CP1}
$$
For every $r>1$ with $\mathbb P(J>r)>0$ one has $\operatorname{Cov}(I,\mathbf 1_{\{J>r\}})<0$.

For the first inequality we use $\alpha\beta<1/12$ from [16, (SP3)](../../results/16-corner/shape.md) and $a>1$ from [the slope bound, (MS1)](slope.md). The sign at $r=\infty$ follows directly from (SP3). For finite $r$ it is useful that the difference of the heights at the two successors contains an independent difference of uniforms. For a concave test of its negative part we can replace the remaining random shift by a deterministic shift with prescribed mean negative part. This gives a polynomial lower bound for the covariance.

## Step 1. A scalar identity, proved

By additivity and recovery write
$$
 I=W+Y^+,\qquad J=W+Y^-,\qquad
 Y=B(e_2,e_1),
$$
where $W$ is uniform independent of $Y$. The difference $Y$ has the form $U-V-T$, with $U,V$ independent uniforms at $e_2,e_1$ and $T$ independent of both. Indeed each ordinary passage from $e_2,e_1$ adds its own first weight to a continuation involving only later levels. Take the Busemann limit of their difference as in [01](../../results/01-moments/proof.md). We have $\mathbb E Y^+=\alpha$ and $\mathbb E Y^-=\beta$.

For real $s$ put
$$
 \Phi(s):=\mathbb E(s-W)^+,\qquad
 g_a(s):=\mathbb E[(a-W)(s-W)^+],\qquad
 \Psi(s):=g_a(s)-\alpha\Phi(s).
$$
Since $a>1$, the function $g_a$ is increasing and convex in the weak sense, with derivative bounded above by $\alpha$. Conditioning on $Y$ and using $Y^+Y^-=0$ yields
$$
 \operatorname{Cov}(I,\min(J,r))
 =\mathbb E[(a-I)(r-J)^+]
 =\mathbb E g_a(r-Y^-)-\alpha\Phi(r).
 \tag{CP2}
$$
On $J>r>1$ we have $I=W\leq1<a$, giving the second assertion of Theorem 1.

## Step 2. Replacing the shift, proved

Let $L:=(1/(2\alpha))^{1/3}$ and $Z:=(V-U+L-1)^+$. Since $0<\alpha-\beta=1-2t_*<1$, the bound on $\alpha\beta$ and $\alpha>1/2$ give $\alpha<1+1/6$. Therefore $2/3<L<1$. The survival of $Z$ at $u\geq0$ is $(L-u)_+^2/2$, so
$$
 \mathbb E Z=L^3/6=1/(12\alpha)>\beta.
$$
For fixed $r>0$ put $G(z):=g_a(r)-g_a(r-z)$ on $z\geq0$. This function is concave, nondecreasing and strictly increasing up to $r$. We claim
$$
 \mathbb E G(Y^-)<\mathbb E G(Z).
 \tag{CP3}
$$

To prove this let $M(t):=\mathbb E(V-U+t)^+$ and $C(t):=\mathbb E G((V-U+t)^+)$. Both vanish for $t\leq-1$, and $M$ increases strictly from zero to infinity on $t>-1$. The derivative of $C$ as a function of $M$ there is
$$
 \frac{C'(t)}{M'(t)}
 =\mathbb E[G'(V-U+t)\mid V-U+t>0].
$$
Indeed the functions being differentiated are Lipschitz and the translated variable has no atom at zero. This derivative is nonincreasing in $t$. For $t_1<t_2$ the two conditional densities on $z>0$ are proportional to $(1-|z-t_i|)^+$. Log concavity of the triangular density gives a nondecreasing ratio of the second to the first on their common positive support, with only the first possibly present to the left and only the second to the right. Thus the second conditional law is stochastically larger, giving the assertion since $G'$ is nonincreasing. The derivative is positive for $-1<t\leq L-1$ because the conditional density is positive just to the right of zero. Consequently $C$ as a function of $M$ is concave including at zero by continuity, and strictly increasing up to $M(L-1)$. Jensen's inequality and $\mathbb E M(T)=\beta<M(L-1)$ give (CP3).

## Step 3. The integral, proved

By (CP2) and (CP3) the covariance is strictly greater than
$$
 B_r:=\Psi(r)-\mathbb E G(Z)
 =\Psi(r)-\frac12\int_0^{\min(r,L)} g_a'(r-u)(L-u)^2\,du.
 \tag{CP4}
$$
If $r\geq1$ then $\Psi(r)=1/12$ and $G(z)\leq\alpha z$, so $B_r\geq0$.

For $0\leq s\leq1$ direct integration gives
$$
 \Psi(s)=s^2/4-s^3/6,\qquad
 g_a'(s)=as-s^2/2,\qquad
 a=(1+L^{-3})/2.
$$
For $L<r<1$ we have $B_r''=1/2-r+L^3/6<0$. On $0<r<L$ integrating (CP4) yields
$$
 \frac{d^2}{dr^2}\left(\frac{B_r}{r^2}\right)
 =\frac{-10L^4+6L^3r-5L^3-5}{120 L^3}<0 .
$$
The endpoint values needed for these two concavity tests are
$$
 \lim_{r\downarrow0}\frac{B_r}{r^2}
 =\frac{2-L^2-1/L}{8},\qquad
 B_L=\frac{L}{240}(12L^4-15L^3-40L^2+60L-15),\qquad
 B_1\geq0 .
$$
The first is nonnegative since $(L-1)(L^2+L-1)\leq0$ on $[2/3,1]$. The quartic in the second expression is concave there since $144L^2-90L-80<0$, and it is positive at both endpoints. This proves $B_r\geq0$ throughout and gives (CP1).

## What remains

For the west strip representation [corner, (DC2)](../../notes/corner/REPORT.md), restricting the strip to exits of vertical height zero and one gives a maximum of a constant and a constant minus $J$, conditional on the west strip. Its covariance with $I$ is nonpositive by (CP1). The unrestricted strip requires a minimum of shifted vertical prefixes. The thresholds for the first edge then depend on later edges, which also enter $Y$. The estimate (CP1) gives no bound for the accumulation over long horizontal blocks in [05, (B4)](../../results/05-slab/proof.md).
