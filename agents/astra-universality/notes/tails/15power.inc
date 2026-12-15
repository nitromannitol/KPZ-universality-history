
\section{Power tails at both temperatures}\label{sec:both}
We apply the preceding results to the row estimates in \citet{U}. We use the labels in that manuscript as locators. In particular \texttt{tails:canon} refers to its theorem on intrinsic units. We give the order of the applications since the quantitative estimates on the row there use the field law in those units.

Take a nonconstant real reward law with
\begin{equation}\label{powlaw}
 \PP(\eta>x)\leq C x^{-q_+}\,,\qquad S(x)\leq C x^{-q_-}
 \qquad(x\geq1)\,,\qquad 5<q_+\leq6\,,\qquad q_->5\,.
\end{equation}
Assume $v\in(0,1)$ and, for a maximum, $f(v)<\operatorname{ess\,sup}\eta$. Call these velocities admissible. Let $-m$ be a supporting slope there. Write $s_T=1+b_T^*$. Consider the following tests,
\begin{align}
 s_T&\geq c T^\beta\quad\text{for large }T,\quad \beta>1/(q_+-2)\,,\label{powertest}\\
 q(b)+q(-b)&\geq c b^r\quad\text{for small }b>0,\quad 1\leq r<q_+-3\,.\label{qtest}
\end{align}
Each test requires some such exponent and $c>0$.

\begin{theorem}\label{both}
For either choice of operation, under \eqref{powlaw} the two tests are equivalent at each admissible $v$ and supporting slope. When they hold the supporting slope and contact are unique, and the conclusions of Theorem~\ref{rate} apply, with the joint field and stationary surface of Theorem~\ref{row} and Corollary~\ref{surface}. In particular all the fixed conventions converge locally uniformly with the same fixed multipliers. This holds at Lebesgue almost every admissible velocity. It holds at every admissible velocity if $\E(\eta_+)^\alpha<\infty$ for all $0<\alpha<6$ and $\E(\eta_-)^{q_-}<\infty$ for some $q_->5$.
\end{theorem}

For the kernels this is the implication from the growth test of Theorems \texttt{tails:single} and \texttt{tails:lowerheavy} of \citet{U}. Our verification uses their estimates through the spatial Brownian limit, then Theorem~\ref{row}, then their quantitative estimates for changing one site, and finally Lemma~\ref{hrow} and Theorem~\ref{rate}. The field in intrinsic units is identified by the same planar invariance principle \citep[Theorem 1.1]{CLT} as in the other applications. The project estimates are mathematical inputs from research manuscripts.

\subsection{A lower test and the spatial row}
In \texttt{tails:pressure} the pressure and velocity conventions agree with \eqref{shape}. That proposition gives \eqref{powertest} from \eqref{qtest} when both tails have exponent $q_+$. For the separate exponents use the first paragraph of the proof of \texttt{tails:lowerheavy}. In this use of the proposition the upper bound on the pressure change is obtained by restoring the ceiling in the repeated slab argument. The floor in the trial contributes at most $C T A^{1-q_-}=o(A)$ for $A\geq c T^{1/4}$. The pressure upper estimate at $b=c A/W$ and the width bound $W\leq C A^2$ force $A^{1+r}\geq c'T$, whenever $T A^{2-q_+}=o(1)$. In particular take $A=s_T+T^\beta$ with
\begin{equation*}
 1/(q_+-2)<\beta<1/(1+r)\,.
\end{equation*}
The auxiliary term is negligible, giving the first test with exponent $1/(1+r)$. Here the initial $1/4$ lower bound and the width upper bound in that proposition only require the finite second moment for the projection and the first moment estimates in Section~\ref{sec:units} in addition to the insertion estimate on the bounded approximations.

First suppose for some $5<\rho<6$ that
\begin{equation}\label{sympower}
 \PP(|\eta|>x)\leq C x^{-\rho}\quad(x\geq1)\,,\qquad
 s_T\geq c T^\beta\,,\quad\beta>1/(\rho-2)\,.
