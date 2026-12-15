\section{The global Burgers solution}\label{sec:global}

In the unit Poisson point model fix $v\in\R$. Use $H(x,t)$ for the difference of uncentered scores to $(x,t)$ and to $(0,0)$ measured from a common point on their backward optimal paths with speed $v$ at minus infinity. This is the negative of the Busemann function of \citet[Section 7, pp.~39--42]{BCK} from the origin. We use their existence and coalescence statement on p.~39 for all endpoints at a fixed velocity, the evolution of Lemma 7.2 there, and measurability of the pinned potential at a fixed time in the past data by Theorem 3.1 there. Thus the evolution is a maximum attained along these backward paths.

Set
\begin{equation}\label{pastH}
     \mathcal H_n(x,t)=
      \frac{H(vnt+A_m n^{2/3}x,nt)-nt f(v)+v A_m n^{2/3}x}
           {H_m n^{1/3}}\,,\qquad m=v\,.
\end{equation}
Again interpolate on the unit physical grid.

\begin{corollary}\label{HJ}
The convergence in \eqref{fieldresult} holds jointly with local uniform convergence in law of \eqref{pastH} to a continuous $\mathcal H$. The interpolation errors vanish locally uniformly in probability. The joint law is characterized by $\mathcal H(0,0)=0$, the evolution
\begin{equation}\label{Hevol}
  \mathcal H(y,t)=\max_x\{\mathcal H(x,s)+\DL(x,s;y,t)\}
                            \qquad(s<t,\ y\in\R)
\end{equation}
almost surely simultaneously, and the following property at each fixed $s$. The profile $\mathcal H(\cdot,s)-\mathcal H(0,s)$ is two-sided Brownian motion of variance rate two, independent of the landscape on intervals starting at or after $s$.
\end{corollary}

\begin{proof}
\step{A cut on a path from the past}
In the preliminary units of \eqref{prelim}, take $D\ge2$ fixed. Consider all backward optimal paths of asymptotic velocity $v$ ending at $|x|,|t|\le D$. Up to a scaled duration $3D$ in the past their moving positions are bounded by a tight random constant, uniformly as $n$ increases. We prove this directly to avoid using any interchanging of the field and infinite-time limits.


Here $F(x)=x^2/2$ in the preliminary units. For all dyadic $J\ge1$ use the two bounds \eqref{lineupper}, \eqref{shapelower} in boxes of radius $D' J$ about zero, with errors $C z J^{2/3}$, $z\ge1$, where $D'$ is a sufficiently large fixed constant. These hold with failure probability at most $C e^{-c z^\theta}$ up to rapid error at $n$, even though the list is unbounded. Indeed for the upper bound use labels $v+p n^{-1/3}$ on the mesh of $p$ of spacing at most $1/J$ as in Proposition~\ref{bigbox}. At each such label \eqref{charge} in a covering slab of duration comparable to $nJ$ uses physical height comparable to $(nJ)^{1/3}$ and width comparable to $(nJ)^{2/3}$. The number of tests at that $J$ is polynomial in $J$. For the lower bound choose $p$ within $1/J$ of the required scaled chord velocity. At this label the moving displacement is bounded in the preliminary units, and the correction to the parabolic cost is bounded as well by completing the square. Use Lemma~\ref{allcuts} at a retained time comparable to $nJ$, again in polynomially many boxes in $J$. The error probabilities sum over $J$ since the threshold in the new units is at least $c z J^{1/3}$ and the rapid errors are at $nJ$.


On this event, for each such path and fixed $n$ its moving chord velocity from the distant past to its endpoint is eventually less than one in absolute value, by its asymptotic velocity. Compare the chords ending at the endpoint from those large durations down to duration $C_D z^3$ by the local argument after Lemma~\ref{descent} with $\beta=1/3$. The tests at each dyadic size apply throughout, taking $D'$ large enough also for the endpoint window. At duration $C_D z^3$ both displacement and absolute score are at most $C_D' z^3$. Take $C_D$ large enough for this duration to exceed $3D$. At every intermediate time the same bounds hold with larger constants by the short-arc argument there. In particular use the lines at zero and $\pm1$ on the two pieces, one of whose ends is controlled in each case. This proves the tight bound, on an event independent of the choice of endpoint and path.


\step{Passing the evolution}
In the units of \eqref{pastH} we can use this bound with any fixed enlargement of the window. Consider a compact box of endpoints containing $(0,0)$ and use a common cut earlier than the box by one scaled time unit. With arbitrarily high probability all its actual potentials are given by evolution from a common compact interval on that cut. Differences of any two potentials lie between the extremes of the corresponding differences of the centered fields from this interval. The centering in \eqref{pastH} is exactly additive with \eqref{prelim}. Proposition~\ref{modulus} therefore gives tightness of the interpolations and vanishing local interpolation errors. Take a joint subsequential limit $(\DL,\mathcal H)$, pinned as stated.

