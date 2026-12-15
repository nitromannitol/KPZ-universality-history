
\section{A comparison on two prescribed boxes}\label{sec:ucompare}

We need the same local test in two environments with different exterior costs, possibly different terminals, and the same law inside an aligned box. We use the construction in M15 and Sections L9 and F13.3--F13.4 of \citet{U}. A long sum on two separated paths varies a scalar price. The required estimate is on intervals wider than the errors in joining the pieces of these paths across a cut. We give the estimates including the errors, since exact comparisons at these cuts could require a condition on the law of one edge.

In this section $T$ is the local height, between two fixed positive powers of $n$, $W=w_T$, $A=A_T$. The launch depth is polynomial in $n$ and the box is in its time interior. Write $B_{\rm cap}$ for the admissible cap at $n$. Use cuts in the time coordinate and
\begin{equation*}
 X(i,t)=(i-i_0-\rho t)/W\,,\qquad
 R(\pi)=-\operatorname{cost}(\pi)-d\Delta i-b(d)\Delta t\,,\qquad
 E(\pi)=R(\pi)/A\,.
\end{equation*}
We use a common origin after translation. Tubes refer to $X$ and diameter refers to its range along a walk. We round as in M15.1. In a pair of parallel tubes take the second an integer translate of the first, allowing an error of at most $1/W$ in its center. All cuts omit the horizontal edges on their row in both adjacent open graphs. In the parts between cuts, unless otherwise stated, edges are ordinary.

\subsection{Uniform estimates and common vertices}

At $s=\lfloor T/m\rfloor$ write $u=w_s$, $F_*=A_s$. For fixed large $m$, and a bounded change of height ratio, \eqref{upower} implies with $\kappa_1=\kappa/2$,
\begin{equation}\label{usmheight}
 c m^{-1+\kappa_1}\leq \min(u/W,F_*/A)
 \leq \max(u/W,F_*/A)\leq C m^{-\kappa_1}\,,
 \qquad \frac{F_* W}{Au}\geq c m^{\kappa_1}\,.
\end{equation}
The estimates hold with constants independent of large $m$, with $n$ sufficiently large depending on $m$. Over $s$ levels, for $0<\gamma\leq1$ and $z\geq1$, except on probability $Ce^{-z}$, all walks satisfy
\begin{equation}\label{ulocalbound}
 E(\pi)\leq C\frac{F_*}{A}(1+z+\log(2+m)+|\log\gamma|)
          -c\frac{F_*W}{Au}\diam\pi+\gamma |X_{\rm end}|\,,
\end{equation}
using either endpoint. This is (M15.2). Apply \eqref{udiam} on consecutive bins of width $u$ at the moving velocity with exponential error summable over bins using a logarithmic increase, as in its proof. The correction to the velocity costs $O(u)$ over $s$ levels by \eqref{ucenter}. The logarithm of $2+|X_{\rm end}|$ is absorbed by the last term and $C(F_*/A)(1+|\log\gamma|)$. For walks erase loops separately on the three pieces cut at the two extrema in transverse position. The middle one retains the diameter so the extra position charges are absorbed by starting with sufficiently small coefficient. This bound holds also as a test on just the open graph. We use \eqref{uallends} and Proposition~\ref{uhigh} on the same scales.

Fix a small $\epsilon>0$ such that $n^\epsilon=o(A)$ and small enough to use \eqref{ushort} and Corollary~\ref{usumint} at all the comparable heights below. Use $0<\nu<\epsilon/4$ and $r=\lfloor n^{\nu/2}\rfloor$. On the actual winners we require the length bounds of M15.1(iv), called the bridge condition there, with $r/10$ as the additive length and a fixed multiple of the positive time gain. This includes the ordinary and displaced winners and those stopped on first hitting a prescribed cut. These are Lemma~\ref{useam} with a smaller exponent, also for the stopped problems by deleting that cut's horizontal row. We allow an arbitrarily high inverse power for failure under the unrestricted law. For selected ordinary open trials between prescribed stations of bounded speed use the proof of \eqref{uvisit}. At diameter above $n^{\nu/8}$ the gradient comparison and compactness there bound every subarc speed and force positive height gain. Thus length is bounded by a constant times this gain by \eqref{openexp} on the closed interior and \eqref{longcheap}, removing the mandatory end steps. At smaller diameters use coordinate trials at cost $O(B_{\rm cap}n^{\nu/8})$. Thus we may split at first visits to successive cuts and trim to open portions, as in M15.1. In each positive piece keep the part from the last lower visit before the first upper hit to that hit. A zero return at a cut costs at most $O(rB_{\rm cap})$ and moves at most $O(r)$ steps. Portions of time gain at most $4r$, including nonpositive gains, can be omitted at these errors. There are only a fixed number of cuts. In particular all these errors in raw score total at most $C n^\nu$.

We call a common vertex of the selected open crossings between two windows a gate, as in M15.4. At height $s$ take a prescribed characteristic pair and windows of radius $m_0=\lfloor a_0u\rfloor$ at the two ends. Given $\eta>0$, in the rectangle with lateral margin $D_0 u$, a gate exists except with probability at most $\eta$ for $D_0$ large and then $a_0$ small.

