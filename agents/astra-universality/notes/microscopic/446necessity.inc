
\section{A necessary fifth moment}\label{sec:necessity}

\begin{theorem}\label{fifthneed}
For independent identically distributed real vertex rewards on the directed lattice, use maxima or logarithmic sums and pay on arrival or on departure. If at one interior velocity \eqref{fieldresult} holds locally uniformly in law with any finite affine centering and positive fixed units, then
\begin{equation}\label{fifth}
               \E(\eta^+)^5<\infty\,,\qquad
               x^5\PP(\eta<-x)\longrightarrow0\,.
\end{equation}
At a nonsaturated interior velocity of a nonconstant law, the plane must be tangent and, in the notation of the opening theorem,
\begin{equation}\label{curvneed}
                              -f''(v)=2H/A^2\,.
\end{equation}
\end{theorem}

\step{The threshold five}
The Flory prediction for the favorable tail and the exponents
below five is discussed by
\citet[Section II, (6)--(7) and Table I]{GLBR}, who trace
the argument to Zhang (1990) and Krug (1991).
See also \citet[Section 3, (7)]{BBP}. Their favorable events
are deep energy minima, corresponding to large positive
rewards here. The project simulations
\citep[Sections 1--3 and 5]{Num} support the predicted
exponents for $2<\alpha<5$. For rewards above the fluctuation
scale they also compare the clipping gain with a quantity
that vanishes exactly when $u^5\PP(\eta>u)\to0$.

Only the first step of the necessity proof shares this
single-scale mechanism. It detects large rewards directly
through continuity of the field. For the full moment we
bound the sum over disjoint ranges of smaller rewards
using the change in two passage values when two neighboring
rewards vary. This distinguishes, for example,
$u^{-5}/\log u$ from $u^{-5}/\log^2 u$ on the favorable
side. We do not prove the predicted exponents below five.

We prove the theorem over the following sections. In fact for the first assertion we use only the order of the fluctuations, the one-point upper support of the limit and the second estimate in \eqref{fifth}, together with $x^5\PP(\eta>x)\to0$. The extra summation on the positive side is essential. We use the two-site integral and the descent towards a first meeting from \citet[Sections \texttt{sec:price} and \texttt{sec:r4-sparse}]{YV}, and the method of counting disjoint pairs in \citet[Section \texttt{tails:pairs}]{U}. For the earlier arguments of Kwak and Zong see also the credits in \citet[Section \texttt{tails:pairs}]{U}. The proof below gives the estimates for both aggregations. The logarithmic sum requires control of an additional area swept out during a row update, as well as a way of following a cancellation of two positive masses. We include the argument for maxima throughout so that ties need no additional hypothesis.

\subsection{What uniform convergence implies}

Write the centering as in \eqref{basicK}, for now with any constant in place of $P(m)$. Fix one start and use arrival rewards. Test arrivals a time between $t$ and $2t$ later with moving position within $t^{2/3}$ of the start, allowing also the parents of every such arrival. All are reachable for large $t$. The recursion expresses the reward at each tested arrival as the centered score minus the aggregate at its two parents with corrections bounded by a constant. The largest absolute reward there divided by $t^{1/3}$ tends to zero in probability by the modulus of continuity of the interpolated fields. Use the reversed problem for departures. There are at least $c t^{5/3}$ independent trials, so
\begin{equation}\label{weakfive}
                          x^5\PP(|\eta|>x)=o(1)\,.
\end{equation}
For bounded positive parts this proves the tail assertion. For the curvature assertion in that case apply Corollary~\ref{poweriff} and the homogeneous limit in the units \eqref{mult}. Indeed, the two centerings must agree by tightness first at $y=x$ and then at $y=x+1$. The two height units agree by unbounded upper support of the limit at $x=y$ (references below), and then the two spatial units by the parabolic shift of \citet[Lemma 10.2]{DOV}. In the remainder we may therefore suppose the upper support unbounded.

Now the shape argument in Section~\ref{sec:powerlaw} applies, including the exclusion of axial contacts. In particular at the tested velocity $v$ the plane agrees with $f(v)$ by tightness. To see that the label is supporting, fix the same slope in the plane and take nearest integers to $vt\pm t^{2/3}$. If $-m$ is outside the interval of supporting slopes at $v$, on one of the two sides the centered mean shape is negative of order at least $t^{2/3}$. This by itself would not rule out tightness. We first give the required mean control.



