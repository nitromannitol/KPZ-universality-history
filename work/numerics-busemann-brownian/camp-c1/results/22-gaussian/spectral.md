# Identifying the covariance from the signed identity

Use [Theorem 1, Sections 1–4](proof.md). The argument below uses only (GT2), (GT3), (GT5), (GT11), positive definiteness of the increment covariance, and $Cg=(V''/2)*g$. Here the star denotes convolution. We include details because a singular spectral measure cannot initially be excluded.

## 1. Spectral measure and slow shifts

Write $\widehat g(\xi)=\int e^{-i\xi x}g(x)\,dx$. The even distribution $K=V''/2$ is tempered by (GT2). Its Fourier transform is a nonnegative even measure $\mu$. Indeed $\int\bar g\, Cg\ge0$ by the variance identity, also for complex functions by symmetry. This extends to Schwartz functions by density of smooth compactly supported tests and continuity of convolution of two Schwartz tests. By Fourier inversion $\widehat K$ is thus nonnegative on squares $|\widehat g|^2$. For each nonnegative compactly supported smooth $\phi$ take a nonnegative smooth compact cutoff $\chi$ equal to one near its support. The functions $\sqrt{\phi+\epsilon\chi^2}$ are smooth of compact support, so $\widehat K(\phi)\ge0$ by taking $\epsilon\downarrow0$. Positivity gives a measure by the representation theorem for positive linear functionals, since on each compact its action is bounded by the sup norm times the value on a cutoff.

For $R>0$ test against a nonnegative smooth cutoff equal to one on $[-1,1]$, evaluated at $\xi/R$. Since its Fourier transform is $R$ times that of the cutoff at $Rx$, (GT2) and two derivatives give
$$
 \mu([-R,R])\le C R.
$$
In particular $\mu(\{0\})=0$. These bounds extend the measure representation to Schwartz tests by cutoff approximation. We have
$$
 Cg(x)=\frac1{2\pi}\int e^{i\xi x}\widehat g(\xi)\,\mu(d\xi),
 \qquad
 V(x)=\frac1\pi\int\frac{1-\cos(\xi x)}{\xi^2}\,\mu(d\xi).
 \tag{GS1}
$$
Indeed the second integral converges locally uniformly in $x$ by dyadic summation, has distributional second derivative $2K$, and is even and zero at zero. Its difference from $V$ is therefore zero. The part of the second integral over $|\xi|>R$ is at most $C/R$. Taking $x=D/R$ with $D$ fixed sufficiently large, (GT2) implies that the part on $[-R,R]$ is at least $c D/R$. Its integrand is at most $x^2/2$ before the constant factor. Consequently
$$
 c R\le\mu([-R,R])\le C R\qquad(R>0).
 \tag{GS2}
$$
The measure has no atoms anywhere. For fixed $\lambda$ average $e^{-i\lambda x} Cg(x)$ on $[-M,M]$ and let $M\to\infty$. By (GT3) this tends to zero. By (GS1) and dominated convergence the limit equals $\widehat g(\lambda)\mu(\{\lambda\})/(2\pi)$. One can choose $\widehat g(\lambda)\ne0$.

Choose a real smooth compactly supported $b$ with $\widehat b\ge0$ and $\widehat b(0)>0$, for instance the autocorrelation of a smooth bump of nonzero integral. Set $b_R(x)=b(x/R)$. Then
$$
 C b_R(0)\ge c_b>0,\qquad
 \|C b_R\|_\infty+R\|(C b_R)'\|_\infty\le C_b.
