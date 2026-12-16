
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

The bridge kernels compose by integration of the exponentials
before taking the logarithm divided by $\beta$, by conditioning a
bridge on its intermediate station. Ordered endpoint kernels have a
nonnegative two by two determinant by swapping the two continuations
at a first meeting, as in \citet[UQK1]{SP}. In the white-time
integrals, a pair of paths before and after swapping gives the same
\emph{sum} of integrands in $L^2$ in the noise coordinates.
Consequently the identity holds for almost all paths and noise by
Fubini, which is enough for disintegration. This is a comparison of
two endpoints, not an assumption on the sign of the spatial
covariance.

\begin{proposition}\label{prop:kgauss}
\proved Use $K=\beta G$ at duration one for the quadratic
bridge rule. In the white-time case \textup{(S,I,N,$\mathrm T_0$)} hold
at every real velocity. In the space-time convolution case
the order and composition still hold and the one-factor tail
test passes, but successive factors are dependent.
In the white-time case even rows with arbitrarily large
separation need not be independent. These statements allow
smoothing functions of either sign with integral one.
\end{proposition}
\begin{proof}
Composition and order were just verified. For clarity, the
exchange argument can first be applied to two independent
unconditioned Brownian motions started in increasing order,
with the common drift. For crossed terminal intervals their
first meeting occurs by the terminal time. Conditional on the
paths up to that stopping time, the two future increments
are exchangeable. Switching them gives the ordered terminal
event with the restriction of a meeting. The exponential
weight of the pair is unchanged by the sum identity above.
Integrate over terminal intervals, then take their lengths to
zero using the continuous version. This proves the inequality
simultaneously by first using countably many rational intervals.
Similarly the bridge conditioning formula gives composition
at fixed endpoints. To use it simultaneously, truncate the
intermediate integral and then use the Gaussian heat factors
and the uniform unit-square estimates below to obtain locally
uniform convergence of these integrals for each fixed pair
of durations. Spatial translations preserve the law, and
disjoint time intervals use disjoint noise in the white-time
case.

\step{Spatial locality and tails}
For unit duration the bounds in Lemma~\ref{cellsp} give all
moments of the supremum of $|\log Z|$ on unit squares of
endpoints, uniformly in their locations. The same proof works
for any fixed duration and for the Gaussian integral restricted
to any deterministic set. In particular on the square of
radius $2L_i$, with probability $1-O_a(h_i^{-a})$ for every
$a$, we have $|\log Z|\le h_i/4$ uniformly, by the union
bound over $O((1+L_i)^2)$ squares. For either aggregate in
\eqref{kwindow} use the heat kernel integral over the line
for an upper bound and over a unit interval near the fixed
point for a lower bound. For \eqref{kpositive} the integral
over the two endpoints costs at most an additional $O(\log h_i)$
in log mass. This proves ($\mathrm T_0$).

For an interval of length at most $C R$, discard the noise
outside its spatial enlargement by $R/3$. At fixed endpoints
inside the interval the full and restricted bridge integrands
agree unless the centered bridge deviates by more than $R/4$
for large $R$. The probability of such a deviation is
$O_a(R^{-a})$ for every $a$, by the Brownian maximal inequality
applied to the representation as Brownian motion minus its
linear interpolation. The $L^q$ difference of the two partition
functions $Z$ at these endpoints has the same decay for each
$q<\infty$, by the deterministic variance bound and integration
over the bridge. For the logarithms use the inverse moments
and H\"older. For uniformity, on each unit square the $L^q$
norm of the oscillation to mesh $2^{-j}$ is bounded by
$C_q 2^{-j(1-2/q)}$ for $q>2$ by summing the dyadic estimates
of Lemma~\ref{cellsp}. Given $k$, take $2^j$ between
$R^{4k+8}$ and twice that, then sum over the polynomial mesh
and unit squares. This gives the error in (I) by Markov's
inequality. To obtain independent full copies, retain the
noise in the disjoint enlargements and fill each exterior
independently.

\step{The rate comparison}
For duration $n$ the squared norm of $H_\pi$ is at most $C n$
for $n\ge1$. In the second formula use the bounded time support
and the triangle inequality at each noise time before integrating
its square. The Gaussian moment bound, heat factor and Markov's
inequality give a fixed linear upper bound in probability with
failure tending to zero. The corresponding lower bound at each
velocity follows from Jensen's inequality and the same variance
estimate. For unit time the Jensen lower bound can be made
arbitrarily large on any fixed compact set of endpoint pairs.
Indeed, for a sufficiently large square $D$ the scalar product
of $\mathbf E_{\rm br}H_\pi$ with $\ind_D$ is at least
$\sigma/2$ simultaneously on that compact. This follows by
the mass normalization, bounded $L^1$ norm for each path,
compact support of the smoothing and the centered bridge tail.
Split off the common Gaussian in the direction $\ind_D$.
The remainder of the lower bound is continuous on the compact,
by the same dyadic argument, and is independent of that
Gaussian. Its infimum is bounded below with positive probability.
This proves $b_1(v)=+\infty$ and verifies (N) for white time.

