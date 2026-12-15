
\section{A height and a transverse length}\label{sec:initial}

We use a running height as in \citet[Section \texttt{pc:scale}]{U}. This allows us to work with concatenation even for open crossings of an undirected slab. All sizes used to define the two scales are integers. Fix $\xi=1/16$. For clocks take $v_0<1$ so that the contacts throughout a slightly enlarged label interval lie strictly inside $[-v_0,v_0]$. In taking a moment at a clock pair with displacement at most $v_0 h$ in absolute value, replace an absent uncentered score by $-C_*h$, where $C_*$ is large enough that the centered replacement lies below the centered stay trial. Write $\widehat K$ for this convention. Use actual scores everywhere else, in particular for passage tests.

For each $h\geq1$ take
\begin{align}
 b_h&=\min_y \E\big(\widehat K_h(y)\big)^-\,,&
 c_h&\in\arg\min_y\E\big(\widehat K_h(y)\big)^-\,,\nonumber\\
 S_t&=t^\xi+\max_{1\leq h\leq t} b_h\,,&
 I_t&=\{y:\PP(K_t(y)\geq-K_* S_t)\geq p_*\}\,.\label{height}
\end{align}
Here $x^-=\max(-x,0)$. Use possible lattice displacements in the minimum, $|y|\leq v_0h$ for clocks and $y=0$ for clocks below a sufficiently large fixed duration, so absence in a prescribed trial has probability at most $1/100$. Take the least minimizer. At Poisson points take $c_h=mh$ and all real $y$ in the minimum, which gives the same choice by shear. Set $c_0=b_0=0$. We use $p_*>0$ small and $K_*$ large, fixed below. Set
\begin{equation}\label{firstwidth}
                  w_t=1+\sup I_t-\inf I_t\,.
\end{equation}
The set $I_t$ is bounded by the finite speed, cone, Poisson reach or energy bounds. At Poisson points it is a closed interval by shear. The next arguments establish the relevance of this width without assuming a relation to the height. They apply in either orientation with common $S_t,w_t$ because a single displacement has the same law after reversal.

\begin{lemma}\label{firstcosts}
For large $t$, uniformly also at admissible caps, one has
\begin{equation*}
 S_t=o(t)\,,\qquad
 \E(U_h(0))^+\leq\E(U_h(0))^-\leq b_h
 \quad(h\geq1)\,,\qquad
 c S_t\leq w_t\leq C t\,.
\end{equation*}
With the cap fixed for the comparison, $S_h\leq S_t$ for $h\leq t$. For every integer $k\geq1$,
\begin{equation}\label{simpleupper}
 S_{kt}\leq k S_t+Ck^2t e^{-ct}\,,\qquad
 S_T/S_t\leq C T/t\quad(T\geq t)\,.
\end{equation}
The error in the first estimate is needed only for clocks. Further,
\begin{equation}\label{preferdisp}
              |c_h-h c_t/t|\leq 2 w_t\qquad (0\leq h\leq t)\,.
\end{equation}
For each point of the closed interval spanned by $I_t$, restricted to lattice stations in the discrete cases,
\begin{equation}\label{preferhull}
          \PP(K_t(y)\geq-2K_* S_t)\geq p_*/2\,.
\end{equation}
\end{lemma}
\begin{proof}
The free mean inequality and the prescribed trial give the second estimate. The sublinear bound follows from Section~\ref{sec:pressure} and Lemma~\ref{fpfree} using a contact displacement, rounded if needed. For undirected sizes $h<\sqrt t$ where the cap need not be admissible at $h$, use the vertical trial with cost $Bh$. The minimum exists there at all heights by \eqref{cone} and the plane mean bound. For the first estimate in \eqref{simpleupper} divide each $h\in(t,kt]$ into at most $k$ nearly equal parts of lengths between $t/2-1$ and $t$. Concatenate their preferred displacements. For clocks the sum is eligible for the minimum and if a connection fails use the deterministic bound $Ckt$ for the whole negative part, including absence. This gives the stated error. For the second estimate iterate with $k=2$, dividing at each step by the dilation, and round $T$ up. For other rules use direct subadditivity. Also $S_{t+1}\leq S_t+O(1+B)$ for undirected steps, and $S_{t+1}\leq S_t+O(1)$ for the other rules. For clocks extend the preferred displacement by waiting one unit. On absence of the original connection the crude $C(t+1)$ bound has exponentially small mean cost.