The inequality in \eqref{Hevol} with any one $x$ on the right passes on rational lists and hence everywhere by continuity. For the reverse, fix a compact box of triples $(s,t,y)$ bounded away from $s=t$. With arbitrarily high lower limiting probability the actual maximum is attained in a common compact interval $[-R,R]$ at every such cut by the same path bound. The supremum of the error in the compact-cut equality for the interpolations therefore exceeds any fixed tolerance with at most the chosen upper limiting probability. It is a continuous functional of both fields. The open event inequality gives the same bound in the limit. Send the tolerance to zero and then $R$ to infinity. The event of equality simultaneously on the box increases in $R$ by the first inequality. A countable exhaustion proves \eqref{Hevol} with attainment. Independence of the pinned profile at each fixed time from the future landscape follows by taking finite lists using the actual values at deterministic cuts. Then use the interpolation assertion and continuity.


\step{Ordering three inputs}
Fix a terminal time $t$ and $y_1<\cdots<y_k$. From a time $t-T$, $T\ge1$, there are maximizing starts in \eqref{Hevol} of magnitude at most $R T^{2/3}$ at these endpoints, except with probability at most $\epsilon_R$ tending to zero as $R$ grows, uniformly for fixed $T$. Indeed repeat the compact-cut argument using preliminary physical scale $nT$, where the starting time, terminal time and terminal positions lie in a common fixed box for all $T\ge1$. The preceding path bound is uniform at these scales.

Let $B$ be Brownian motion of variance rate two independent of the landscape. In the same interval form
\begin{equation*}
           Y_a(y)=\max_x\{B(x)+a x+\DL(x,t-T;y,t)\}\,.
\end{equation*}
At $a=0$ the pinned law is that of $B$ by the profile argument of Theorem~\ref{fieldbase}, using $D_m A_m/H_m^2=2$. For every $a$ the pinned law is that of $B(y)+ay$. At each fixed $y$ the maximizing positions differ from $y+aT/2$ by $O_{\PP}(T^{2/3})$. In fact, by \citet[Lemma 10.2]{DOV}, putting $x=z+aT/2$ changes the landscape term in law to
\begin{equation*}
                \DL(z,t-T;y,t)-a(z-y)-a^2 T/4\,.
\end{equation*}
Translate $B$ and remove the common pin. This proves the pinned identity. For the starts at zero tilt, spatial stationarity and scaling reduce their centered range to the one at duration one times $T^{2/3}$. That range is finite almost surely by the linear penalty and the sublinear input, as in Theorem~\ref{fieldbase}.


For fixed $a>0$ the maximizing starts of $Y_{-a}$ are therefore to the left of the indicated starts of $\mathcal H$ and those of $Y_a$ to their right with probability tending to one as $T$ grows. This uses first a fixed large $R$ and then $R\to\infty$. On this event every successive increment of $\mathcal H$ on the list lies between the corresponding increments of $Y_{-a}$ and $Y_a$. Indeed for ordered starting points the landscape increment in the terminal coordinate is nondecreasing, by the order inequality passed in Theorem~\ref{fieldbase}. For the upper bound use a maximizing start for $\mathcal H$ at the right end of an increment and one for $Y_a$ at the left end. Substitute each also at the other end. Exchange the roles for the lower bound.

Bound the joint distribution function of these increments between the two normal distribution functions with this event error. Let $T$ grow and then $a$ decrease to zero. The increments have the independent normal law with variance rate two, proving the prescribed profile law.

Finally, on a finite list including the origin, choose a time before all times used in the two fields. Its pinned profile and the later landscape have a specified product law. Evolve by \eqref{Hevol} and subtract the value obtained at the origin. The maxima are measurable by continuity and rational approximation. This determines the joint law and finishes the proof.
\end{proof}

For intensity $\rho$, constant reward $q>0$, and running cost coefficient $b/2$ with $b>0$, map a unit point $(x,t)$ to $(l x+v Tt,Tt)$ with $l=(q/(b\rho))^{1/3}$ and $T=1/(\rho l)$. The intensity is $\rho$ and $b l^2/T=q$. Thus after subtracting the affine terms the scores and differences are $q$ times the unit ones at velocity zero. The conclusion holds with space multiplier $l/T^{2/3}$ and height multiplier $q/T^{1/3}$ times the unit multipliers. These fixed changes preserve vanishing local errors of interpolation by tightness and the actual-value estimates.