\step{Detecting dependence}
It suffices to compute the covariance of two normalized partition
functions $Z$ on unit intervals. Write $H_1,H_2$ for the noise
integrands of independent bridges at the prescribed endpoints.
The covariance is
\begin{equation}\label{gausscov}
 \mathbf E_{\rm br}\left[
   e^{\beta^2(\|H_1\|_2^2+\|H_2\|_2^2)/2}
           (e^{\beta^2\langle H_1,H_2\rangle}-1)\right].
\end{equation}
For space-time convolution put
\[
 C(t,x)=\sigma^2\int\psi(u,z)\psi(u+t,z+x)\dd u\dd z.
\]
Take the first chord on $[-1,0]$ from $d-V$ to $d$, and
the next on $[0,1]$ from zero to $V$. Fix $d$ above the
spatial support radius of $C$. Write $B_1,B_2$ for the
centered bridges, pinned at both ends of $[0,1]$.
The cross term is
\begin{equation*}
 \int_{[0,1]^2} C\big(-r-s,d-V(r+s)+B_1(1-r)-B_2(s)\big)
       \dd r\dd s\,.
\end{equation*}
Multiply by $V^2$ and change variables to $Vr,Vs$. By continuity
at the pins the result converges almost surely and in every
finite moment to
\[
 \int_0^\infty t C(0,d-t)\dd t
  = d\int_\R C(0,x)\dd x
  = d\sigma^2\int\left(\int\psi(u,z)\dd z\right)^2\dd u>0 .
\]
Indeed $C(0,\cdot)$ is even and the rescaled domain of a nonzero
integrand lies in a triangle with side bounded by a constant plus
the two bridge suprema. Similarly the self terms tend to zero,
since off the time diagonal their covariance integrands tend to
zero. All original norms are bounded deterministically. Thus
$V^2$ times \eqref{gausscov} tends to $\beta^2$ times the
displayed positive number. This proves dependence even for
signed smoothing.

For white time on one interval put
$C_0(x)=\sigma^2\int\rho(z)\rho(z+x)\dd z$.
Use a pair of chords whose initial difference $d$ is larger
than the support radius of $C_0$ and whose final difference
is $-V$. Now the cross term is
\[
 \int_0^1 C_0\big(d-(V+d)t+B_1(t)-B_2(t)\big)\dd t.
\]
Multiplying by $V+d$ and proceeding as before gives the
positive limit $\int C_0=\sigma^2$. Both self terms are
constant. This proves the assertion about rows.
\end{proof}

\subsection{Exactly what the Gaussian draft gives}

\noindent\textbf{Conditional on \citet{SP}.}
Let $V(p)$ be the asymptotic rate from initial height $px$, observed
at station zero. GU2 gives the rate. Assume at the chosen $p$
\begin{equation}\label{expansion}
   V(p+u)=V(p)+c_1u+\kappa u^2/2+o(u^2),\qquad
                    0<|\kappa|<\infty .
\end{equation}
Use velocity $-c_1$, reverse height if $\kappa<0$ and take
$H^3=|\kappa|\mathsf A^2/2$, $A^2=2|\kappa|H$ with positive
roots. Here $\mathsf A$ is the limiting variance per unit length of
the stationary height increments in that draft.
\begin{enumerate}
\item NPS17 (source label \texttt{nps4:seventeen}, line 403490)
gives $\mathsf A\in(0,\infty)$ and the fixed-unit conclusions for
every convex or concave $C^3$ flux with bounded second and third
derivatives in either smoothing, subject to \eqref{expansion}.
GV52c (line 157760) gives the expansion at almost every label for
each nonaffine such flux. Strong convexity on compact intervals
does not by itself give the expansion at a prescribed label.
\item For quadratics, UQK1 (line 332428) gives the actual log kernel
in four arguments. Subtract $p(y-x)+(t-s)V(p)$ in physical
coordinates. For white time no extra expansion test is needed.
Indeed in
$F(q)=\lambda q^2/2+\alpha q+\gamma$ subtract $px$ and
$t(\lambda p^2/2+\alpha p)$ from the affine-start solution.
This changes the drift by $\lambda p$. Removing it by spatial
translation at that velocity preserves the white-time noise law,
by the covariance of the Gaussian integral. Spatial stationarity
from the constant initial profile then gives
$V(p)=V(0)+\lambda p^2/2+\alpha p$. For the space-time convolution
such a shear need not preserve the law.
\item For other fluxes the conclusion concerns the evolution and
a common landscape recovered by narrow cones. Proposition~\ref{viscous}
explains the lack of an exact microscopic kernel of the stated form.
NPS18 (line 412855) also covers nonaffine fluxes of mixed curvature
with three bounded derivatives, under \eqref{expansion} and one of
the five smallness tests \texttt{rtg4:hyp}, \texttt{rtg4:budget},
\texttt{rtg4:finite}, \texttt{crp4:cond}, \texttt{ghc4:hyp} there.
The general mixed case remains open.
\end{enumerate}
The bounds of Lemma~\ref{cellsp} alone do not prove a positive
limiting spatial variance. The sign and the comparison of separated
prices in NPS17 are substantial additional steps.

The later source \citet[lines 340--992]{SP14} describes a sharper
variance error and additional signed curvature comparisons, including
PCR11, UVX9 and \texttt{mxc5:fixed}. At that revision the corresponding
chapters are external inputs missing from the checkout. In particular
we do not use its guide as a proof of those extensions. Its abstract
also keeps general changes of curvature open.