Indeed take the selected paths with both ends shifted by $-2m_0,2m_0$, respectively, in the full open strip. For each intermediate selected crossing they lie on its two closed sides, since a subpath between contacts is unique in the secondary order. Use the planar separation in M15.4, closing along the boundary of a larger rectangle. Translate the pair by successive multiples of $5m_0$ through $u$ stations, keeping the left path for each disjoint pair. The retained paths are disjoint. A later retained path cannot touch an earlier one except on its right companion, which the earlier path misses. By translation and Lemma~\ref{urank}, the disjointness probability for one pair is at most $C m_0/u$. By \eqref{uallends} and \eqref{ulocalbound} the outer two paths stay inside the specified rectangle with arbitrarily high probability for large $D_0$. Now compute the two paths in this rectangle. Every common vertex is forced on the intermediate selected paths there. Use the first such vertex in lattice order. All tests use only open rectangle data.

For a connector on an actual longer path move both cuts inward by $3r$ and use half-width windows on the original cuts. The bridge condition keeps the relevant visits to the inward cuts within $O(r)$ stations of the moving endpoints. The open lower bound and \eqref{ulocalbound} after trimming keep the connector within the chosen margin, enlarged if necessary. The segment from the last lower inward visit before the first upper inward hit through that hit is a selected open optimum by replacement. Thus it passes through the inward gate. In these arguments one may replace a subpath by a better walk, since loops strictly worsen the ordered pair of cost and secondary length.


\subsection{Large scores in one or two tubes}

Use one line $X=z$ or two lines separated by more than $6\alpha$, with centers in a fixed bounded set. Work on an interval in which the open edges within radius $\alpha/2$ of each line are fresh. The exterior may be prescribed off a larger fresh set. In two experiments identifying the fresh data by translation, use the same graph inside the tubes. As in M15.2 define $f_\sigma$ for each line as the maximum of $E$ over simple open crossings confined to radius $\alpha/2$, with free ends. The interval is subdivided into equal slices, and at each internal slice row require at most $r$ steps between first and last visit. Keep also the matrices of these maxima with both ends specified, with empty entries $-\infty$. Call this a reward interval.

For fixed $H\geq2$, $0<w,\gamma\leq1$, $R'\geq2$, choose the duration a sufficiently small fixed fraction of $T$, bounded below by another fixed positive fraction. It can be chosen the same for finitely many such prescriptions. Outside arbitrarily rare exteriors the following requirements hold with positive probability bounded below, also in the two experiments together,
\begin{align}
 &f_\sigma\geq H\,,\qquad |f_--f_+|\leq w\quad\text{in the two-line case}\,,\label{ureward}\\
 &E(\pi)\leq \gamma(1+|X_{\rm start}|)-R'\diam\pi
                   \qquad\text{on the exceptional pieces of M15.2}\,.\label{uoutside}
\end{align}
Here the first test on $f_\sigma$ is always required. We use ordinary edges with no traversal restrictions. The exceptional pieces are full open crossings satisfying the slice spans but not staying within $\alpha/4$ of one line, and partial pieces satisfying the bridge condition with at least one end at distance at least $3\alpha/4$ from all lines.

To verify this, take $s=\lfloor T/m\rfloor$ for large fixed $m$ and $P=\lceil(H+3)A/F_*\rceil$ slices of duration $s$. The height $Ps$ is $O_H(Tm^{-\kappa_1})$ by \eqref{usmheight}. In each slice on each line require a trial of raw score at least $F_*$ between the prescribed rounded stations in a tube of radius $C u$ in lattice units. The trials have independent data and probability bounded below individually by Proposition~\ref{uhigh}. The resulting concatenation is admitted. For \eqref{uoutside} require \eqref{ulocalbound} on each open slice with position coefficient $m^{-10}$ and $z=60\log m$. As in M15.2 draw independent replacements on all the trial regions. With the replacements require the same upper test on the whole open interval at height $\lfloor T/m^{\kappa_1/2}\rfloor$ with coefficient $\gamma/4$ and the same $z$. This means the test on the walks there, which are also in a band of that larger height. It gives \eqref{uoutside} on pieces missing the trial regions, since the additive constant tends to zero and the diameter coefficient tends to infinity.

For pieces meeting a trial region, trim at the slice cuts. On full pieces the internal spans suffice, since each discarded part is between visits on a slice row. For the partial pieces trim also at their endpoint levels. The error is $O(P r B_{\rm cap}/A)$ and the diameter loss $O(P r/W)$. Since they meet a bounded window, the position charges sum to at most $C P m^{-10}(1+\diam\pi)$. Thus
\begin{equation*}
 E(\pi)\leq C_H(1+\log m)-c m^{\kappa_1}\diam\pi+o(1)\,.
\end{equation*}
For exceptional pieces of this kind $\diam\pi\geq\alpha/8$ so this suffices. The same sum, using the position bound in the tube, bounds each free reward by $C_H'(1+\log m)$.

Require each upper test to have conditional failure at most $m^{-15}$ before the trial requirements, allowing independent replacements. Their exterior exclusions are arbitrarily small by Markov's inequality. Given all the trial events the slice failures increase at most by a constant factor, since only that slice's trials matter. The replacement test is independent of the trials. Add errors for the two exteriors. Under just the trial conditioning the two rewards in the two-line case are independent copies, by the integer translation convention. Partition their indicated range into intervals of length $w$. The sum of squares of the interval masses is at least $c_{H,w}/(1+\log m)$, since their total is at least $1/2$. This exceeds the combined errors for $m$ large and proves the assertion upon integrating out the replacements. If several choices of $H$ are prescribed use their maximum in the duration.

Under these tests a full portion of an actual winner after trimming either pays \eqref{uoutside} or uses a reward on one side, staying within $\alpha/4$ of the line. In this latter case even its discarded ends are within $\alpha/3$. A truncated portion with a lateral endpoint at least $\alpha$ away from all lines pays the exceptional bound after trimming or has only $O(r)$ steps.