\step{A height for the fifth power}
We record the estimates in a form valid without any field convergence assumption. Suppose \eqref{weakfive} and a fixed nonconstant law with unbounded positive support. Work with the true pressure at all labels in fixed compact intervals with a small enlargement. Write
\begin{align}
 L(h)&=\min\left\{1,\left(h^{-1/10}
          +\sup_{x\ge h^{1/4}} x^5\PP(|\eta|>x)\right)^{1/8}\right\},\nonumber\\
 \sigma_t&=\sup_{1\le h\le t}h^{1/3}L(h),\qquad
 S_t=\sigma_t+\max_{1\le h\le t} b_h.\label{fiveheight}
\end{align}
Use real $h$ in the supremum. Then $t^{.32}\le\sigma_t=o(t^{1/3})$ and $\sigma_T\le(T/t)^{1/3}\sigma_t$ for $T\ge t$ since $L$ is nonincreasing. We have \eqref{lowpower}, \eqref{wwfirst}, \eqref{widthtrue}, \eqref{centerwidth}, \eqref{ratios}, \eqref{volume}, \eqref{grow}, and \eqref{charge} with the tail replaced by
\begin{equation}\label{fifthcharge}
                 C e^{-cu}+o_t(1) u^{-3}\qquad (u\ge1)\,.
\end{equation}
Indeed \eqref{lowpower} and \eqref{wwfirst} use just a moment $p>4$ and $t S_t^{-p}=o(1)$. In Proposition~\ref{powerstrip}, with $w=w_t$, $t w/S_t^5\le C L(t)^{-3}$. Take $B=L(t)^{1/2}S_t$, which is at least $t^{1/4}$ and satisfies
\[
             t w B^{-5}\sup_{x\ge B}x^5\PP(\eta>x)
                         \le C L(t)^{5/2}=o(1)
\]
at large $t$. The count proving \eqref{walkpower} uses the fifth power itself and gives $o(1)J^{-3}$. Thus all arguments in the proposition apply, with diameter bonus coefficient $L(t)^{1/4}$ in the last iteration. The scale summand in the proof of \eqref{grow} is still negligible in a sequence of nearly linear growth, by the displayed dilation bound on $\sigma_t$. The test \eqref{sat} is automatic. In particular this use of \eqref{fifthcharge} has no power error in the height as a prerequisite.

\step{Under the convergence hypothesis}
At \emph{any} supporting label of $v$, the score at the nearest integer to $vt$ is tight in units $t^{1/3}$. Thus the proof of \eqref{twoneed} gives $S_t\le C t^{1/3}$. In particular the free upper bound of Lemma~\ref{firstcosts} precludes any other plane having the required tightness on both sides. Indeed the difference of the two centered values at one of the shifted stations would be positive of order $t^{2/3}$ for the supporting label, forcing its free positive part to be that large with probability tending to one. Thus $m$ is the unique supporting label. From now on use the true pressure there.

At each shifted station the expected negative part is $O(t^{1/3})$ by \eqref{lowpower} and tightness. The calculations on the two sides as in the proof following \eqref{twoneed} give $q(z)\ge c z^2$ near zero. Also $w_t\ge c t^{2/3}$ by \eqref{centerwidth} and the mean shape bound at those stations. Consequently
\begin{align}
 S_t&\asymp t^{1/3}\,,\qquad W_t\asymp t^{2/3}\,,\nonumber\\
 c z^2&\le q(z)\le C z^2\,,\qquad
 c z^2\le\psi_m(v+z)\le C z^2\qquad(|z|\le c_0)\,.\label{weakquad}
\end{align}
The upper width bound is \eqref{wwfirst}. Use \eqref{oneq} with $t$ of order $|z|^{-3}$ for the upper bound on $q$, then convex duality for $\psi_m$. In taking either conjugate at small arguments it suffices to use the local bounds by convexity and the strict positive lower bound on either side of zero.