The upper bound on $w_t$ follows by the same range estimates as for finiteness, with $K_* S_t=o(t)$. For the lower bound append to a preferred trial of duration $t-h$ two alternatives at $h=\lfloor S_t\rfloor$. In directed steps use the two axes. For undirected steps use vertical displacement and a displacement with horizontal component $h$, by Lemma~\ref{trim} with $n=t$. For clocks use staying and moving by $\lfloor h/2\rfloor$, and for Poisson points use the same alternatives by straight lines. Each trial then has score at least $-C S_t$ with probability at least $1/2$, by Markov's inequality on the preferred part and on the cost of a prescribed directed path. Thus both displacements belong to $I_t$.

The sum of up to three preferred displacements with durations summing to $t$ also belongs to $I_t$ by the same argument. In particular $|c_{h+j}-c_h-c_j|\leq w_t$ for $h+j\leq t$ by appending the same remaining displacement. Thus $c_h-hc_t/t$ on the cyclic group of order $t$ is additive within $2w_t$, including across $t$ by splitting there. Average in one argument to get \eqref{preferdisp}.

We record the ordering used here. Between two time faces the scores satisfy \eqref{order}. For maxima exchange the continuations where two paths in reversed order meet. For the open strip the crossing follows from planarity inside the strip. In the clock rule take the state before or after the one mark passed. In logarithmic sums use cancellation in the two products of partition functions by exchanging tails at the first common station. The product is unchanged because every step is counted with its own reward, and every reversed pair meets. In particular the sum of the two ordered scores dominates that of the reversed scores. These arguments also work in a common tube.

For $c_t\leq y\leq z=\max I_t$, compare a path or sum from zero to $z$ with one from $y-c_t$ to $y$. The ordering gives
\begin{equation*}
 K_t(y)\geq K_t(z)+K(y-c_t,0;y,t)-U_t(y-c_t)
\end{equation*}
on the event that the two prescribed scores are finite. The last two terms together are at least $-K_* S_t$ except with probability at most $2/K_*+Ce^{-ct}$ by the mean bounds and the clock convention. Use $K_*p_*>8$. On the other side of $c_t$ take the minimum of $I_t$ for $z$ and use the opposite ordering.
\end{proof}

\subsection{A test on every piece of a path}

Write $A=S_t$, $w=w_t$ and $\bar v=c_t/t$. Moving position means station minus $\bar v$ times time. A piece may start or end at either side of a clock or Poisson point. We include all its used rewards exactly once. In the open model a piece here can be a path in the full slab moving in either direction. For directed sums a test on fixed ends uses the logarithm of the partition function. For other rules use the supremum over the specified paths. Write $R$ for the centered value in these conventions.

\begin{lemma}\label{badstrip}
There is a constant $\rho>0$ such that for every sufficiently small $\epsilon>0$ one can take a fixed integer $D\geq200$, then $p_*$ small enough and $K_*$ large enough, so that the following holds for large $t$ and each interval of moving positions of length $10D w$. With probability at least $1-\epsilon$, no piece in the time slab $[0,t]$ staying in the interval satisfies either test
\begin{align}
 R>\rho K_* D A/100\,,\qquad
 |\Delta|\geq D w\quad\text{and}\quad R>-\rho K_* D A\,,\label{tests}
\end{align}
where $\Delta$ is its moving displacement. The assertion holds in both orientations.
\end{lemma}
\begin{proof}
First, in each moving interval of length $w$ at time zero,
\begin{equation}\label{manyfree}
  \PP\{\sup_x U_t(x)>(2K_*+u)A\}\leq C/(p_* u)\qquad(u>0)\,.
\end{equation}
Cover the possible starts by a bounded number of translates of the interval of \eqref{preferhull}. For each translate prepend a fresh slab of duration $t$ from its corresponding single start. Upon success in the original test, select a successful $x$ there. Conditional on this choice the incoming trial succeeds with probability at least $p_*/2$. Apply the free mean bound and \eqref{simpleupper} at $2t$. In continuous space at a deterministic time use dense sets and continuity for strict tests.


