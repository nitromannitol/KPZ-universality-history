
\section{Directed polymers with independent site energies}\label{sec:polymer}

Take $\tau=1$ in Section~\ref{sec:rows}. For a real variable $Y$ let $S_Y(t)=\PP\{Y\geq t\}$. We will also use some of the following conditions at zero temperature. For each sign let $(R_\pm)$ mean that there are $C<\infty$ and $c>0$ such that
\begin{equation*}
 \PP\{\pm Y\geq y+s\}\leq C e^{-cs}\PP\{\pm Y>y\}
 \qquad(y\geq0,\ s>0)\,.
\end{equation*}
The rate refers to $c$ in this estimate. Write $(S)$ for the existence of $C\geq1$ and $a\geq0$ such that
\begin{equation*}
 S_Y(u+v+a)\leq C S_Y(u)S_Y(v)\qquad(u,v\geq0)\,.
\end{equation*}
Use one of the following two assumptions on the nonconstant log energy $\eta$.
\begin{enumerate}
\item The variable $\eta$ satisfies $(S)$ and $(R_-)$.
\item The variable $\eta$ satisfies $(R_+)$ and $(R_-)$, with $\E e^{-r\eta}<\infty$ for some $r>1$. Also assume either $(R_+)$ at a rate greater than one or $\E e^{s\eta}<\infty$ for some $s>2$.
\end{enumerate}
Both imply a finite exponential moment of $|\eta|$ at some positive parameter. Indeed under $(S)$ choose $b\geq0$ with $C S_\eta(b)<1$. Iteration in increments $b+a>0$ gives exponential decay. Splitting the excess $s$ as $s/2+s/2$ in $(S)$ with $u=y+s/2$, $v=s/2-a$ for $s>2a$ gives $(R_+)$. For bounded $s$ inclusion of events suffices. In particular the assumptions allow atoms.

Write $f(v)$ for the mean limiting log partition function per step and $P(m)=\max_{0\leq v\leq1}(f(v)+mv)$. At $v=P'(m)$ set
\begin{equation*}
 D_v=\lim_{k\to\infty}\frac1k\Var\big(H^m_0(k)-H^m_0(0)\big)
\end{equation*}
for the stationary differences below.

\begin{theorem}\label{poly}
For every law satisfying assumption 1 or 2, the limit $D_v$ exists and is finite and strictly positive. On $0<v<1$ the shape has $f''(v)<0$ and $f''$ is locally H\"older continuous. For every deterministic $v_N\to v$ in this interval take $m_N=-f'(v_N)$ in Section~\ref{sec:rows}. Then the conclusion of Theorem~\ref{directed} holds with $\lambda=-f''(v)/2$ and $D=D_v$.
\end{theorem}

The proof uses three estimates in \citet{U}, namely equilibrium tails, a test of two paths stopped at their first meeting, and the resulting estimate for prices. We include the passage from them to the hypotheses of Section~\ref{sec:rows} since the direction parameters and units in these statements need to agree.

\begin{proof}
\step{Equilibrium}
Use Section P1 of \citet{U}, with the absolute truncation estimate in Section P14.1, formula for the sparse set of large energies, applied to $|\eta|$ as in Section P15. This gives a continuous finite shape $f$ on $[0,1]$, with $f(0)=f(1)=\E\eta$. Every contact at a finite $m$ is interior by the lower bound
\begin{equation*}
 f(v)\geq\E\eta-v\log v-(1-v)\log(1-v)\qquad(0<v<1)\,.
\end{equation*}
Theorem P1.1 there gives stationary differences satisfying \eqref{rec} and measurable on each row in its present and future layers, with means $P(m)-m,P(m)$ in the two coordinate directions for the difference of the earlier minus the later height. For assumption 1 use the equilibrium part of their Theorem P15.3 with $Y=\eta$ and inverse temperature one. For assumption 2 use the first assertion of their Theorem P15.1, cases 2 and 1 respectively for the right tail. These extensions give the same conclusions needed here, in particular the final centered tail bound of Theorem P1.1. Adding the means on the axes gives \eqref{meanrow}, also for negative components by reversing the step. For a difference over $k\ne0$ stations the tail at $z\sqrt{|k|}$ after centering is at most
\begin{equation*}
 C\exp\big(-c\min(z\sqrt{|k|},z^2/2)\big)
\end{equation*}
since the lattice distance is $2|k|$. Integration gives \eqref{momrow} uniformly on compact slope intervals.

\step{The test on a row}
Theorem P13.1 of \citet{U} gives their (P4.3) for bounded energies. For assumption 2 use the proof of Theorem P15.1 through the application of Section P14.4, with both residual bounds. For assumption 1 the last paragraph of the proof of Theorem P15.3 uses exactly the same comparison after establishing the centered tail bound. In this last case $(R_+)$ needed for the comparison follows from $(S)$ as above. The estimates used at this step precede the application of their field criterion.