\end{equation}
This includes \eqref{powertest} with $q_-\geq q_+$ on decreasing $q_+$ slightly. Choose $\gamma_0$ strictly between $1/(\rho-2)$ and $\min(\beta,1/3)$. Then \eqref{volume} holds and $a_T/s_T\to1$.

The following are the row inputs from \citet{U}, all before \texttt{tails:canon}.
\begin{enumerate}
 \item Use the proof of \texttt{tails:single} under its first condition, from \emph{Constructing the row} through the bracketing of the gaps. This gives the unique supporting slope and contact and stationary differences with mean spatial slope $m$, time decrement $P(m)$ and the departure recursion. The departure row is a function of rewards on its own and later layers, by the convergence of the point-target differences in probability there. Thus for its potential $H^{\rm dep}$ the differences of $H_s(i)=H^{\rm dep}_s(i)-\eta_{[s,i]}$ use only later layers by the recursion. This gives \eqref{rec}, including the independence in that hypothesis.
 \item Use \texttt{tails:rowvar} in Proposition \texttt{tails:maxrow} and \texttt{tails:increment} in the proof of \texttt{tails:compact}. Their application at the specified label is in the paragraph \emph{Boundary terms and scales} of \texttt{tails:single}. They give for the centered departure row $Y$ pinned at zero
 \begin{equation}\label{uy}
 \left\|\max_{|j|\leq n}|Y(j)|\right\|_p\leq C\sqrt n\,,\qquad
 c\leq V_Y(l+1)-V_Y(l)\leq C\quad(l\geq1)
 \end{equation}
 for some $p>2$, reducing $p$ below $\rho$ as needed. Subtracting two site rewards changes an increment by a bounded amount in $p$-norm. Thus the second norm of an arrival increment is at least $c'\sqrt n$ for large $n$. Interpolation between first and $p$th moments gives \eqref{moment}.
 \item Use Theorem \texttt{tails:brownian} in its fixed-label form, with the comparison chord of \texttt{tails:single} up to the paragraph on power errors. Along each sequence of durations, the departure row scaled by $s_T$ in height and by the width of \texttt{tails:alltimes} in space has a further subsequential Brownian limit of deterministic positive rate, by that theorem and the compactness of \texttt{tails:compact}. This width is comparable to $s_T^2$. Since $s_T$ increases to infinity with bounded increments by subadditivity of $b_h$, at every large spatial scale $r$ we may take $T$ first reaching $s_T^2\geq r$. Select a subsequence with the ratio of the width to $r$ convergent. Brownian scaling and spatial reflection therefore give the Brownian test in \textbf{I} on every sequence, also for the arrival row. Indeed the largest absolute reward among $O(r)$ sites divided by $\sqrt r$ vanishes in probability.
\end{enumerate}


\subsection{Passing from intrinsic to fixed units}
Under \eqref{sympower}, the preceding verification gives Theorem~\ref{row}. Its conclusion and Corollary~\ref{canon} give all the assertions of \texttt{tails:canon} needed below. Indeed the variance in $C_T$ can be taken on departure differences. The scales $A_T,C_T$ then agree with the height and width in that theorem and \eqref{quad} is the pair of quadratic limits there. For every endpoint convention the uniform test follows from $T a_T^{2-\rho}\to0$, including for departures. This also gives the corresponding joint law with the centered stationary potential.

We next use the horizontal comparison of that manuscript for the departure row $Y$. In Lemma \texttt{tails:horizlemma} take the first station of a list, and apply \texttt{tails:multigap} with the test $\Phi$ of \eqref{hstep} and normalization $\sqrt n$. The measures $\nu_{1j}$ are the expected horizontal triangle areas for the corresponding pair pushed forward by all the changed outputs, centered and pinned as in $Y(\mathbf i)$ and divided by $\sqrt n$. Areas are nonnegative and their masses are $c(i_j-i_1)$ by that lemma. Increasing the first gap by one moves the first station left by one. In consecutive gap coordinates the operator $D_i$ of that calculation differentiates with respect to height $i$, and for the first station all signs against the others are negative. This gives \eqref{hstep}.

