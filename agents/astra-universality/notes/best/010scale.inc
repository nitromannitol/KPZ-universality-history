
\section{Height estimates before the row comparison}\label{bscale}

We use the notation of the companion papers
M \citep{M}, P \citep{P}, L \citep{L}, Q \citep{Q},
N \citep{N} and F \citep{F}. Our purpose is to
prove the assertion of F, Theorem~1 with no moment on
either individual loss. We give the proofs of the new
estimates and specify the parts used from the earlier
papers, including changes of convention. For the
physical prediction of the threshold see
\citet[Section II, (6)--(7) and Table I]{GLBR}.
N, Theorem~1 derives the positive fifth moment by summing
over many sizes below the fluctuation scale. Only its
weak tail estimate uses the single-scale mechanism of
that prediction.

We work with rewards on departure. For arrivals rotate
both axes and use the reversal of $\DL$ as in M,
Section~66. The rates exist with rounded displacements
by C, Theorem~13 and L and Q. For bounded positive parts
the theorem follows from L, Theorem~1. In the rest of
the paper
\[
 V=\max(0,\eta_0,\eta_1)
\]
is unbounded. Thus $s(v)=\infty$ at every interior
speed as in F, Section~1. We first use only the weak
condition $u^5\PP(X>u)\to0$. In particular both best
losses have this tail.

Use price $m$ and pay $\eta_i+mi-P(m)$ for a centered
score $K$, where $P(m)=\sup_y(f(y)+my)$. Write
\[
 q(z)=P(m+z)-P(m)-vz,\qquad
                   \psi(y)=P(m)-my-f(y).
\]
At a quadratic contact we have, for some $c_0,C_0>0$,
\begin{equation}\label{bq}
  c_0 z^2\le \min(q(z),\psi(v+z))
         \le\max(q(z),\psi(v+z))\le C_0 z^2
                          \qquad(|z|\le c_0).
\end{equation}
In particular this holds for $m=-f'(v)$ under the
derivative condition by convexity and duality.

Use Q, (3.1), at $r=5$. Thus the preferred loss $b_t$
minimizes the expected negative part of the centered
score at displacement $y$ in the prescribed compact
interior interval, \emph{after} replacing the uncentered
score from below by $-C_* t$. Denote the replaced
centered score by $\widehat K$. The probability hull has
width $w_t$, and $W_t$ is $t$ times the length of the
sublevel of $\psi$ at depth $S_t/t$. Use
\begin{align}
 L(h)&=\min\left\{1,
 \big(h^{-.001}+\sup_{x\ge h^{1/4}}x^5\PP(X>x)\big)^{1/8}\right\},
 \notag\\
 \sigma_t&=\sup_{1\le h\le t}h^{1/3}L(h),\qquad
                  S_t=\sigma_t+\max_{d\le t} b_d .
                                                        \label{bheight}
\end{align}
Interpolate in time at integer lengths. Put
$w(t)=\sqrt{t S_t}$, $a(t)=w(t)/t$. Use $S_{m,t}$
when showing the label. We keep the payment convention
also on every subinterval $[s,t)$.

\begin{lemma}\label{bbasic}
\proved At labels in a compact interval, the conclusions
of Q, Proposition~4.1 hold with M, (51.5) in the upper
estimate. At a quadratic contact,
\begin{align}
       w(t)\asymp w_t\asymp W_t,\qquad
                 S_t\ge c t^{1/3},\qquad
       c(T/t)^{1/5}\le S_T/S_t\le C(T/t)^{1-\eta}
                                  \quad(T\ge t\ge1)       \label{bratios}