$$
These follow by (GS1)–(GS2) using $\widehat b_R(\xi)=R\widehat b(R\xi)$, a small interval about zero for the lower bound and dyadic summation for the upper bounds. For fixed real $z$ define $h_R=z b_R/(C b_R(0))$. Then $C h_R\to z$ uniformly on compact sets, the functions $C h_R$ are uniformly bounded, and $(h_R')$ is bounded in first norm with sup norms tending to zero.

## 2. Reducing the nonlinearity to a quadratic test

Subtract (GT11) for $h_R$ from that for $g+h_R$. The term
$$
 \int h_R'\{H(C h_R+Cg)-H(C h_R)\}
$$
tends to zero. Indeed the bracket is bounded by $C_{z,g}|Cg|$ by local Lipschitz continuity of the finite convex function $H$. On a compact use the sup bound on $h_R'$, and off it use (GT3) with the first norm bound. The remaining term gives
$$
 \int g'(x) H(z+Cg(x))\,dx=0 \qquad(z\in\mathbb R).
$$
Convolve in $z$ with a nonnegative smooth approximate identity of compact support. At least one such smoothing $\widetilde H$ has a point with $\widetilde H''(z)>0$, since otherwise the locally uniform limit would be affine, contrary to (GT5). Use the smoothed identity for $u g$ and divide by $u\ne0$. Differentiate twice in $u$ at zero after continuous extension, justified by compact support and boundedness on the relevant compact ranges. This proves
$$
 \int g'(x)(Cg(x))^2\,dx=0 .
 \tag{GS3}
$$

## 3. Removing singular spectrum

Polarize (GS3) in three tests, extend by complex multilinearity and Schwartz approximation, and use (GS1). The result, as an identity of signed measures on the plane $a+b+c=0$, is
$$
 a\,\mu(db)\mu(dc)+b\,\mu(da)\mu(dc)+c\,\mu(da)\mu(db)=0 .
 \tag{GS4}
$$
Here $a,b,c$ denote frequencies only. Each product measure is pushed to the plane by taking the missing coordinate to be minus the sum of the other two. In fact the term with derivative on $g$ in the polarization is the integral of $i a\widehat g(a)\widehat h(b)\widehat l(c)/(2\pi)^2$ under $\mu(db)\mu(dc)$. The other two terms are its permutations. The growth bound (GS2) gives absolute integrability and continuity in the Schwartz tests. These products determine a locally finite measure on the plane, by taking a cutoff in the third coordinate identically one on the needed compact set and approximating by sums of products in the other two.

Fix an arbitrary compact interval $J\subset(0,\infty)$ and let $\phi$ be nonnegative smooth of compact support inside $(0,\infty)$, at least one on $J$. On $0<c<h<1$ divide (GS4) by $c$ and integrate against $\phi(b)$. Using evenness and writing $u=-a=b+c$ for the second and third terms yields
$$
 \int\phi(b)\mathbf1_{\{0<u-b<h\}}\,\mu(db)\mu(du)
 =
 \int_{(0,h)}\!\!\int
 \frac{(u+c)\phi(u)-(u-c)\phi(u-c)}{c}\,\mu(du)\mu(dc)
 \le C_\phi h .
 \tag{GS5}
$$
To justify the operation first use $\epsilon<c<h$ for $\epsilon>0$ and then let $\epsilon\downarrow0$. The combined numerator is bounded by $C_\phi c$ and vanishes outside a fixed compact interval. Use (GS2), dominated convergence on the right and monotone convergence on the left. The left counts pairs in $J$ at distance less than $h$ up to a factor two since there are no atoms.

Partition $J$ into equal intervals of length $\delta$ and use $h=2\delta$ for sufficiently fine partitions. The sum of squared masses of these intervals is at most $C_\phi'\delta$. The densities obtained by spreading each mass uniformly over its interval thus have uniformly bounded second norms. Their measures converge weakly to $\mu|_J$ by uniform continuity of continuous tests on $J$. Taking a weakly converging subsequence in $L^2(J)$ shows that $\mu|_J$ has an $L^2$ density. Exhausting the half-line, using symmetry and absence of a mass at zero, write $\mu(d\xi)=s(\xi)\,d\xi$ with $s\ge0$ locally integrable and locally square integrable off zero.

## 4. The density is constant

Take an even version of $s$. By (GS4), for almost every $(b,c)\in\mathbb R^2$,
$$
 (b+c)s(b)s(c)=b\,s(b+c)s(c)+c\,s(b+c)s(b).
 \tag{GS6}
$$
The Jacobians of the changes of variables are one in absolute value. Let $E=\{0<s<\infty\}$. Then almost every pair in $E\times E$ has sum in $E$, since the diagonal $b+c=0$ and inverse images of null sets under addition have zero two-dimensional measure. Take a bounded symmetric subset $F\subset E$ of positive measure, possible by (GS2). By translation continuity in first norm the convolution $\mathbf1_F*\mathbf1_F$ is continuous and positive near zero. By the sum property its integral over $E^c$ is zero. Thus $E$ has full measure on a neighborhood of zero and then on the whole line, applying the same argument successively to doubled intervals.

Set $d(b)=b/s(b)$ almost everywhere. Equation (GS6) gives $d(b+c)=d(b)+d(c)$ almost everywhere in the pair. To handle the null sets without any preliminary integrability assumption, choose a symmetric bounded set of positive measure where $|d|$ is bounded. The same convolution argument gives an essential bound on a neighborhood of zero, and then local essential boundedness by doubling. For a smooth compactly supported $\phi$ of integral one,
$$
 d(b)=\int[d(b+c)-d(c)]\phi(c)\,dc
$$
almost everywhere, giving a continuous version. By continuity the additive equation holds everywhere for that version, which therefore equals $\kappa b$. We have $\kappa>0$ by positivity and finiteness of $s$ almost everywhere. Hence $s=1/\kappa$ almost everywhere. Fourier inversion gives $V''/2=\kappa^{-1}\delta_0$. Evenness and $V(0)=0$ give $V(x)=\kappa^{-1}|x|$. This completes the covariance identification. $\square$