For \eqref{hclose} use Theorem \texttt{tails:decorr} with the exponent choices in \emph{Power errors} of \texttt{tails:single}. Here the duration index is $N$, and $W_N,S_N$ in this paragraph denote the width and height of the comparison there, so
\begin{equation*}
 W_N\asymp S_N^2\asymp a_N^2=N^{2/3+o(1)}\,.
\end{equation*}
The comparison concerns spacings $W_N N^{-2d}\leq l\leq W_N N^{-d}$ for a fixed small $d>0$. The mean masses of two such pairs differ by $O(N^{-c})$. The comparison with the ordinary pinned row, including evaluation on the changed heights, gives bounded Lipschitz error $O(N^{-c})$ on dividing by $S_N N^{-d}$, uniformly in the finite list in $[-C W_N,C W_N]$. These are the only estimates used after \texttt{tails:canon}.

Take the first dyadic $N$ for which $W_N N^{-d}\geq4n$. It is between two fixed positive powers of $n$ and $W_N N^{-d}\leq Cn$ by comparability and subadditivity of $a_N$. Hence for some $\xi>0$ the band contains $[n^{1-\xi},2n]$, and $S_N N^{-d}\leq\sqrt n$ for large $n$. Rescaling the test down in Lipschitz norm and decreasing $\xi$ gives \eqref{hclose} in both parts. Lemma~\ref{hrow} gives \eqref{approx} for the departure row and then for the arrival row. Theorem~\ref{rate} proves the fixed-unit assertions under \eqref{sympower}. In particular the new pressure asymptotic gives \eqref{qtest} with $r=2$.

\subsection{Different tail powers}
It remains to handle \eqref{powertest} when $q_-<q_+$. The relevant application of Section~\ref{sec:drift} here needs only finitely many time scales at once. We give the uniformity details.

\begin{lemma}\label{vary}
Let the nonconstant law, $m,v$ and the row vary with a sequence of horizons $T\to\infty$. Suppose that for some $\gamma_0\in[1/4,1/3]$,
\begin{enumerate}
\item the hypotheses \eqref{tails}, \eqref{contact}, \eqref{rec}, \eqref{moment} hold uniformly, including the accompanying row conditions, with $m$ bounded and $v$ in a compact subinterval of $(0,1)$,
\item at each $h=\lfloor tT\rfloor$ with fixed $0<t\leq1$ we have \eqref{volume} at $h$ in place of $T$, and $\liminf_T b_h^*/a_h\geq c_0$ with $c_0>0$ independent of $t$,
\item every subsequential limit of the reflected row at scale $a_T^2$ is Brownian with deterministic variance rate.
\end{enumerate}
Uniformity includes a common positive gap in \eqref{contact}, uniformly bounded first absolute moments, a common upper tail bound $o(u^{-5})$ and a common onset and lower bound in \eqref{moment}. Then for each fixed integer $n\geq1$,
\begin{equation}\label{varyratio}
 \liminf_{T\to\infty} a_T/a_{\lfloor T/n\rfloor}\geq c n^{1/3}
\end{equation}
with $c>0$ independent of $n$.
\end{lemma}
\begin{proof}
At the indicated horizons the constants in Sections~\ref{sec:strip}--\ref{sec:width} are uniform. Indeed \eqref{implied} uses only the bounded label, a fixed positive lower probability of a reward above a fixed level and \eqref{moment}. Markov's inequality gives the stated probability bound by the uniform first moment. The counting and restoration errors tend to zero by \eqref{volume} at the horizon being studied. The pressure repetition at this horizon fixes the particular law before sending the number of repetitions to infinity. In the proof of Proposition~\ref{squares}, the lower bound $c_0$ gives common limiting bounds for $W/a_h^2$ at the fixed fractions. Otherwise select fractions $t_i$ with lower limiting width ratio tending to zero, then a diagonal sequence of horizons on which the errors from \eqref{volume} at these fractions vanish and $b_h^*/a_h\geq c_0/2$. Use successively larger finite lists of rational $\delta>0$ in that equation, enough by monotonicity of the supremum in $\delta$. The same contradiction applies on this sequence.
The Gaussian convergence at every fixed fraction of $T$ follows along subsequences by rescaling the same row, since $a_{\lfloor tT\rfloor}/a_T$ is bounded below at each fixed $t$ by subadditivity. Apply Lemmas~\ref{pinning} and~\ref{curmean} at lengths $T$, $h=\lfloor T/n\rfloor$ and $j h$, $1\leq j\leq n$. A bounded change to a length has no effect on the assumptions by subadditivity and monotonicity. The proof of \eqref{splitF} uses just these lengths. The common bounds on the two second derivatives give \eqref{varyratio} as in Proposition~\ref{equal}.
\end{proof}


