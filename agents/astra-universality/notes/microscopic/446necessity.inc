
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

We prove the theorem over the following sections. In fact for the first assertion we use only the order of the fluctuations, the one-point upper support of the limit and the second estimate in \eqref{fifth}, together with $x^5\PP(\eta>x)\to0$. The extra summation on the positive side is essential. We use the two-site integral and the descent towards a first meeting from \citet[Sections \texttt{sec:price} and \texttt{sec:r4-sparse}]{YV}, and the method of counting disjoint pairs in \citet[Section \texttt{tails:pairs}]{U}. For the earlier arguments of Kwak and Zong see also the credits in \citet[Section \texttt{tails:pairs}]{U}. The proof below gives the estimates for both aggregations. The logarithmic sum requires control of an additional area swept out during a row update, as well as a way of following a cancellation of two positive masses. We include the argument for maxima throughout so that ties need no additional hypothesis.

\subsection{What uniform convergence implies}

Write the centering as in \eqref{basicK}, for now with any constant in place of $P(m)$. Fix one start and use arrival rewards. Test arrivals a time between $t$ and $2t$ later with moving position within $t^{2/3}$ of the start, allowing also the parents of every such arrival. All are reachable for large $t$. The recursion expresses the reward at each tested arrival as the centered score minus the aggregate at its two parents with corrections bounded by a constant. The largest absolute reward there divided by $t^{1/3}$ tends to zero in probability by the modulus of continuity of the interpolated fields. Use the reversed problem for departures. There are at least $c t^{5/3}$ independent trials, so
\begin{equation}\label{weakfive}
                          x^5\PP(|\eta|>x)=o(1)\,.
\end{equation}
For bounded positive parts this proves the tail assertion. For the curvature assertion in that case apply Corollary~\ref{poweriff} and the homogeneous limit in the units \eqref{mult}. Indeed, the two centerings must agree by tightness first at $y=x$ and then at $y=x+1$. The two height units agree by unbounded upper support of the limit at $x=y$ (references below), and then the two spatial units by the parabolic shift of \citet[Lemma 10.2]{DOV}. In the remainder we may therefore suppose the upper support unbounded.

Now the shape argument in Section~\ref{sec:powerlaw} applies, including the exclusion of axial contacts. In particular at the tested velocity $v$ the plane agrees with $f(v)$ by tightness. To see that the label is supporting, fix the same slope in the plane and take nearest integers to $vt\pm t^{2/3}$. If $-m$ is outside the interval of supporting slopes at $v$, on one of the two sides the centered mean shape is negative of order at least $t^{2/3}$. This by itself would not rule out tightness. We first give the required mean control.


At all labels on fixed compact intervals with a small enlargement use $S_t=t^{1/3}+\max_{l\le t} b_l$ with the \emph{true} pressure. We have \eqref{lowpower}, \eqref{wwfirst}, \eqref{widthtrue}, \eqref{centerwidth}, \eqref{ratios}, \eqref{grow}, and \eqref{charge} with the tail replaced by
\begin{equation}\label{fifthcharge}
                 C e^{-cu}+o_t(1) u^{-3}\qquad (u\ge1)\,.
\end{equation}
Indeed \eqref{lowpower} and \eqref{wwfirst} use just a moment $p>4$ and $t S_t^{-p}=o(1)$. In the proof of Proposition~\ref{powerstrip}, with $w=w_t$ we have $t w\le C S_t^5$. Take $B=\delta_t S_t$ with $\delta_t\downarrow0$ so slowly that
\[
                t w B^{-5}\sup_{x\ge B} x^5\PP(\eta>x)=o(1)\,.
\]
The count proving \eqref{walkpower} uses the fifth power itself and gives $o(1)J^{-3}$. Thus all arguments in that proposition apply with diameter bonus coefficient $\sqrt{\delta_t}$ in the last iteration. The test \eqref{sat} is automatic.

At \emph{any} supporting label of $v$, the score at the nearest integer to $vt$ is tight in units $t^{1/3}$. Thus the proof of \eqref{twoneed} gives $S_t\le C t^{1/3}$. In particular the free upper bound of Lemma~\ref{firstcosts} precludes any other plane having the required tightness on both sides. Indeed the difference of the two centered values at one of the shifted stations would be positive of order $t^{2/3}$ for the supporting label, forcing its free positive part to be that large with probability tending to one. Thus $m$ is the unique supporting label. From now on use the true pressure there.

At each shifted station the expected negative part is $O(t^{1/3})$ by \eqref{lowpower} and tightness. The calculations on the two sides as in the proof following \eqref{twoneed} give $q(z)\ge c z^2$ near zero. Also $w_t\ge c t^{2/3}$ by \eqref{centerwidth} and the mean shape bound at those stations. Consequently
\begin{align}
 S_t&\asymp t^{1/3}\,,\qquad W_t\asymp t^{2/3}\,,\nonumber\\
 c z^2&\le q(z)\le C z^2\,,\qquad
 c z^2\le\psi_m(v+z)\le C z^2\qquad(|z|\le c_0)\,.\label{weakquad}
