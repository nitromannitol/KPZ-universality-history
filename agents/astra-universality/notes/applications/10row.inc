
\subsection{Prices independent of the lower slab}

Consider two copies of the medium agreeing on edges with both endpoints on or above row $s$. They can be identical. Use $H^\mu$ in the first and $\widetilde H^\nu$ in the second.

\begin{lemma}\label{uorder}
For every $B\geq1$, $\epsilon>0$, and $\nu-\mu\geq N^{-B}$, with rapid error for this pair of labels,
\begin{equation}\label{orderedprice}
 H^\mu_s(j)-H^\mu_s(i)
 \leq \widetilde H^\nu_s(j)-\widetilde H^\nu_s(i)+N^\epsilon
 \qquad(-N^B\leq i<j\leq N^B)\,.
\end{equation}
The interval of stations may be translated by an arbitrary fixed deterministic amount, varying with $N$.
\end{lemma}


\begin{proof}
Translate to row zero and to the stated station interval. Write $d=(\mu+\nu)/2$ and take $v\in\partial P(d)$. By \eqref{lowerpower} and convexity,
\begin{equation*}
 P(x)-P(d)-v(x-d)\geq c N^{-Ba}\qquad(x=\mu,\nu)\,.
\end{equation*}
Indeed for $x$ sufficiently close to $d$ the left side is at least $\Delta_{(d+x)/2}(|x-d|/2)$ by testing at the midpoint. For larger distances restrict to a fixed small distance on the same side.

Choose $L>4(Ba+B+3)$ and $h=\lfloor N^L\rfloor$. In the medium of each of the two labels add a comparison potential of label $d$. For all four choices, for $|i|\leq N^B$ and $|j-i|\leq 2 N^{L+2}$, with rapid error the corresponding $S((i,0),(j,h))$ is bounded in absolute value by $N^{L/2+2}$. Indeed take each label in turn as the center of Lemma~\ref{urough}, with fixed small $r$ and its own bounded subgradient. Then $R_*\leq Ch$. Use a power loss $N^{1/4}$ and add the spatial estimate \eqref{umax} over length at most $3N^{L+2}$. Moments of sufficiently high order and a union over $i$ give the assertion.

In \eqref{uforce} use the comparison label $d$. For a start at $\mu$, a station at least $vh$ on row $h$ has
\begin{equation*}
 L_\mu\leq 2N^{L/2+2}+C N^B-c h N^{-Ba}<0\,,
\end{equation*}
in the preceding range. All further stations are covered by \eqref{polycut}. Thus with rapid error every calibrated first hit lies to the left of $vh$. At $\nu$ every hit lies to its right.

Use the path at $\mu$ from $j$ and the path at $\nu$ from $i<j$. Repair both at cost at most $N^\epsilon/2$ each, using \eqref{usamerow} at exponent $\epsilon/2$. Their open crossings have a common vertex by planarity, since each lies strictly between the two rows except at its ends, and the order of the ends is reversed. Exchange the tails at such a vertex. The edges used lie in the common medium. Apply dominance to each new path in the medium of its last station. Subtracting the two last heights on both sides gives \eqref{orderedprice}.
\end{proof}

\begin{corollary}\label{ureplace}
The function $D$ is locally H\"older continuous. On every interval $|j-i|\leq N^B$, the profile $H_s^\mu(j)-H_s^\mu(i)$ admits a replacement independent of all costs on edges with at least one endpoint strictly below $s$, of the same law, with expected supremum error at most $C_{\epsilon,B} N^\epsilon$ for every fixed $\epsilon>0$.
\end{corollary}
\begin{proof}
For two close labels $\mu<\nu$ take $N=\lceil(\nu-\mu)^{-1}\rceil$ and the same medium. Let $Y$ be the increment at $\nu$ minus that at $\mu$ over $N$ stations. Then $\E Y=N(\nu-\mu)$ and $\E Y^-\leq C N^{1/4}$ by \eqref{orderedprice} and the deterministic edge bound on the exception. Thus the expected absolute difference of the centered increments is at most $C N^{1/4}$. Use the prices only at $0,N$ as in Section~\ref{sec:tilt}, with $n=N$ in \eqref{pricepower}. This gives
\begin{equation*}
 |\sqrt{D(\mu)}-\sqrt{D(\nu)}|\leq C(N^{-1/4}+N^{-\xi})\,.