\begin{proof}[Completion of the proof of Theorem~\ref{both}]
Assume \eqref{powertest}, decreasing the two exponents if needed so that $5<q_-<q_+<6$ and retaining a strict margin in \eqref{powertest}. Take $3<x<q_+-2$ with $1/x<\beta$. In the proof of \texttt{tails:lowerheavy} use the two-sided clipping at $R_*=s_T^{1-\alpha}$, with $\alpha>0$ sufficiently small there. Keep the tilt fixed, taking a contact for the clipped law and computing all quantities with the corresponding clipped pressure. Denote the running scale for this law by $s_{*,h}$, allowing $h$ to vary. We need the following three inputs from that proof.
\begin{enumerate}
 \item By \texttt{tails:floorcompare},
 \begin{equation*}
  s_{*,h}\asymp s_h\quad(h\leq T)\,.
 \end{equation*}
 Indeed $s_T\leq R_*^{1+2\alpha}$ for $\alpha<1/2$.
 \item Use the row estimates \texttt{tails:rowvar} and \texttt{tails:increment} up to the end of \emph{The adverse square} there. They give \eqref{uy} with common constants for these clippings. The departure rows at the clippings exist by the bounded case of \texttt{tails:direction}. The change to arrivals again gives the required uniform moments and nondegeneracy. Contact velocities stay in a compact interior interval and the strict gap from the axis rates stays uniform by \eqref{shape}, continuity under clipping and the strict axis comparison in Section~\ref{sec:units}.
 \item Use the proof of \emph{Identification and removal of the cutoff} there only up through the verification of the inputs to \texttt{tails:brownian}. It gives Brownian subsequential limits at horizon $T$ for these laws. The upper cutoff is smaller than $s_{*,T}$ by a power, and the width is comparable to $s_{*,T}^2$. Thus after the endpoint change and rescaling, the third test of Lemma~\ref{vary} holds.
\end{enumerate}
These inputs precede the use of the field law to determine ratios in that proof. At $\gamma_0=1/4$ and $h=\lfloor tT\rfloor$, $0<t\leq1$, we have $a_{*,h}\sim s_{*,h}\geq c h^{1/x}$ by the first comparison, since $x<4$. Here $a_{*,h}$ denotes \eqref{height} for this clipped law. Hence \eqref{volume} holds at each such $h$ with bound $C_\delta h a_{*,h}^{2-q_+}=o(1)$. The lower height fraction in Lemma~\ref{vary} tends to one. Apply \eqref{varyratio} and transfer back by the first comparison. For each fixed integer $n>1$,
\begin{equation*}
 \liminf_{T\to\infty}s_T/s_{\lfloor T/n\rfloor}\geq c n^{1/3}
\end{equation*}
with $c>0$ independent of $n$. Fix $1/(q_--2)<\beta'<1/3$ and take $n$ large with $c n^{1/3}>n^{\beta'}$. Iteration for all sufficiently large $T$ gives $s_T\geq c' T^{\beta'}$. Thus \eqref{sympower} holds with $\rho=q_-$, proving the remaining case.

Finally the almost-everywhere assertion follows from Proposition \texttt{tails:pressure} with the smaller tail exponent, which gives $s_T\geq c_v T^{1/3}$ at Lebesgue almost every admissible velocity. For the last assertion of the theorem, Theorem \texttt{tails:volume} gives $s_T\geq c T^{1/4+\delta}$ for some $\delta>0$ at each such velocity. Its hypotheses on the two tails are a positive tail of order strictly above two and a negative tail $o(u^{-4})$. Now take $q_+$ sufficiently close to six for \eqref{powertest}. The velocity in this argument is fixed before taking the limit.
\end{proof}

