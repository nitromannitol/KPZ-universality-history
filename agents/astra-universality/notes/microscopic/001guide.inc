
\section*{Why the same test?}

At height scale $u$ the two coordinates of one endpoint range over order $u^2$ stations and $u^3$ times. A single endpoint can spoil continuity on that whole scale. With several choices of first step, all must be bad. This explains the fifth power of the height and why a change of path convention can change the answer for the very same field of costs.

The theorem concerns local uniform convergence on $\{(x,s;y,t)\in\R^4:s<t\}$. The field moves with speed $v$. Interpolate the score first and use zero at unavailable grid entries. For first passage a spatial rotation of the lattice lets us use a positive time component in any fixed direction. The strips in the statement have the two endpoint times as faces. In an open strip every intermediate vertex must be strictly between the faces. The cone in the directed maximum rule is empty if the upper endpoint is infinite or its atom is below the oriented site threshold. It consists of the midpoint alone at criticality. The exact convention is \eqref{badcone}.

\begin{proof}[Proof of the theorem, using the results below]
For directed steps the paid-vertex converse in the Lindeberg question gives necessity. Conversely the tail test implies $\E(\eta^-)^p<\infty$ for every $p<5$. Thus the hypotheses of Corollary~\ref{poweriff} hold with $r=6$. This gives the field assertion by Theorem~\ref{powerresult} and the curvature assertion by Proposition~\ref{extendroom}. No separate moment hypothesis on the negative part is needed.


For first passage use Corollary~\ref{costresult}, since the survival probability of the minimum is the corresponding power of the one-edge survival probability. Even if the tail test fails, that corollary gives tightness at deterministic pairs under tangent centering. Any affine centering giving tightness there must have the same time coefficient, by considering $x=y=0$, and the same spatial coefficient, by taking $y-x=1$. Thus the necessity there applies also to the present formulation.

For the two Poisson laws use Theorems~\ref{curvature} and \ref{fieldbase}, with the direction checks in Section~\ref{sec:original}. In each case use \eqref{prelim} and the units \eqref{mult}. In particular the spatial term subtracted in the theorem has coefficient $-m$ in the convention of \eqref{basicK}.
\end{proof}

\subsection*{Scope and proof order}

\textbf{Limits of the assertion.} The upper envelope on favorable rewards is a restriction. We make no claim of its necessity. Corollary~\ref{poweriff} treats every upper power strictly larger than five with a directional test, automatic almost everywhere. A single update detects $u^5\PP(\eta>u)\to0$ as well, but this paper does not identify the exact favorable tail threshold. The main theorem does not assume that the score is integrable in the first-passage rule, even at one prescribed pair. Tests for weaker and stronger topologies and for convergence of moments appear in Corollary~\ref{costresult} and Theorems~\ref{heavyminus} and \ref{powerresult}.

\textbf{Overlap with two project drafts.} For maxima, \citet[Theorems \texttt{th:r5Hmain}, \texttt{th:r5main}]{YV} give tests in terms of the displacement of the maximizing velocity under a change of price. Their Theorem \texttt{th:r4posfifth} already gives necessity of a finite positive fifth moment from scalar limits at a set of offsets of positive measure, under $u^{5/2}\PP(\eta<-u)\to0$. Conditional on their proof, the individual tail test alone therefore fails even for i.i.d.\ nonnegative arrivals with survival $1/(u^5\log u)$ for $u\ge e$. For both directed rules, \citet[labels \texttt{tails:biased}, \texttt{tails:relvolume}, \texttt{tails:envelope}]{Unew} improve the upper power threshold and give uniform results for laws under a common fifth-moment envelope. Their later tests \texttt{tails:onegap} and \texttt{tails:rowblocks} at 6f8a05d use one sign or the joint distributions of equal intervals in an invariant row. Their \texttt{tails:predict} at 4487f6f uses only conditional means tested on past rectangles, and allows increments obtained from finite scores to a common distant target. Their \texttt{tails:slowmoment} first proves a moment above two in row limits at slow scales. The finite test still concerns a many-site score. Uniformity in the envelope result permits a different common law at each size. The strip example changes laws within a single sample. Neither of these comparisons is used to infer the theorem above.

\textbf{Common argument.} First consider exponentially integrable directed rewards and a large finite cap on costs, together with the two Poisson models. We include unequal associated pairs of directed rewards in this part. Sections~\ref{sec:rules}--\ref{sec:firstwidth} give a fluctuation scale $S_t$ and a transverse length $W_t$, without assigning exponents to either. At certain times both the scale and two ratios of the scales have separated from their earlier values. This gives the estimates on slopes needed for the next step.


The main comparison moves some of the starts of an optimization while holding the rest fixed. Following the strategy in \citet{AP}, we measure the change of its expected value, first for two starts and then for two arbitrary sets with prices. The argument uses crossing and an exchange of parts of two samples. Sections~\ref{sec:chords}--\ref{sec:swap} give the comparison for all the rules. It identifies a spatial variance without assuming stationary increments.

In Sections~\ref{sec:shortprofile}--\ref{sec:limit} we compare the resulting expectations to those for Brownian motion. Joining to a long independent continuation gives a formula for the curvature. This determines both exponents, since $W_t$ is comparable to $S_t^2$ by the spatial comparison and to $\sqrt{tS_t}$ by the curvature. The same formula for priced starts gives an invariant Brownian input in any field limit. We can then apply \citet[Theorem 1.1]{CLT}.

\textbf{Returning to the local laws.} Section~\ref{sec:original} removes the first-passage cap, gives a finite test for directions in the associated-pair extension and checks the Poisson models. Section~\ref{sec:global} proves joint convergence with the global solution in the unit Poisson model. Sections~\ref{sec:floor}--\ref{sec:powerfield} extend the directed part of the proof to large negative rewards and power tails. The common argument is used on short ranges of scales at a time. We specify where the estimates change and how a comparison at consecutive sizes yields estimates for the original law.

\tableofcontents
\clearpage