\end{equation*}
The positive function $D$ therefore has the asserted regularity and is bounded away from zero locally.

For replacement take $B\geq1$ and resample every edge with an endpoint strictly below $s$. Draw the second potential at $\mu$ conditionally on this new environment with fresh randomness. It has the required law and independence. In the first medium also take potentials at $\mu\pm N^{-B-1}$. Translate the pin to station zero. Denote the difference of the two outer potentials, higher label minus lower, after pinning by $D_*(j)$. Apply Lemma~\ref{uorder} to compare both middle profiles with both outer ones and to compare the outer pair. Thus on the positive half the two middle values lie between the pinned outer values up to $N^\epsilon$, and on the negative half they lie between them in reverse order up to the same error. Also $D_*(j)-D_*(i)\geq-N^\epsilon$ for $i<j$. With $l=\lfloor N^B\rfloor$ the supremum of the absolute difference of the middle profiles is at most
\begin{equation*}
 D_*(l)-D_*(-l)+4N^\epsilon\,.
\end{equation*}
The expected first difference in this display is $4lN^{-B-1}$. The deterministic edge bound lets us discard the rapid errors, proving the assertion.
\end{proof}


\subsection{The change of pressure}
\begin{proposition}\label{ucurve}
The function $P$ has strictly positive, locally H\"older continuous second derivative.
\end{proposition}
\begin{proof}
Take $N=\lceil1/r\rceil$, $T=\lceil1/(r\Delta_m(r))\rceil$, $v\in\partial P(m)$ and $b_T=\lfloor v T\rfloor$. Then $c r^{-2}\leq T\leq C r^{-1-a}$ and
\begin{equation*}
 (r^3 T)^{-1}\leq Q_m(r)\,,\qquad R_*\leq Cr^{-2}\,.
\end{equation*}
For small $\zeta>0$ put $M=\lfloor r^{-2-\zeta}\rfloor$ and write $s_j=j-b_T$. For each $\mu=m+rp$ with $|p|\leq1/2$ take the centered profile
\begin{equation*}
 Z(s_j)=H_T^\mu(j)-H_T^\mu(b_T)-\mu s_j\,,
\end{equation*}
and let $g_j=R_m^{\rm o}((0,0),(j,T))$. By dominance
\begin{equation}\label{umaxprice}
 \max_{|s_j|\leq M}\{g_j+Z(s_j)+rp s_j\}
 \leq H_0^\mu(0)-H_T^\mu(b_T)-TP(m)+m b_T\,.
\end{equation}
With rapid error the difference in \eqref{umaxprice} is at most $N^{1/4}$, by using a calibrated path and repairing the first row. Indeed Lemma~\ref{urough} with exponent $\zeta/2$ puts its endpoint inside the window, and \eqref{usamerow} with exponent $1/8$ yields the cost bound. For this deterministic window both sides are bounded by a fixed power of $N$ by the cap and a path with all horizontal motion on the first interior row. The expectation on the right equals $T(P(\mu)-P(m))-rp b_T+O(1)$ by \eqref{udom}.

All open scores use edges with an endpoint strictly below $T$. Apply Corollary~\ref{ureplace} with exponent $1/4$ before applying \eqref{pricepower} conditionally on the open scores. This gives the replacement of $Z$ by independent Brownian motion of rate $D(\mu)$ at expected maximum cost at most $C(N^{1/4}+M^{1/2-\xi})$. The exponent $\xi$ can be fixed for $M\in[N,N^4]$. The cost of replacing that rate by $D(m)$ is at most $C\sqrt M r^\gamma$ for some $\gamma>0$ by Corollary~\ref{ureplace} and Brownian reflection.

Take $\Phi(z)=\max_{|s_j|\leq M}(r g_j+z_{s_j})$, which is convex, $1$-Lipschitz and integrable at zero. Use the independent Brownian motion of rate $D(m)$ in Lemma~\ref{strongcurve}. Multiplying the comparison by $r$ gives \eqref{strongsmooth} with $\ell(p)=-r^2p b_T$ and exponent $\min(1/2,\xi,\gamma/2)$ for all sufficiently small $\zeta$. All estimates are uniform in $p$ and require the comparison at only one $p$ at a time. The curvature lemma applies.
\end{proof}