\end{align}
for some $\eta>0$. M, (51.8)--(51.9) hold, with
$\widehat K$ in the mean and error $C t^{-3/2}$ on
the upper side. Both assertions of M, Lemma~51.4 hold
with the replacement for the moment estimate alone.
\end{lemma}
\begin{proof}
In Q, Section~3 the lower tail (3.6) works throughout
for $s\ge c t^{.332}$. Indeed for $b=\min(t,su^{1-\epsilon})$
and $us=O(t)$ we have $t\le b^{3.02}$ at all large
$t$, and the powers
\[
        2-.332\cdot 7.88,\qquad -.332\cdot 2.925,\qquad
                         1-.332\cdot 3.85
\]
are strictly negative. The decay in $u$ is at least
$u^{-2.8}$. Thus Q, Lemma~3.1 holds since $\sigma_t\ge
t^{.3332}$ and its growth under dilation by $b\ge1$
is at most $b^{1/3}$. The estimate for consecutive times
there uses only this last bound and the lower power.
In particular $w_t\le C S_t^2$. In Q, Section~4 choose
the restoration level $B=L(t)^{1/2}S_t$. As in F,
Proposition~1.2, $B\ge t^{1/4}$ for large $t$, and
\[
 t w_t B^{-5}\sup_{x\ge B} x^5\PP(V>x)\le C L(t)^{5/2}.
\]
This gives the vanishing coefficient for the walk
estimate Q, (4.2), at exponent five. Use diameter bonus
$L(t)^{1/4}$ in the last iteration there. The added term
is negligible in the middle of a sequence of near-linear
growth by its dilation bound. These are the only uses of
the strict power bound on gains and of the choice of
artificial term in that argument. In the free moment
calculation $t^{5/2-15/8}\le S_t^{5/2}$ as required.
This proves the compact-label conclusions.

At \eqref{bq} we have $W_t\asymp w(t)$ by convexity,
giving $S_t\ge c t^{1/3}$ by the width bound. Use
M, Lemma~51.2, with the following details on means.
The same preferred stations are available under changes
of label since the replacement and minimization interval
are fixed on a common enlargement. For the duality step
take the linearly interpolated negative mean with floor
$-d^{1000}$ on individual payments at duration $d$,
centered by the original plane. It is convex on the
displacement interval by planarity and translation.
Q, (3.4) approximates the replaced means to $O(d^{-4})$
there. Its conjugate in moving displacements thus lies
between $d q(z)-C S_{m+z,d}$ and
$d q(z)+C d^{-3/2}$ by the preferred trial and
Q, (3.3). Apply the endpoint test in M, Lemma~51.2,
exactly as in N, Section~3.1. This proves the assertions
on changes of label and the mean.


To obtain the lower growth exponent and the two
window estimates follow M, Lemma~51.4 at record
times of $S_t/t^{1/10}$. At the preceding records
of exponent $1/20$ one has the same negligible
$\sigma_t$ since $\sigma_t=o(t^{1/3})$. For the
positive trial and for summing the links to all
stations use Q, Proposition~4.2 from the beginning
of its proof through the verification of the
three crossing estimates. We spell out the powers.
In the trial at height a fixed small multiple of
$S_t$, Q, (3.6) gives the needed uniform integrability
at each multiple, with the iterated limit as there.
The upper correction in that proof now vanishes as
$t\to\infty$. Repeating the trial for one specified
pair uses the preceding mean comparison on the last
link, with failure of the point replacement test of
order $O(t^{-5})$. This proves the one-pair high test.

Use Q's outer chains with the first link of length
between $\log^2 t$ and $2\log^2 t$. In the notation
of that proof take $0<\rho<.001$. The error
$C\log t\,\{t^2(S_t t^{-\rho})^{-7.88}
+t(S_t t^{-\rho})^{-3.925}\}$ tends to zero.
For the $2+\nu$ moment, these errors carry a factor
at most $C z^{-2.8}$ for multiplier $z\ge1$ by
(3.6) there. For allowed losses above a large
multiple of the link duration use (3.2) there with
the fifth power, costing
$C t\log t\,(S_t t^{-\rho})^{-5}z^{-5}$ in addition
to an error smaller than every power of $1/t$.
Integrate only up to $C t/S_t$ for the replaced
whole chords. This proves the window moment with
$2+\nu=5/2$ using also the upper estimate just proved.
The simultaneous positive test uses the true scores,
by connecting with a high middle third as in Q.
The projection and crossing estimates there apply
with the vanishing correction and diameter bonus
above. Thus the record inequality and the last-record
argument of M, Lemma~51.4 give \eqref{bratios}
and both window tests at all lengths.
\end{proof}