For prescribed rounded ends at velocity $v$ the probability of a centered score above $t^{1/3}$ is bounded below at all large durations. This follows from the unbounded upper support of the one-point landscape law \citep[Definitions 1.2 and 10.1 and Theorem 2.3]{DOV}, \citep[Theorems 1.1 and 1.3 at $\beta=2$]{RRV}. We will also use tightness at a bounded set of scaled displacements.

\subsection{Estimates at a quadratic contact}

For the next estimates we need only \eqref{weakfive}, unbounded upper support and the second line of \eqref{weakquad}, meaning the two-sided quadratic bounds on $q,\psi_m$ at the fixed interior velocity $v$. Call this a quadratic contact. This assumption is fulfilled in particular if $f$ has finite strictly negative second derivative at $v$, by taking $m=-f'(v)$ and using convex duality. We \emph{do not} assume the first line. The estimates will be used also in the direction from the fifth moment to field convergence.

Use \eqref{fiveheight} throughout. Extend $S_t$ by linear interpolation in time. Define
\begin{equation}\label{geomscale}
              w(t)=\sqrt{t S_t},\qquad
              a(t)=w(t)/t,\qquad
              \Gamma(t)=S_t^2/w(t) .
\end{equation}
Here $\Gamma(t)$ is a deterministic ratio, unrelated to the coefficient in Theorem~\ref{responsemain}. By the quadratic bounds and \eqref{widthtrue},
\[
          w_t\asymp W_t\asymp w(t),\qquad
          S_t\ge c t^{1/3},\qquad
          \Gamma(t)\ge c
\]
where the last two conclusions follow from \eqref{wwfirst}. Moving position on row $s$ is $x-vs$.

\begin{lemma}\label{anglefive}
Fix $D\ge1$. There are $C_D,c_D>0$ and $\gamma\in(0,1/2)$ such that the following hold for large $t$, $1\le J\le c_D/a(t)$. Put
\[
                         V(t,J)=S_t J^{2-\gamma}.
\]
At integer duration $d\asymp t$,
\begin{align}
 S_{m+z,d}\le C_D V(t,J),\quad
 W_{m+z,d}&\ge c'_D J^{-C_D} w(t)
                  &&(|z|\le D J a(t)),\label{smallangle}\\
 -d\psi_m(y)-C_D V(t,J)\le\E K_d(dy)&\le-d\psi_m(y)
                  &&(|y-v|\le D J a(t)).\label{meanangle}
\end{align}
The second assertion uses feasible lattice displacements. The duration ratio bounds are fixed in advance.
\end{lemma}
\begin{proof}
Choose $r\le t$ with $a(r)=C_* J a(t)$ where $C_*$ is large in terms of $D$ and the fixed duration ratio bounds. This is possible by interpolation, taking $c_D$ small so that $r$ is large. Use \eqref{grow} and monotonicity of $S$ to obtain
\[
                      c_D J^{-C}\le r/t\le C_D J^{-2}.
\]
At the scale $r$ use \eqref{movetilt} with $r q(z)\le C S_r$. Rounding any duration changes the scales by bounded factors. Consequently
\[
          S_{m+z,d}\le C_D (t/r)^{1-\eta}S_r
                              \le C_D S_t J^{2-2\eta}.
\]
For the width we need also a lower comparison at $r$. When $S_{m+z,r}< S_r$, the preferred stations for this label up to time $r$ lie within $C w(r)$ of the moving center. Indeed the new contact and the new sublevel of depth $S_r/r$ lie within $C a(r)$ of $v$ by the quadratic lower bound for $\psi_m$, using $|z|\le a(r)$. Apply \eqref{centerwidth} and \eqref{preferdisp}. Thus changing the scores on those pairs back costs at most $C(D/C_*) S_r$, with $C$ independent of $C_*\ge D$. It follows that $S_{m+z,r}\ge S_r/2$ on choosing $C_*$ large. The original sublevel is contained in the sublevel at a fixed multiple of the new depth since the deterministic change on this interval is $O(S_r/r)$. Use \eqref{dilate}, then \eqref{ratios} and the lower bound for $r/t$ to obtain \eqref{smallangle}.