Here are two details on using this estimate. In the proof of Theorem P13.1 one can retain whole initial cells meeting the common cone between the time cutoffs in Section P11. Give impossible sites zero weight. The first meeting cannot precede the distance of the starts. Beyond the upper cutoff $n^{K_0}$ both the probability and the integrated marked mass are at most $C n^{1-cK_0}$ by Proposition P4.1 there, negligible on choosing $K_0$ large. Thus the refinement uses the full translated lists of descendants in the comparison of two histories. In the signed case the truncation of the changed weights in the proof in Section P14.4 uses the absolute maximum $V$ of the fresh energies on a polynomial number of sites. Its conditional tail given the exterior is at most $Cn^C e^{-cu}$. On exteriors with the polynomial bound on the terminal gradients there, the squared difference of the two log offers is bounded by $n^{C_1}(1+V)^2$ by \eqref{rec} and the visible cutoff $(\log n)^2$. Consequently excluding a fresh event of probability $p$ costs at most $Cn^{C_2}\sqrt p$ in the integral before normalizing by a report probability. The arbitrary inverse powers used there suffice for this loss.

Theorem P5.1 of \citet{U} applied to (P4.3) gives $0<P''$, with locally H\"older continuous second derivative, and
\begin{equation*}
 \sup_{(b_j)}
 \left|\E\max_{j\in J}\{H^m_0(j)-H^m_0(0)-mj+b_j\}
       -\E\max_{j\in J}\{B_{D(m)}(j)+b_j\}\right|
 \leq C n^{1/2-\xi}
\end{equation*}
for all integer intervals $J$ of length $n$ containing zero and some $\xi>0$ on each compact slope interval. Here $D(m)$ is positive, finite and continuous. In using the pressure calculation in P5 the discarded part of the window has expected cost $O(T^{-2})$ also under the stated tails. Use the final proof in P14 and its signed version at the end of the proof of Theorem P15.1. The trial replacing a discarded path has second norm $O(T)$ by the triangle inequality for a single deterministic path. This suffices by Cauchy--Schwarz with the arbitrary power error there.

\step{Parameters}
The bound on $f$ implies $P'(m)\to0$ as $m\to-\infty$ and $P'(m)\to1$ as $m\to\infty$. For example a maximizing velocity with $v\leq1-\eps$ for $m>0$ would give $m\eps\leq \max f-f(1)$. Thus every $v\in(0,1)$ is $P'(m)$ at a unique $m$. The identity $f(v)=P(m)-mv$ gives $f'(v)=-m$ and $f''(v)=-1/P''(m)$, with the indicated local regularity. The one-point convergence in Theorem P5.1 and uniform integrability from \eqref{momrow} give $D_v=D(m)$. For $m_N\to m$ apply the price bound to $J=[-\lfloor MN^{2/3}\rfloor,\lfloor MN^{2/3}\rfloor]\cap\Z$. Its error is $o(N^{1/3})$, and replacing $D(m_N)$ by $D(m)$ has this same bound by the Brownian comparison in Section~\ref{sec:vertex}. Thus \eqref{prices} holds and Corollary~\ref{price} applies.
\end{proof}

\subsection{Examples}\label{sec:examples}
Assumption 1 is invariant under every fixed positive dilation. In particular each example below gives convergence at every fixed positive inverse temperature. Arbitrary bounded laws satisfy both residual estimates and $(S)$ by taking the shifts and constants large enough. Finite mixtures preserve these properties. For $(S)$ take common constants and use $\sum_i p_i S_i(u)S_i(v)\leq S(u)S(v)/\min_i p_i$ for the component survivals $S_i$, mixing proportions $p_i>0$ and mixture survival $S$.

For a nondegenerate Gaussian the density ratio for a shift to the right by $s$ on $[0,\infty)$ is at most $\exp(C s-cs^2)$. This gives $(R_+)$, and reflection gives $(R_-)$. The density divided by the survival is increasing, since the integral of the ratio of the density at $x+u$ to that at $x$ for $u\geq0$ decreases in $x$. Thus the logarithm of the survival is concave and $S_Y(u+v)\leq S_Y(u)S_Y(v)/S_Y(0)$ for $u,v\geq0$. These arguments are uniform under a bounded range of translations. Sandwiching the survival between the two extreme translates gives $(S)$ with a larger shift for a Gaussian plus independent bounded noise. More explicitly for noise bounded in absolute value by $b$, use thresholds $u+b,v+b$ for the original Gaussian and shift $3b$ for the sum.

A variable $Y$ with $\PP\{Y>t\}$ bounded above and below by positive constant multiples of $e^{-ct}$ on $t\geq0$ satisfies $(S)$. This includes exponential and geometric variables plus independent Gaussian or bounded noise. Indeed conditioning on the noise $Z$ gives the upper bound by $C e^{-ct}\E e^{cZ}$, and restriction of $Z$ to a fixed bounded interval of positive probability gives the lower bound. For $(R_-)$ use the lower bound on the variable when all noises are bounded. With a nondegenerate Gaussian summand condition on the other summands, which are bounded below, and apply the uniform Gaussian left ratio. A two-sided exponential law with positive rates likewise satisfies $(S)$ and $(R_-)$, also after adding independent bounded noise.