\begin{lemma}\label{bholder}
\proved For unbounded $V$ with $u^5\PP(X>u)\to0$,
$f'$ exists and is locally H\"older on $(0,1)$.
\end{lemma}
\begin{proof}
We give the quantitative version of the argument of
M, Lemma~51.3. Suppose on a compact interior interval
two supporting labels, in the sign convention of $P$,
differ by at least $e\in(0,1/2)$ but the speeds
differ by at most $e^p$, with $p\to\infty$ and
$e\to0$. This covers two supports at one speed.
Take the midpoint label. The supporting lines and
boundedness of the labels give
\[
                   \psi(y)\ge (e/2)|y-v_1|-C e^p
\]
with $v_1$ either speed. Use $\sigma_t=t^{.332}$
temporarily. For $e^{-10000}\le t\le e^{-p/2}$
we have
\[
                 w_t\le C S_t/e,\qquad W_t\le C S_t/e .
\]
For the first inequality apply Q, (3.6) as verified
above at both ends of the probability hull and use
Q, (3.3). This step precedes the upper estimate at
the original rewards. The second inequality follows
directly from the displayed support bound.

With $B=t^{-.01}S_t$ we therefore have
$t w_t B^{-5}\le C t^{1.05}S_t^{-4}/e=o(1)$.
The proof of Lemma~\ref{bbasic} up to the compact-label
conclusions now applies on this range. Here we give
the details about restricting the range. The ceiling
estimate and repetition, the variance bound and width
comparisons in Q, Proposition~4.1 are at the current
duration, using shorter preferred trials from
Q, Section~3, which apply everywhere. In particular
$t\le C W_t S_t^2$ gives $S_t\ge c(te)^{1/3}$.
The upper growth argument there holds on subintervals
of this range, with fixed dilations of their ends
included in the range. Indeed if no uniform power holds,
the proof of M, Proposition~8.1 chooses increasingly
long intervals of nearly linear growth by its equal
division estimate, and takes the central length before
using any fixed dilation. Every such dilation is in
the range. The earlier estimates used for dividing
the loss at a maximizing shorter duration are the
all-duration mean, replacement and preferred trial
estimates of Q, Section~3. In the row sum only the
central length needs the upper correction bound.
Equivalently one can first seek a fixed dilation with
a uniform strict decrease of $S_t/t$ on these intervals,
as in that proof, then iterate inside the range.
This gives the growth estimate needed for all fixed
dilations in the interior.

Choose dyadic indices $[k,6k]$ with
$\log(1/e)=o(k)$ and $6k\le (p/3)\log_2(1/e)$.
Here $\sigma_t=o(S_t)$ uniformly. Apply the profile
argument of M, Section~10, specifically the exclusion
of zero second slope at positive first slope. Its
probability inputs are verified by Q, Proposition~4.2,
first step, with the corrections just proved and
$B/S_t\to0$. All these inputs use only fixed
dilations in the iterated limits. The monotone
versions there can be taken over the interval, by
M, (5.5). But $c\le W_t/S_t\le C/e$, so the second
slope is zero almost surely by telescoping. The
mean first slope is at least $1/5$ by
$S_{2^{6k}}\ge c\,2^{2k}e^{1/3}$ and
$S_{2^k}\le C2^k$. This is the contradiction of
M, Lemma~51.3. It proves uniqueness and a power
modulus on the compact interval. Indeed failure of
every power modulus for the resulting continuous
derivative would give precisely the sequences used
above by compactness.
\end{proof}

\begin{remark}\label{bnec}
\proved If \eqref{bland} holds, N, Lemma~1.1 gives
the supporting label $-c$, \eqref{bq}, and the upper
bound $O(t^{1/3})$ for the height with artificial
term $t^{1/3}$, hence also for \eqref{bheight}.
Apply F, Remark~1.3 using the replaced means of
Lemma~\ref{bbasic}. The replacement probability is
$O(t^{-5})$ at each of the tested displacements and
the moment estimate gives convergence of these means.
The error $O(t^{-3/2})$ disappears after division
by $t^{1/3}$. Thus
$\psi(v+z)=(H/A^2)z^2+o(z^2)$, and
Lemma~\ref{bholder} permits the final secant argument
of F, Section~1. This proves the necessity assertion.
\end{remark}