\end{align}
The upper width bound is \eqref{wwfirst}. Use \eqref{oneq} with $t$ of order $|z|^{-3}$ for the upper bound on $q$, then convex duality for $\psi_m$. In taking either conjugate at small arguments it suffices to use the local bounds by convexity and the strict positive lower bound on either side of zero.



For prescribed rounded ends at velocity $v$ the probability of a centered score above $t^{1/3}$ is bounded below at all large durations. This follows from the unbounded upper support of the one-point landscape law \citep[Definitions 1.2 and 10.1 and Theorem 2.3]{DOV}, \citep[Theorems 1.1 and 1.3 at $\beta=2$]{RRV}. We will also use tightness at a bounded set of scaled displacements.

\subsection{Two elementary consequences for a chord}

Use moving position $x-vs$ on row $s$, and real scale $l\ge1$. Round time lengths of order $l^3$ to integers. For a fixed $D$ and $1\le J\le c_D l$, put
\[
                        V(l,J)=l J^{2-\gamma}
\]
with fixed $0<\gamma<\min(1/2,3\eta)$, using $\eta$ from \eqref{grow} as an exponent only. At duration $d\asymp l^3$,
\begin{align}
 S_{m+z,d}&\le C_D V(l,J)\,,&
 W_{m+z,d}&\ge c'_D(l/J)^2\qquad (|z|\le D J/l)\,.\label{smallangle}
\end{align}
By taking $c_D$ small we may use \eqref{weakquad} at all the indicated arguments. Use \eqref{movetilt} from scale $\lfloor(l/J)^3\rfloor$, whose proof uses just \eqref{grow}, \eqref{centerwidth} and \eqref{ratios}. Decrease that scale by a fixed factor if necessary. At the smaller scale the width is bounded below in the displayed units by \eqref{weakquad} since the entire interval $v+[-J/l,J/l]$ is within a constant times the new sublevel depth. Apply \eqref{dilate} and then \eqref{ratios}. Bounded $l$ at fixed $D$ can always be covered by increasing constants, allowing $J=1$.

For a prescribed chord of velocity $y$ with $|y-v|\le D J/l$ we have
\begin{equation}\label{meanangle}
    -d\psi_m(y)-C_D V(l,J)\le \E K_d(dy)\le-d\psi_m(y)\,.
