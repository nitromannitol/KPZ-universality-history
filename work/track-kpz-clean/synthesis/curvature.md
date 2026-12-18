# Deducing quadratic behavior from the limiting evolution

**Conditional argument for the other groups, 18 December 2026.** This is the scale selection in the next paper. The point is that one can start without a quadratic curvature hypothesis. The hypotheses that supply tightness and comparisons for a particular model are separate. The argument is unrefereed.

Suppose a family of stationary height distributions has continuous mean growth $b(q)$ and a supporting line at slope $d$. Put
$$
 \Delta(u)=b(d+u)-b(d)+vu\ge0,\qquad G(r)=\max_{|u|\le r}\Delta(u).
 \tag{CS1}
$$
Suppose $G(r)/r^p$ is unbounded as $r\downarrow0$ for some $2<p<3$. Fix a small $r_0>0$. Select the radii $r$ for which $G(r)/r^p$ is maximal on $[r,r_0]$. For each such radius set
$$
 S=1/r,\qquad W=2S^2/D,\qquad T=S/(D^2 G(r)).
 \tag{CS2}
$$
Here $D>0$ is the variance per unit length in the Brownian row limit at slope $d$. For a selected radius the only shape estimate needed up to duration $T$ in the moment proof is
$$
 \Delta(u)\le (G(r)/r^p)\max\{r,|u|\}^p\qquad(|u|\le r_0).
 \tag{CS3}
$$
For large slope changes this is the selection property. For small ones it is the maximum in (CS1).

## What has to be shown on the selected sequence

1. In the units (CS2) after removing the plane and following speed $v$, assume every sequence of selected radii going to zero has a subsequential limiting evolution given by the [equilibrium theorem](../manuscript/evolution/evolution.pdf). Write its constants as $m,w,\kappa$. Assume it acts by the same formula on continuous linearly bounded profiles independent of future noise.
2. For each sequence $\theta_r\to\theta$ of scaled slopes consider the stationary input of slope $d+\theta_r S/W$. After passage to a further subsequence, assume the initial data have limit $\theta x+\zeta(x)$ with $\mathbb E\sup_x(|\zeta(x)|-\epsilon|x|)<\infty$ for every $\epsilon>0$. Assume the mean at zero of the evolved heights converges at each fixed positive integer duration to the corresponding limiting mean. This step needs no Brownian limit at a nearby slope.

The next paper derives these assumptions for ordered local dynamics with a spatial moment bound, the single Brownian row and small errors in evolving maxima. The time estimate compares three profiles in a moving interval. Two profiles of different slopes dominate the boundary while lying below the central profile at the observation point. They allow the randomness across the boundary to be resampled. The width at time $hT$ is of order $Wh^{2/(p+1)}$ for $h\le1$. The strict inequality $p<3$ gives the separation exponent needed in the equilibrium theorem.

## Why every other radius follows

**Proved under 1 and 2.** For fixed $\theta_r\to\theta$ the rescaled mean correction $T\Delta(\theta_r S/W)/S$ is bounded by (CS3). For each subsequential limit $c$ of that correction, the limiting mean at every positive integer duration $t$ is $ct$. Divide the fixed point formula by $t$ and let $t$ increase. The parabolic bound in [DOV, Corollary 10.7](https://arxiv.org/pdf/1812.00309v7) and the integrable sublinear error in 2 give
$$
 c=m+w\theta+\kappa\theta^2/4.
 \tag{CS4}
$$
Indeed upper bound the input by the larger of the two lines of slopes $\theta\pm\epsilon$ plus an integrable constant. The reference height for a line of slope $a$ at $wt$ has mean $awt+\kappa ta^2/4+O(t^{1/3})$, with the same fluctuation order in first absolute moment by scaling and skew stationarity. For the lower bound use the single start $wt+\kappa t\theta/2$. Let $\epsilon$ tend to zero. When $\kappa=0$ evaluate the input at $wt$.

Testing the zero slope gives $m=0$, and nonnegativity on both sides forces $w=0$. At $\theta=\pm 2/D$ we get $\kappa\le1$ by (CS1). Take $u_r$ attaining $G(r)$ and use $\theta_r=2u_r/(D r)$. Pass to $u_r/r\to z\in[-1,1]$. The correction equals $1/D^2$, so $1=\kappa z^2$ and $\kappa=1$. Applying the calculation to every convergent sequence of bounded slopes now yields
$$
 \sup_{|z|\le A}|\Delta(rz)/G(r)-z^2|\longrightarrow0
 \qquad(A<\infty)
 \tag{CS5}
$$
along all selected radii.

For every small selected $r$ the ratio $G(r/2)/(r/2)^p$ therefore exceeds $G(r)/r^p$, since their quotient tends to $2^{p-2}$. Given any small $\delta$, take $r$ maximizing $G(x)/x^p$ on $[\delta,r_0]$. This $r$ is selected and tends to zero by unboundedness. Thus $\delta\le r<2\delta$. Otherwise $r/2$ contradicts the choice. Apply (CS5) at $r$ and take a maximum over $|z|\le\delta/r$ to get $G(\delta)/G(r)=(\delta/r)^2+o(1)$. This transfers (CS5) to every radius.

In particular $G$ varies regularly with index two and both sides of $b$ have the same leading correction. The power estimates $S=T^{1/3+o(1)}$ and $W=T^{2/3+o(1)}$ follow from (CS2). This argument does not prove that $G(r)/r^2$ tends to a fixed positive number. A slowly varying factor is still possible. With a positive second derivative one recovers [the usual constants](scope.md).
