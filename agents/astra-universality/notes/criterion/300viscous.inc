
\section{Smoothed Gaussian forcing}\label{sec:spde}

We use the current guide, lines 62--188 of \citet{SP}, and the
theorems named there, since its chronological summary describes
earlier results. The comparison with that draft is conditional on
its proofs.

Consider the planar evolution
\begin{equation}\label{pde}
  dh=(\nu h_{xx}+F(h_x))\,dt+dZ,\qquad \nu>0 ,
\end{equation}
where for $\sigma>0$, $W$ space-time white noise, either
$dZ=\sigma\rho*_x dW$ or $dZ=\sigma(\psi*_{t,x}W)\,dt$.
The real kernels are smooth, compactly supported and have integral
one. A raw input is white noise on a unit square. Distinct squares
are independent, the convolution has finite range, and the laws
are translation invariant. Pairwise independence of adjacent smoothed
squares is not asserted.

\subsection{Which local operation?}

\begin{proposition}\label{viscous}
For $\nu>0$, preservation of logarithmic summation of initial profiles
with common parameter $\beta\ne0$, at every time for common additive
forcing, requires
\[
                     F(q)=\nu\beta q^2+\alpha q+\gamma .
\]
Here it suffices that the integrated forcing be continuous in time
with two continuous spatial derivatives and zero at the initial time,
and that solutions after removal of this forcing have the classical
initial time derivative for smooth initial data. Conversely the
indicated equation in exponential coordinates is linear. An exact
maximum operation is impossible for evolutions smoothing in space
at positive times and continuous at zero in local $C^1$ for smooth
data.
\end{proposition}
\begin{proof}
Take two affine initial profiles with slopes $q,r$ and arbitrary
relative height at the point tested. Their logarithmic combination
$\beta^{-1}\log(e^{\beta h_1}+e^{\beta h_2})$ has derivative
$u=\lambda q+(1-\lambda)r$ and second derivative
$\beta\lambda(1-\lambda)(q-r)^2$ there, for an arbitrary
$0<\lambda<1$. Subtracting the integrated forcing commutes with this
combination. Differentiation at time zero yields
\[
 F(u)+\nu\beta\lambda(1-\lambda)(q-r)^2=
                              \lambda F(q)+(1-\lambda)F(r).
\]
Thus $F(q)-\nu\beta q^2$ is affine. Substitution gives the converse,
using the scalar It\^o correction for temporal white noise. For the
maximum take two transversely crossing affine inputs. The crossing
persists for a short time with different derivatives, and their
pointwise maximum then has a corner.
\end{proof}

\subsection{A local calculation for quadratic growth}

Reverse height and noise if needed so $\beta>0$. Consider the bridge
kernel in \citet[UQK1 and the start of its proof]{SP}. For duration
$h=t-s>0$ and endpoints $x,y$, its score is
\[
 G=\gamma h+\beta^{-1}\log p^\nu_h(y-x+\alpha h)
       +\beta^{-1}\log\mathbf E_{\rm br}e^{\beta W(H_\pi)} ,
 \qquad p^\nu_h(u)=(4\pi\nu h)^{-1/2}e^{-u^2/(4\nu h)} ,
\]
with a Brownian bridge $\pi$ of variance rate $2\nu$ independent
of the noise. Here $W(H)$ is the centered Gaussian integral of
the square integrable function $H$, with variance $\|H\|_2^2$.
For spatial and space-time smoothing respectively put
\[
 H_\pi(r,z)=\sigma\ind_{\{s<r<t\}}\rho(\pi_r-z),
 \qquad H_\pi(r,z)=\sigma\int_s^t\psi(u-r,\pi_u-z)\,\dd u .
\]
The first formula for $G$ uses the unsubtracted Gaussian integral in
the white-time case. The positive It\^o drift from exponentiating the
height cancels the subtraction in the stochastic exponential.

\begin{lemma}\label{cellsp}
For every one of these bridge scores, replacing the raw noise of one
unit cell by an independent copy changes the score by a random
variable with a conditional Gaussian tail uniformly in $s,t,x,y$,
given the exterior. The score at fixed endpoints has infinite upper
support. For unit duration its absolute value on any compact set of
endpoint positions, at a fixed starting time, has a supremum with
all moments.
\end{lemma}

\begin{proof}
The norm of $H_\pi$ on the whole plane is bounded by a deterministic
constant depending on duration, by translation and the triangle
inequality. On a unit square it is bounded by $C$ independent of
duration, since the temporal support of the integrand in the second
formula has bounded length. The same bounds hold for derivatives
in $x,y$ with the bridge realized by translation of its chord.

Condition on the exterior of a square and weight the bridge law by
the exterior exponential, normalizing it to a probability $\Pi$.
This is legitimate by the Gaussian exponential moment and Fubini.
Let $W_0$ denote the noise integral restricted to the square and
$L=\beta^{-1}\log\int e^{\beta W_0(H_\pi)}\Pi(\dd\pi)$.
By Jensen and the Gaussian moments,
\[
        \E_0 e^{\pm a L}\le\exp(C^2 a^2/2)\qquad(a\ge\beta)
\]
since $u\mapsto u^{\pm a/\beta}$ is convex for either sign.
Take two conditional copies and apply exponential Markov to their
difference. This is a conditional statement for each given score.
It does not bound a supremum over arbitrarily fast oscillating paths.

For the whole kernel, the logarithm divided by $\beta$ is bounded
below by $W(\mathbf E_{\rm br} H_\pi)$ by Jensen and Gaussian
Fubini. This deterministic integrand is nonzero since its integral
is $\sigma h$ by the mass normalization, proving unbounded support
even for signed kernels. At unit duration write
$Z(x,y)=\mathbf E_{\rm br} e^{\beta W(H_\pi)}$. By the same Jensen
argument $Z$ and $Z^{-1}$ have uniformly bounded moments of all
orders. The difference of $Z$ between endpoint pairs at distance
$r$ has $L^q$ norm at most $C_q r$ for every fixed $q\ge1$ by the
norm bound on the integrand derivatives, the Gaussian moment formula
and $|e^a-e^b|\le|a-b|(e^a+e^b)$. Thus $\log Z$ has the same
increment bound by H\"older. On a bounded two-dimensional dyadic
grid the largest neighboring increment at level $j$ has $L^q$ norm
at most $C_q 2^{-j+2j/q}$. Summing for $q>2$ gives the continuous
version and the asserted bound on its supremum.
\end{proof}