\end{equation}
Indeed use precisely the convexity argument for \eqref{dualg}. In physical units the conjugate of the interpolated negative mean, in moving position, is between $d q(z)-C_{D'} V(l,J)$ and $d q(z)$ on $|z|\le D' J/l$. The upper bound is the mean shape bound, the lower uses a preferred station at the indicated tilt. Choose $D'$ large compared with $D$ by \eqref{weakquad}. For $J$ sufficiently large in terms of $D,D'$, at both extreme arguments of this interval the expression in the reverse conjugate is then negative, whereas it is nonnegative at zero. This proves \eqref{meanangle} there. On a bounded range of $J$ use tightness on the corresponding compact set in \eqref{fieldresult} followed by \eqref{lowpower}. A supporting slope $p$ to $\psi_m$ at $y$ has $|p|\le C_D J/l$ by \eqref{weakquad}. So after adding $p$ to the label the expected negative part is at most $C_D V(l,J)$ by \eqref{smallangle}, \eqref{meanangle} and Lemma~\ref{firstcosts}. All these statements hold when the constants implicit in $d\asymp l^3$ are fixed in advance.


\subsection{The curvature forced by the limit}

Here is a differentiability observation that will also be useful without the convergence hypothesis.

\begin{lemma}\label{fiveC}
Under \eqref{weakfive}, for a nonconstant law, $f$ is continuously differentiable on the nonsaturated interior.
\end{lemma}
\begin{proof}
If two different labels support the same velocity, their midpoint label satisfies \eqref{sat} in the maximum case by Section~\ref{sec:floor}. At this label $\psi_m(y)\ge c|y-v|$ by testing both supports. Use $t^{3/10}$ as the artificial summand of $S_t$. Equation \eqref{lowpower} with $p=9/2$ gives an expected loss at most $C S_t$ at both ends of $I_t$. The point mean bound thus gives $w_t\le C S_t$. In particular \eqref{pastloss} holds with $r=5$ and $B=t^{-.01} S_t$ since $t w_t B^{-5}\le C t^{1.05}S_t^{-4}$. This is the only use of the strict inequality involving $r$ in the proof of Proposition~\ref{powerstrip}. We have all its conclusions at this label. In particular $W_t\asymp S_t$ and \eqref{volume} gives $S_t\ge c t^{1/3}$.

Take the profiles of Section~\ref{sec:profiles} on the dyadic indices $[k,6k]$, $k\to\infty$. The artificial summand is negligible. The second slope vanishes almost surely since $W_t/S_t$ stays between constants. The first slope has mean at least $1/5$, by the height lower bound at $6k$, the linear upper bound at $k$, and telescoping. This contradicts the positivity of the second slope at a recurrent profile with positive first slope in that section. This part of the proof needs only a single label, with the changes in Lemma~\ref{powermark} for the positive trial and second moments. Uniqueness of supports gives differentiability and continuity of the derivative by concavity.
\end{proof}

To prove \eqref{curvneed}, put $l=d^{1/3}$. For fixed $J\ge1$ take an end at the nearest integer to $(v\pm J/l)d$. Then $K_d/l$ converges to a variable of law $H(\DL(0,0;0,1)-J^2/A^2)$ by \citet[Lemma 10.2]{DOV}. Its mean converges too by \eqref{fifthcharge} and \eqref{lowpower}, the latter using tightness first at this fixed $J$. Thus \eqref{meanangle} and bounded supporting slopes give
\[
 \limsup_{d\to\infty}
 \left|\frac{\psi_m(v\pm J/l)}{(J/l)^2}-\frac H{A^2}\right|
          \le C J^{-\gamma}\,.
\]
Here $\E|\DL(0,0;0,1)|<\infty$ by \citet[Corollary 10.7]{DOV}. For each $J$ this controls the limsup over \emph{all} arguments decreasing to zero on the same side by rounding $(J/|z|)^3$ to $d$ and using \eqref{weakquad} and convexity. Let $J\to\infty$. Squeeze the derivative at $v+z$ between secants to $v+(1\pm\rho)z$ for fixed $0<\rho<1$, and then let $\rho\downarrow0$. Lemma~\ref{fiveC} gives the ordinary second derivative as claimed.


\subsection{Bypassing one site}

\begin{lemma}\label{onehole}
For the chord of \eqref{meanangle} take the open link (neither end paid), restricted to distance $C_D Jl^2$ of its chord, with an arbitrary \emph{prescribed} interior site forbidden. Suppose $l$ is large. The following lower estimates concern this link. They hold also without a forbidden site.
\begin{enumerate}
\item The score exceeds $-d\psi_m(y)-C_D V(l,J)$ with probability bounded below.
\item Let $B\ge C_D V(l,J)$. Use the floor $-B$. An upper clipping anywhere between $B$ and infinity is allowed, provided the probability of any upper change in the tube is small enough. The probability of a score below $-d\psi_m(y)-u B$ is at most $C_D e^{-c_D u}$.
\item With no floor and with the same proviso on upper clipping, the probability of a score below $-d\psi_m(y)-u V(l,J)$ is at most
\begin{equation}\label{oneholeloss}
       C e^{-c u^\epsilon}+C l^3(u^{1-\epsilon} V(l,J))^{-p}
                         \qquad (u\ge1)
\end{equation}
for $4<p<5$ and any $0<\epsilon<1/4$.
\end{enumerate}
\end{lemma}
\begin{proof}
First use unrestricted scores and the tilt $p_0$ supporting the shape loss at $y$. A disallowed site can be avoided by splitting at its time. There is an intervening station other than that site within distance two of the chord, reachable on both sides, since the displacement and its complement are positive integers. On either side the centered score at this tilt is at least $-C_D V(l,J)$ with probability arbitrarily close to one by increasing $C_D$. To check this for a part of length $d'\le d$, take $l'=(d')^{1/3}$ and $J'=1+J l'/l$ in \eqref{meanangle}, enlarging its fixed constants. The two slopes differ from $y$ by $O(1/d')$ for the respective $d'$, so the change in mean loss after centering at $p_0$ costs $O(1)$ by interior Lipschitz continuity. Use \eqref{smallangle} for the upper first moment in this centering and Markov's inequality. For bounded $d'$ use a fixed path. Unpaying the two outer ends costs at most a tight random variable.


To see confinement with high probability, bound all prefixes from the first end at the two tilts $p_0\pm J/l$, and all suffixes to the second at tilt $p_0$. The upper bounds are $C V(l,J)$ except for arbitrarily small probability by \eqref{smallangle} and \eqref{fifthcharge}. Use departure or arrival to split at a crossing site, omitting the prescribed outer ends. Changing the prefix tilt back, a moving excursion of size $D_1 J l^2$ costs at least $D_1 J^2 l-C_D J^2 l$ by \eqref{weakquad}. This allows the bounded difference between chord and moving coordinates and, for logarithmic sums, the logarithm of the polynomial number of splits. Take $D_1$ large. Thus even after forbidding the site there remains a trial of the required size in the tube. This proves item 1 and its persistence with the stated upper clipping.

At tilt $p_0$ we now have the success and the prefix and suffix bounds used in Lemma~\ref{powerlow}. Apply Lemma~\ref{lowergraph} to the restricted family. In its construction use prefixes on the graph with the site removed. They are finite on the vertices traversed by the family, and the floor gives the jump bound. This proves item 2. The argument for \eqref{lowpower} with floor $-C V(l,J) u^{1-\epsilon}$ proves item 3. The expectation change estimate there continues to hold under upper clipping since the absolute excess below the floor has the same mean and is still nonincreasing in the original reward. All open-end conventions change edge bounds by at most a constant in the deterministic terms.
\end{proof}