For \eqref{meanangle} use the convexity argument of \eqref{dualg}. The conjugate of the linearly interpolated negative mean in moving space coordinates lies between $d q(z)-C_{D'} V(t,J)$ and $d q(z)$ on $|z|\le D' J a(t)$. Use a preferred station at the shifted label for the lower bound and the point mean inequality for the upper one. Take $0<\gamma<\min(1/2,2\eta)$. By the quadratic bounds, on choosing $D'$ sufficiently large in terms of $D$ and then $J$ large, both endpoints of this interval give strictly negative values in the reverse conjugate for the arguments considered, whereas zero gives a nonnegative value. Concavity in the dual variable therefore proves the claim. Bounded $J$ follow by increasing to a fixed larger $J$. We decrease $c_D$ for the enlarged tilt interval throughout.
\end{proof}

We will often use a supporting slope $p$ of $\psi_m$ at $y$ in \eqref{meanangle}. It satisfies $|p|\le C_D J a(t)$ by convexity and the quadratic bounds. After centering at $m+p$ the mean negative part is at most $C_D V(t,J)$ by \eqref{smallangle}, \eqref{meanangle} and Lemma~\ref{firstcosts}.

\subsection{The curvature forced by the limit}

Here is a differentiability observation that will also be useful without the convergence hypothesis.

\begin{lemma}\label{fiveC}
Under \eqref{weakfive}, for a nonconstant law, $f$ is continuously differentiable on the nonsaturated interior.
\end{lemma}
\begin{proof}
If two different labels support the same velocity, their midpoint label satisfies \eqref{sat} in the maximum case by Section~\ref{sec:floor}. At this label $\psi_m(y)\ge c|y-v|$ by testing both supports. Use $t^{3/10}$ as the artificial summand of $S_t$. Equation \eqref{lowpower} with $p=9/2$ gives an expected loss at most $C S_t$ at both ends of $I_t$. The point mean bound thus gives $w_t\le C S_t$. In particular \eqref{pastloss} holds with $r=5$ and $B=t^{-.01} S_t$ since $t w_t B^{-5}\le C t^{1.05}S_t^{-4}$. This is the only use of the strict inequality involving $r$ in the proof of Proposition~\ref{powerstrip}. We have all its conclusions at this label. In particular $W_t\asymp S_t$ and \eqref{volume} gives $S_t\ge c t^{1/3}$.

Take the profiles of Section~\ref{sec:profiles} on the dyadic indices $[k,6k]$, $k\to\infty$. The artificial summand is negligible. The second slope vanishes almost surely since $W_t/S_t$ stays between constants. The first slope has mean at least $1/5$, in the limit by the height lower bound at $6k$, the linear upper bound at $k$, and telescoping. This contradicts the positivity of the second slope at a recurrent profile with positive first slope in that section. This part of the proof needs only a single label, with the changes in Lemma~\ref{powermark} for the positive trial and second moments. Uniqueness of supports gives differentiability and continuity of the derivative by concavity.
\end{proof}

Returning to the assumption of field convergence, to prove \eqref{curvneed}, put $l=d^{1/3}$. For fixed $J\ge1$ take an end at the nearest integer to $(v\pm J/l)d$. Then $K_d/l$ converges to a variable of law $H(\DL(0,0;0,1)-J^2/A^2)$ by \citet[Lemma 10.2]{DOV}. Its mean converges too by \eqref{fifthcharge} and \eqref{lowpower}, the latter using tightness first at this fixed $J$. Thus \eqref{meanangle} with $a(d)\asymp 1/l$ by \eqref{weakquad}, and bounded supporting slopes, give
\[
 \limsup_{d\to\infty}
 \left|\frac{\psi_m(v\pm J/l)}{(J/l)^2}-\frac H{A^2}\right|
          \le C J^{-\gamma}\,.
\]
Here $\E|\DL(0,0;0,1)|<\infty$ by \citet[Corollary 10.7]{DOV}. For each $J$ this controls the limsup over \emph{all} arguments decreasing to zero on the same side by rounding $(J/|z|)^3$ to $d$ and using \eqref{weakquad} and convexity. Let $J\to\infty$. Squeeze the derivative at $v+z$ between secants to $v+(1\pm\rho)z$ for fixed $0<\rho<1$, and then let $\rho\downarrow0$. Lemma~\ref{fiveC} gives the ordinary second derivative as claimed.