\step{Extension to the two faces}
Fix $\rho\in(0,1/16)$ small enough as specified in the last step. First consider open crossings in the undirected case and all forward pieces for the other rules. Here the test assumes only that the start is in the interval. To allow for losses below, reduce the upper threshold by half and double the magnitude of the negative threshold. Poisson times can be rounded outwards to integers by waiting at cost $O(1)$ and changing each moving position by $O(1)$. Allow the use of both one-sided states on the original piece. No marks lie on the integer cuts almost surely. Test either sign of a moving displacement, also allowing in the second test the relaxed threshold $0.97D w$, and a starting interval of length $12D w$. For integer cuts stop at the first possible end time among all violating intervals, select a violation and append the preferred displacement for the remaining time. Conditional on all data used this costs at most $4A$ with probability at least $1/2$. The time used is a stopping time for the successive independent layers. For an open crossing no data on or above the top face are needed. Now test only violations with this relaxed score and displacement bound ending at time $t$, and stop in reverse order at the latest possible start. Prepend a preferred displacement in the same way. This time no data on or below the starting face are needed. These arguments use the appropriate orientation in each test, with the original aggregation unchanged. For directed steps use departure or arrival layers consistently throughout. In continuous space, at integer times, use countable dense tests with arbitrarily small relaxation.

By \eqref{preferdisp} and rounding the price of the reduction is a probability factor at most four, a score loss at most $9A$, a displacement loss at most $6w$ and extension of the initial interval by at most $3w$ on either side. Take $D\geq 10^5/\rho$ and put $H=K_* D A$. The reduced upper test has threshold at least $\rho H/400$ and costs $C_\rho/(p_*K_*)$ by \eqref{manyfree} on $O(D)$ intervals. For the reduced second test it suffices to exclude scores above $-H/6$ and moving displacements of magnitude at least $0.94 D w$.

\step{Large displacement over the full time}
Consider a rightward violation with endpoints $x,y$. Take $x'$ just to the right of $x$ on a grid with spacing $\lfloor D w/8\rfloor$, allowing equality. There are boundedly many choices. Put $z_i=x'+i w$ for $0\leq i\leq l=\lfloor 3D/4\rfloor$. Then $y>z_l+c_t$. By the ordering,
\begin{align*}
 K(x,0;y,t)&\leq U_t(x)-K(x',0;x'+c_t,t)+K(x',0;y,t)\,,\\
 K(x',0;y,t)&\leq U_t(z_l)+
      \sum_{i<l}\{K(z_i,0;z_{i+1}+c_t,t)
                       -K(z_{i+1},0;z_{i+1}+c_t,t)\}\,.
\end{align*}
Apply the second estimate one crossing at a time. Missing preferred crossings cost at most $C D e^{-ct}$ in probability. Among the first terms in braces at most $l/4$ exceed $-K_* A$ except with probability $4p_*$ by Markov's inequality, since $c_t+w$ lies outside $I_t$. Their positive parts and all the positive errors other than $U_t(x)$ have total mean at most $C D A$ per grid point, using the capped convention on absent preferred crossings. Require them at most $H/8$, and require $\sup_x U_t(x)\leq H/16$ by \eqref{manyfree}. The right side is then below $-H/6$. The leftward test uses the grid to the left and $-w$ in the steps. The probability bound can be made arbitrarily small by first choosing $p_*$ small, then $K_*$ large. No test for preferred displacements uses absence with probability bounded away from zero at duration $t$.

\step{Paths that can move backwards}
For undirected steps use Lemma~\ref{trim} at $n=t$. Write $c_2>0$ for a constant in the first inequality of \eqref{hit}, reduced so that a nonpositive time displacement has score at most $-c_2|\Delta|+o(A)$. This is possible by the uniform bound on $|\bar v|$, which follows from the mean lower displacement penalty in \eqref{cone} and $b_t=o(t)$. We also have $w\geq c_0 K_* A$ with $c_0>0$ independent of $K_*$. Indeed in the lower bound on width append alternatives of length $\lfloor 2 c_0 K_* A\rfloor$ instead, using \eqref{roughopen} with small $c_0$. Take $\rho<c_2 c_0/200$. For the paths staying in the specified strip, item 1 of Lemma~\ref{trim} covers nonpositive time displacements. For positive ones the upper test would force the open upper test for $\pi^\circ$. In the large displacement test either $L\leq 0.02 D w$, in which case $\pi^\circ$ violates the relaxed displacement test by \eqref{hit}, or $L>0.02 D w$, which forces an open upper violation. In each case the open piece starts in the same strip.
\end{proof}
