\subsection*{A test at one frequency}

Here are the precise remaining estimates. The centered field $K^n$
uses $A=H=1$ in the display on page one with fixed $b,c$,
writing $b$ for the time coefficient there.
Either orientation of the entire field may be used, by the
symmetry $(x,s;y,t)\mapsto(-y,-t;-x,-s)$. These field estimates
are for sufficiency, so assume (E) throughout their verification.
Write $\mathrm i=\sqrt{-1}$.

\step{Size}
In any compact $C_1\subset\D$ and for every $\eta>0$, require
\begin{equation}\label{onemod}
 \lim_{\rho\downarrow0}\limsup_n
 \PP\left(\max_{\substack{p,p'\in C_1\ \mathrm{ordinary}\\
                         |p-p'|_\infty\le\rho}}
          |K^n(p)-K^n(p')|>\eta\right)=0 .
\end{equation}
Here $p,p'$ are grid pairs with both ends ordinary. Count
nonreal scores there as failures. For some $\lambda>0$, all
fixed $z\in\R$, $u\ge1$ and $m\ge1$ require
\begin{equation}\label{onesize}
       \limsup_n\PP\big\{|K^n_{0,1}(0,z)+\lambda z^2|>u\big\}
                            \le C_m u^{-m}.
\end{equation}
The constant is independent of $z$. The notation puts the times
in subscripts. We take an arbitrary deterministic rounding at
fixed arguments, and interpolate for limits.

\step{Cuts}
For fixed space-time arguments require the following inequalities
up to $o_{\PP}(1)$ in scaled scores,
\begin{equation}\label{atcuts}
\begin{split}
 K^n_{s,t}(x,y)&\ge K^n_{s,l}(x,z)+K^n_{l,t}(z,y),\qquad s<l<t,\\
 K^n_{s,t}(x,y)+K^n_{s,t}(x',y')&\ge
 K^n_{s,t}(x,y')+K^n_{s,t}(x',y),\qquad x\le x',\ y\le y'.
\end{split}
\end{equation}
Require finite lists in intervals separated by positive time
gaps to admit approximations with $o_{\PP}(1)$ error using cells
in arbitrarily small fixed time enlargements. Finally use the
following strip comparison, \citet[Section 2]{Apps}. In the moving
coordinates fix an end $y$ at time one, a radius $R\ge16$ and
finitely many starts $|x-y|\le\sqrt R$ at time zero. At
$a=y\pm R$ define
\[
 L^n(a)=\inf_{\substack{0\le t\le1\\|z-a|\le1}}
                 \{K^n_{-1,t}(a,z)+K^n_{t,2}(z,a)\}.
\]
There should be scores $K^n_R(x,y)$ determined inside
$|z-y|\le R+o(1)$ in moving coordinates, with
\begin{equation}\label{atsides}
\begin{split}
 K^n_{0,1}(x,y)&\le
 \max\left\{K^n_R(x,y),\
    \max_{a=y\pm R}
     \big(K^n_{0,2}(x,a)+K^n_{-1,1}(a,y)-L^n(a)\big)\right\},\\
 K^n_R(x,y)&\le K^n_{0,1}(x,y),\\
 K^n_R(x,y)&\le\sup_{|z-y|\le R+1}
                  \big(K^n_{0,l}(x,z)+K^n_{l,1}(z,y)\big)
                   \qquad(0<l<1).
\end{split}
\end{equation}
Again allow $o_{\PP}(1)$ errors and simultaneous grid rounding.
The strip scores can be taken from restricted paths, with
$-\infty$ for the empty family. For a path exiting at $(z,t)$
the two pieces can be extended to $(a,2)$ and back to $(a,-1)$.
Subtracting the two extensions proves the first bound. A choice
among polynomially many cuts costs $O(n^{-1/3}\log n)$ in a log
sum. It suffices in all three comparisons to use auxiliary
scores agreeing in probability with $K^n$ uniformly on the compact
sets involved. Replace a whole expression on the right of the first
line by one using the same auxiliary field throughout. The
disjoint-strip measurability still applies to the restricted scores.

\step{Prices}
Use two nonempty finite ordered groups of positions $x_j$,
every position on the left at most every position on the right.
Give them arbitrary real prices $p_j$. On the row
$Z(x)=K^n_{-L,0}(0,x)$, $L>0$, take the difference
\[
        \Delta_d=
        \max_{j\ {\rm left}}\{Z(x_j)+p_j\}
          -\max_{j\ {\rm right}}\{Z(x_j+d)+p_j\},
        \qquad d\ge0 .
\]
At nonreal entries one may put $\Delta_d=0$. Require for some
fixed $D>0$ and all such lists
\begin{equation}\label{lagmean}
 \lim_{d\downarrow0}\frac1d\limsup_{L\to\infty}\limsup_{n\to\infty}
  \left|\E\left[e^{\mathrm i\Delta_d}
                 -(1-Dd/2)e^{\mathrm i\Delta_0}\right]\right|=0 .
\end{equation}
This is a bounded test at \emph{one frequency}. It is enough
to take the real part since all prices can be shifted on one side.
The comparison is the infinitesimal effect of adding an independent
$N(0,Dd)$ price to the right group. No uniformity in the lists is
needed.

\begin{proof}[Proof of sufficiency in Theorem~\ref{thm:field}]
The endpoint argument gives a tight modulus on the full grid.
Every fixed grid pair is tight. Indeed by stationarity translate
its start to zero and use \eqref{onesize} with the actual rounded
duration as the size parameter. Rounding the prescribed end by
a bounded amount has vanishing effect by the modulus. The
duration ratios converge to the positive scaled duration.
Finite nets and the modulus give tightness on compact sets.
These arguments give the same limit on all the recorded types.

Take any subsequential field limit $K$. Its law is translation
invariant by the same rounding argument. Ordered differences and
superadditivity pass by \eqref{atcuts}. The approximation in time
and independence of the inputs give independence on intervals with positive gaps, hence
on intervals with disjoint interiors by continuity. For every
$p\ge1$ we have
\[
          \left\|K_{s,t}(x,y)+\lambda\frac{(y-x)^2}{t-s}\right\|_p
               \le C'_p(t-s)^{1/3}.
\]
Indeed use the open exceedance event in \eqref{onesize} on
passing to the limit, with the duration change just described,
and integrate the bound with $m>p$. No moment of the unscaled
scores is needed. This verifies condition 1 of
\citet[Theorem 1.1]{Apps}.

The comparison \eqref{atsides} is in the units of the duration,
so using $\lfloor hn\rfloor$ as size gives it at each fixed
duration $h>0$. Approximants from strips separated by $3R$ in
terminal position use disjoint cells for large $n$ by finite
range. Apply \citet[Proposition 2.1]{Apps}. To recall why, in
\eqref{atsides} the two long scores have total parabolic loss
at least $\lambda R^2/2$, against at most $\lambda R$ for the
score of interest. The lower bound on the two extensions, uniformly
in $t,z$, and the fluctuations about the parabolas on unit boxes
have moments of every order in the limit by
\citet[Lemma 1.2]{Apps}. Thus at cost $C_m R^{-m}$ in upper
limiting probability per terminal one may keep just the restricted
list, uniformly in mesh size. This gives composition by increasing
$R$, and spatial decorrelation by independent strip replacements
and passage to dense meshes. We have condition 2 there.

\step{A profile from the scores}
By \citet[Proposition 2.2]{Apps}, as $L\to\infty$,
\[
 K_{-L,0}(0,x)-K_{-L,0}(0,0)\ \longrightarrow\ X(x)
\]
in mean for the compact uniform norm. The continuous $X$ is
pinned at zero, has stationary mean-zero increments, and is
invariant after evolving from an independent copy and repinning.
The proof bounds increments from all competing earlier starts by
the increments from two extremal starts at a common cut. The
mean gap is bounded by $C L^{-1/6}$ on the unit interval, using
concavity of the mean and the parabolic estimate. Summing on
doubling gives the stated convergence. This construction needs
neither a profile from the model nor the price estimate.

\step{Why one frequency suffices}
For the list on $X$ use $\Delta_d(X)$ in the notation above.
The difference cancels the pin. Taking first the subsequence
and then $L\to\infty$ in the bounded test gives
\[
 \left.\frac{\dd}{\dd d^+}\E e^{\mathrm i\Delta_d(X)}
          \right|_{d=0}
       =-\tfrac D2\,\E e^{\mathrm i\Delta_0(X)}.
\]
The same equation holds at every $d$ by shifting the initial
right group. For any $s>0$ repeat the argument on the sequence
of sizes $\lfloor sn\rfloor$ along this subsequence. Its limit
is $s^{-1/3}K_{su,st}(s^{2/3}x,s^{2/3}y)$ at $(x,u;y,t)$,
and its remote profile has law $s^{-1/3}X(s^{2/3}\cdot)$ by
the same construction. Choose $s=\theta^{-3}$, $\theta>0$,
multiply positions by $\theta^2$ and prices by $\theta$ in
this new test. Displacement $\theta^2d$ in it means displacement
$d$ in the old list. Conjugation covers negative frequencies.
Thus the continuous function $g(d)=\E e^{\mathrm i\theta\Delta_d(X)}$
has right derivative $-D\theta^2 g(d)/2$. Multiplying by the
integrating factor gives a constant. Indeed a real continuous
function with zero right derivative cannot increase on $[a,b]$,
since subtracting a sufficiently small positive linear slope
would still leave a larger value at $b$ and hence a minimum before
$b$, contrary to the negative right derivative. Apply also to
its negative and to both components. Hence
\[
             \Delta_d(X)\law \Delta_0(X)+N(0,Dd)
\]
with an independent normal on the right.

\step{Closing the gaps}
The expected maximum over the list equals the expected left
maximum plus $\E(-\Delta_d(X))^+$. Thus closing a gap of
length $d$ and adding an independent price of variance $Dd$
with the indicated Gaussian law to the right group preserves
the expected maximum. Condition on the previous prices at
each step. Closing every consecutive gap, from right to left,
proves equality with the expected maximum on two-sided Brownian
motion of variance rate $D$. The common value at the leftmost
station has mean zero in either calculation. Include zero at
variable price $c$. The right derivative in $c$ gives the
probability that all other offers are at most $c$, by bounded
convergence. Arbitrary prices give every joint distribution.
This proves the Brownian law, including nonconstancy by $D>0$.

Now conditions 3 and 4 of \citet[Theorem 1.1]{Apps} follow by
the profile construction and independence of the next Brownian
increment. That theorem, using \citet[Theorem 1.1]{CLT}, gives
the result with
\[
             H=(D^2/(4\lambda))^{1/3},\qquad A=2H^2/D.
\]
Both constants are common to all subsequences. This proves
sufficiency.
\end{proof}

In particular, given the other estimates, \eqref{lagmean} is
equivalent to the Brownian law of every remote profile with one
common variance rate. The reverse implication follows from
independent increments after subtracting the value at the left
end of the gap. Pass to an arbitrary subsequence first, using
tightness. For a fixed $L$ the upper limit in $n$ can select
different subsequential laws, but the $C L^{-1/6}$ approximation
on each fixed compact is uniform by the common constants above.
This justifies the order of limits in the reverse implication.
Sections~\ref{sec:replacement} and~\ref{sec:five} describe ways
of verifying the response before identifying the field.
