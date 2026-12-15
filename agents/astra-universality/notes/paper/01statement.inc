\title[An invariance principle for planar growth]{An invariance principle for planar growth}
\date{}
\maketitle

\noindent\textbf{Proved here.} Theorem~\ref{main} is an implication from five hypotheses on rescaled scores and a profile. The proof includes the comparison that identifies the limiting law.

\smallskip\noindent\textbf{Project drafts.} The comparison adapts the unified draft \citep[Sections C11--C15]{U} and the SPDE draft in Zongrui Yang's directory \citep[Section 65]{SP}. Both are unverified. We give the arguments here and assume no conclusion of either draft.

\smallskip\noindent\textbf{Independent reading.} A \href{https://github.com/nitromannitol/KPZ-universality-history/blob/507c062/checks/astra-universality-invariance-5-6.md}{report on Sections~5--6} at revision 45d78c5 found no error and asked for details supplied in the present text. The other sections and the revised proofs have no independent verification. The accompanying whole-proof check is the author's.
\medskip


\section{A criterion for convergence to the directed landscape}\label{sec:main}
Let $K^n_{s,t}(x,y)$ be a random score for travel from $(x,s)$ to $(y,t)$ in one space dimension, with its deterministic linear part already subtracted. We maximize scores. The arguments are in moving coordinates and may use preliminary units. For instance, for velocity $v$, score shape $f$ and transverse unit $W_n$, write
\begin{equation}\label{raw}
 K^n_{s,t}(x,y)=
 \frac{S(vns+W_nx,ns\,;\,vnt+W_ny,nt)
       -n(t-s)f(v)-f'(v)W_n(y-x)}{H_n}\,.
\end{equation}
Here $S$ can be a path maximum, the negative of a minimum, or a log partition function. Use continuous interpolation when necessary. All field limits use the topology of uniform convergence on compact subsets of $\D=\{(x,s,y,t)\in\R^4:s<t\}$. Write $K^n_t=K^n_{0,t}$ and let $\DL$ be the directed landscape in the convention of \citet[Definition 10.1 and Theorem 10.9]{DOV}.

The test on a spatial profile in this theorem concerns prediction from the left. Add arbitrary deterministic prices to finitely many past heights and take the largest offer. We test the next increment against a bounded function of this offer. The test involves one mean. It prescribes neither a variance nor a family of limiting distributions.

For a function $h$ let $\pin h=h-h(0)$. Write $\bl$ for the supremum of differences of expectations over functions bounded by one with Lipschitz constant at most one. Use the supremum distance on finite products and on continuous functions on a compact interval. We also use $\bl$ between random variables to compare their laws. Two sequences agree \textbf{asymptotically} if this distance tends to zero. For independence compare the joint law with the product of the marginal laws. Write $r^+=\max(r,0)$, $[r]_M=\max(-M,\min(r,M))$. In the following hypotheses every coordinate, duration, test and cutoff is fixed before sending $n$ to infinity.

\subsection{Hypotheses}
\step{1. The scores}
The laws of $K^n$ are tight on $C(\D)$. On finite lists they are asymptotically invariant under common space and time translations. For every finite collection of intervals with disjoint interiors, the corresponding arrays of scores between their two faces are asymptotically independent on finite lists. For $s<t$, $x\leq x'$ and $y\leq y'$,
\begin{equation}\label{ordered}
 \big(K^n_{s,t}(x,y')+K^n_{s,t}(x',y)-K^n_{s,t}(x,y)-K^n_{s,t}(x',y')\big)^+\pto0\,.
\end{equation}
For every $s<l<t$, $x,y\in\R$ and $\eps>0$,
\begin{equation}\label{compose}
 \lim_{A\to\infty}\limsup_n
 \PP\left\{\left|K^n_{s,t}(x,y)
 -\max_{|z|\leq A}\{K^n_{s,l}(x,z)+K^n_{l,t}(z,y)\}\right|>\eps\right\}=0\,.
\end{equation}

\step{2. Bounds at a fixed duration}
Let $u_n(t),w_n(t)>0$ be deterministic. At each $t>0$ these pairs are relatively compact in $(0,\infty)^2$. The cluster pairs $(u,w)$ are bounded above and away from zero locally in $t$. Uniformly over those pairs,
\begin{equation}\label{rough}
 u+w+t/u\longrightarrow0\quad(t\downarrow0),\qquad
 u/t\longrightarrow0\quad(t\to\infty)\,.
\end{equation}
Set $\widehat K^n_t(x,y)=K^n_t(w_n(t)x,w_n(t)y)/u_n(t)$. For some $b>0$, all $t>0$, products $D$ of two unit intervals, $m\geq1$ and $z\geq1$, require
\begin{align}
 \limsup_n\PP\left\{\sup_D\big(\widehat K^n_t(x,y)+b|x-y|\big)>z\right\}
 &\leq C_m z^{-m}\,,\label{boxes}\\
 \limsup_n\PP\left\{\sup_{D\cap\{|x-y|\leq2\}}(-\widehat K^n_t(x,y))>z\right\}
 &\leq C_m z^{-m}\,.\nonumber
\end{align}
The constants are independent of $t,D,z$. In particular no uniform moment bound on the original scores at a microscopic endpoint is required.

\step{3. Spatial dependence}
For some $\alpha\in(0,1)$, $a<\infty$, $r_0\geq1$ and $t_0>0$, use two finite sets $I,J$ of total size $k$ at distance at least $3r$, where $r\geq r_0$ and $0<t<t_0$. Observe on each set the sections
\begin{equation*}
 F_I=\big(\widehat K^n_t(y+\cdot,y)|_{[-r^\alpha,r^\alpha]}\big)_{y\in I}\,.
\end{equation*}
With $F_J$ defined in the same way, require, for every $m\geq1$,
\begin{equation}\label{mix}
 \limsup_n\bl\big(\Law(F_I,F_J),\Law(F_I)\otimes\Law(F_J)\big)
 \leq C_m k^a r^{-m}\,.
\end{equation}
The constants are independent of $t,r,I,J$. Thus one may replace the medium outside disjoint strips, with errors in value and probability. No assumption about the sign of a correlation is needed.

\step{4. A profile}
Let $R_n$ be independent of $K^n$, pinned at zero and tight in $C(\R)$ for local uniform convergence. For each $q\in\R$, $\pin R_n(q+\cdot)$ and $R_n$ agree asymptotically on finite lists. Suppose
\begin{equation}\label{rowmom}
 \sup_{M>0}\limsup_n \E\left[M\wedge\sup_{[0,1]}|R_n|\right]<\infty\,.
\end{equation}
For every $t>0$ let $Y^n_{t,A}(y)=\max_{|x|\leq A}\{R_n(x)+K^n_t(x,y)\}$. For every finite set $I\subset\R$ require
\begin{equation}\label{rowinv}
 \lim_{A\to\infty}\limsup_n \bl\big((\pin Y^n_{t,A})|_I,R_n|_I\big)=0\,.
\end{equation}
For $x_i\leq y<z$ and $p_i\in\R$, $1\leq i\leq j$ with $j\geq0$, write
\begin{equation*}
 M_n(c)=\max\big(\{c\}\cup\{R_n(x_i)-R_n(y)+p_i:1\leq i\leq j\}\big)\,.
\end{equation*}
For all these data and $c,d\in\R$ the prediction test is
\begin{equation}\label{predict}
 \lim_{L\to\infty}\limsup_n
 \left|\E\left[[R_n(z)-R_n(y)]_L\big(M_n(c)-M_n(d)\big)\right]\right|=0\,.
\end{equation}
The clipping may be omitted with uniformly integrable increments. For a backward profile apply all five hypotheses to $K^n_{-t,-s}(-y,-x)$.

\step{5. Nondegeneracy}
For some $c>0$ one of the following two tests holds.
\begin{enumerate}
\item For every sufficiently small $t>0$,
$\liminf_n\PP\{\widehat K^n_t(0,0)\geq c\}\geq c$.
\item We have $\liminf_n\PP\{|R_n(1)|\geq c\}\geq c$, and $w\geq c u^2$ for all cluster pairs at sufficiently small $t$.
\end{enumerate}

\subsection{Result}
The units can be read from a spatial increment and two scalar scores. Let $\ell(X)$ be the unique zero in $a$ of $\E\arctan(X-a)$ for a finite random variable $X$. It exists by strict decrease and the limits at both ends. This location commutes with translation and is continuous for convergence in law, by testing on either side of the zero. Put
\begin{align}
 D_n&=-2\log \E\cos R_n(1),&
 \lambda_n&=\ell(K^n_1(0,0))-\ell(K^n_1(0,1))\,,\label{units}\\
 B_n&=\left(\frac{D_n^2}{4\lambda_n}\right)^{1/3},&
 A_n&=\frac{2B_n^2}{D_n}\,.\nonumber
\end{align}
If a defining expression is undefined or nonpositive, use one for the corresponding unit. We will show that the unmodified expressions work eventually. Write $B$ for two-sided Brownian motion pinned at zero with variance rate two.

\begin{theorem}[Planar invariance principle]\label{main}
Under hypotheses 1 to 5, the unmodified $D_n,\lambda_n$ are eventually positive and bounded above and away from zero. We have
\begin{equation}\label{mainlimit}
 \left(\frac{K^n_{s,t}(A_nx,A_ny)}{B_n},\,
       \frac{R_n(A_n\cdot)}{B_n}\right)
 \tod \big(\DL(x,s;y,t),B\big)\,,
\end{equation}
with independent limits. The convergence is joint in $C(\D)\times C(\R)$. The rough units in hypothesis 2 satisfy $u\asymp t^{1/3}$ and $w\asymp t^{2/3}$ at small $t$, uniformly over the cluster pairs. With $W_n=n^{2/3}$ and $H_n=n^{1/3}$ in \eqref{raw}, if $D_n\to D$ and $\lambda_n\to\lambda$, then one can use the fixed multipliers $B_*=(D^2/(4\lambda))^{1/3}$ and $A_*=2B_*^2/D$.
\end{theorem}

\noindent\proved All statements and proof steps below have this status unless expressly qualified. A hypothesis used in a theorem is local to that implication. The model verifications identify the estimates used to discharge it.

The characterization by \citet[Theorem 1.3]{DZ} supplies the passage from one initial condition at a time to the joint field. A different sufficient criterion based on Brownian scattering is due to \citet[Theorem B]{AL}. The comparison here uses the moment argument for observations on alternating intervals in \citet[Sections C11 to C15]{U} and the estimate against a continuous upper barrier in \citet[Lemma 65.5]{SP}. We give the comparison in full for the one-sided hypotheses above. In particular, the profile test concerns only a conditional mean, the size bound allows a linear loss, and the two preliminary units can be specified separately.

The first point in the proof is that the prediction test gives a martingale. Two independent profiles evolved through the same slab have a difference of bounded variation, by \eqref{ordered}. Their quadratic variations thus agree, even for arbitrarily short slabs. Passing back to the independent profiles makes the quadratic variation deterministic. The second point is to compute the mean growth of tilted Brownian inputs. This fixes the powers of the units and the only terms that survive an exchange of short time intervals. The exchange identifies the entire transition law.

\tableofcontents
