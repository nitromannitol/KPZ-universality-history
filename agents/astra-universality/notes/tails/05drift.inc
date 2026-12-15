
\section{The mean with a small tilt}\label{sec:drift}
For this section assume \textbf{I}. Take a sequence $T\to\infty$ on which the unreflected spatial row at scale $a^2$ in units $a$ converges to a Brownian motion $G$ of variance rate $d$. By \eqref{moment} there are common bounds $0<c\leq d\leq C$. At another scale whose ratio to $a$ stays bounded above and away from zero we have the same convergence by rescaling, taking subsequences with converging ratios. Throughout the section use a fresh independent $G$ with this fixed rate. Put $l_T=\lfloor vT\rfloor$ and define a random action on continuous functions $f$ by interpolating
\begin{equation}\label{action}
 Y_T(f)(i/a^2)=\frac1a\agg_j\{K([0,i],[T,j])+a f((j-l_T)/a^2)\}\,.
\end{equation}
Write $\pin f=f-f(0)$, $G_u(x)=G(x)+ux$ and $F_T(u)=\E Y_T(G_u)(0)$.

\begin{lemma}\label{pinning}
There is $b>0$ independent of the sequence with the following properties for $|u|\leq b$.
\begin{enumerate}
\item The scalar outputs $Y_T(G_u)(0)$ are uniformly integrable and their upper limiting absolute tails are bounded by $C e^{-cz}$ for $z\geq1$.
\item For inputs $G+\phi$ with deterministic $\phi(0)=0$ and $\Lip(\phi)\leq b$, the outputs are tight on compacts. On each compact set of arguments $y$ they can be computed by restricting to paths within distance $R a^2$ of the moving coordinate $ya^2$, with supremum error vanishing in probability as first $T$ then $R$ tend to infinity. The statements are uniform over these functions.
\item If $u_T\to u$, $|u_T|\leq b$, then $\pin Y_T(G_{u_T})\tod G_u$.
\end{enumerate}
\end{lemma}
\begin{proof}
The argument for the drift is the change of measure of \citet[proof of Lemma 3.3]{CLT}. We justify compact restriction here without tightness of the field. By Lemma~\ref{upper} and Proposition~\ref{squares} use moving diameter cost $4b$ per unit $a^2$, in score units $a$, choosing $b$ small. At a single argument use also the preferred trial $c_T$ at bounded distance in those units. Its negative part has the integrable decomposition \eqref{neglaw} with $s=a$, hence also the tail estimate \eqref{link}. Gaussian oscillations of distance $j+1$ in either direction have tail at $z+b j$ at most
\begin{equation*}
 C\exp\big(-c_b (z+j)^2/(1+j)\big)
\end{equation*}
by Brownian reflection \citep[Section 3, proof of Lemma 3.1]{CLT}. Sum over $j\geq0$. This proves assertion 1, also for $G+\phi$ as in assertion 2, after subtracting the input at the output location. It proves confinement there with upper limiting failure probability $C e^{-cR}$ for contributions beyond $R$ to come within one scaled unit of the full score. The estimates allow translations of the location. Spatial interpolation costs at most a test at both neighboring sites, together with the Brownian oscillation over one mesh spacing.

For uniformity in the output location on compacts, first use the centered stationary input $X(x)$ at the same scale in the unreflected orientation. The pinned output has its exact law by \eqref{opt}. The unpinned value at zero is tight by the preferred trial and the penalty, using the row estimate in the proof of \eqref{freezero} with $W\asymp a^2$. Thus the outputs are tight including their lower tails on each compact. The diameter bound of Lemma~\ref{upper} is already uniform in the starting cell. The row oscillation bounds give the same confinement in probability as there, on every compact set, since these are covered by boundedly many cells. For $G+\phi$, use the stationary trial confined at some large fixed radius as a lower bound, paying the supremum of the input difference on a compact set. This gives a uniform lower tail in probability and then confinement with arbitrarily high probability at a larger radius by the diameter bound. The operation on restricted input values is 1-Lipschitz in supremum norm. Couple $X$ to $G$ with error tending to zero in probability on compact sets, independently of the slab. It follows that $\pin Y_T(G)\tod G$. For Lipschitz shifts on a bounded interval, one may approximate $\phi$ uniformly by piecewise linear functions of the same Lipschitz bound, constant outside the interval. The density of $G+\phi$ relative to $G$ for these shifts has second moment at most $\exp(2R b^2/d)$ on $[-R,R]$, by multiplying normal densities of the independent increments. For a given oscillation threshold and failure probability take a restriction to a sufficiently large terminal interval $[-R,R]$ whose error is below one eighth that threshold with the desired probability, uniformly for the allowed shifts. Approximate the shift there within one eighth the threshold as above. The two unrestricted outputs thus differ by at most three eighths the threshold with high probability, by confinement for each input. For this fixed $R$, Cauchy--Schwarz with the density bound transfers tightness of the unrestricted zero-drift outputs to the unrestricted outputs for all the approximating shifts. This gives the modulus and boundedness in probability for the original shifts. This proves assertion 2.

For the pinning with drift fix a positive integer $L$ and multiply the input law by
\begin{equation*}
 Z_{\rm in}=\exp\{u_T G(L)/d-u_T^2 L/(2d)\}\,.
\end{equation*}
This adds the drift $u_T$ on $[0,L]$ and a constant shift on each outer ray. Let $Y=Y_T(G)$ under the original law, and let $Z_{\rm out}$ be the same expression with $Y(L)-Y(0)$ in place of $G(L)$. Under $Z_{\rm in}$ the expected absolute log ratio is bounded by a constant independent of $L$ and large $T$ by the single-site bounds just proved. For continuous $0\leq f\leq1$ on the pinned outputs and $M>0$ this gives
\begin{equation*}
 \E[Z_{\rm in} f]\leq e^M \E[(Z_{\rm out}\wedge A) f]
               +C/M+\E[Z_{\rm in}\ind_{\{Z_{\rm in}>A\}}]\,.
\end{equation*}
Take $T\to\infty$, then $A\to\infty$ at fixed $L,M$. The truncated expectation converges by the zero-drift output convergence. After removing its truncation, the limiting weight adds drift $u$ to the Brownian output on $[0,L]$. This step needs no exponential moment of a lattice output.

Use for $f$ the absolute deviation, divided by two, of the empirical mean of a bounded 1-Lipschitz test on successive pinned intervals of fixed integral length from its expectation for $G_u$, taking tests bounded by one. Let $L$ run through multiples of that length. The weighted limiting mean deviation tends to zero by independence of the Brownian increments. Thus the input-weighted deviation vanishes as first $T$, then $L$, then $M$ go to infinity. On a block at distance at least $R$ from both ends the full drift can replace the added drift by compact confinement, with errors tending to zero as $R$ grows, uniformly in the block. This uses only estimates after subtracting the height at the block origin. With full drift all pinned block laws agree up to lattice rounding by translation, with vanishing rounding error by tightness. The fraction of blocks within $R$ of the two ends vanishes at each fixed $R$. Consequently the single pinned block law converges to the claimed drifted Brownian law. Translating an interval containing a prescribed compact set and repinning at zero proves assertion 3.
\end{proof}


\begin{lemma}\label{curmean}
The functions $F_T$ are relatively compact locally uniformly on $(-b,b)$. Every limit $F$ has $F(0)=0$, and on $[-b/2,b/2]$ is three times continuously differentiable with
\begin{equation}\label{boundsF}
 \max_{0\leq j\leq3}\sup |F^{(j)}|\leq C\,,\qquad F''(0)\geq c>0\,.
\end{equation}
The constants are common to all sequences.
\end{lemma}
\begin{proof}
The functions are convex and bounded on $[-b,b]$ by Lemma~\ref{pinning}, giving compactness away from the ends by secant bounds. The unpinned outputs at zero for $G$ and the centered stationary row differ by $o_{\PP}(1)$ under the coupling in that lemma. The latter are uniformly integrable by the estimates following \eqref{freezero}, using $W\asymp a^2$, and have mean zero by \eqref{rec}. Thus $F(0)=0$.

Here are details justifying differentiation in the limit in spite of the tails at finite scales. Use inputs restricted to $[-L,L]$ in \eqref{action} at zero, for all dyadic $L$ larger than a common constant that includes the two extreme trials in $I$ and $c_T$ by \eqref{pbd} and Proposition~\ref{squares}. As functions of continuous inputs in the supremum norm these maps are 1-Lipschitz, with tight values at the zero input by the preferred trial and Lemma~\ref{upper}. Take a joint subsequential limit on countable dense sets, extending by this Lipschitz bound. Joint convergence of evaluations at independent Brownian inputs with continuous deterministic shifts follows by approximating the inputs in probability by finite lists. The limiting functions have their values bounded below by the limiting trials and above by the limit of the linearly penalized envelope. More explicitly, include in the convergence the two extreme scores, the preferred score, their positions and the random upper bound in \eqref{charge} with coefficient $4b$ in the new units. The extreme scaled positions remain at least $c>0$ apart and in a common bounded interval. All three scores and the upper bound have exponential tails in the limit by \eqref{link} and Lemma~\ref{upper}. For the upper envelope use the maximum plus $\log(T+1)/a$. These comparisons hold simultaneously for all continuous inputs by approximation. Free restrictions with increasing $L$ are nested. Their limiting values for $G_u$ agree at $L$ and $2L$ except with probability $C e^{-c L}$ for $|u|\leq b$. Indeed by the envelope and Brownian reflection, except with this error each additional terminal point beyond $L$ is below the preferred trial by at least one scaled unit. The relative error of summing these terms tends to zero. All limiting values have uniformly bounded moments of every order. Their expectations tend to $F(u)$ by confinement and uniform integrability, also for the restricted values, which include the preferred trial.

At fixed $L$ integrate the limiting map at $G$ against the density
\begin{equation*}
 \exp\big(u(G(L)-G(-L))/d-Lu^2/d\big)\,.
\end{equation*}
The first three derivatives of the density divided by itself have second norms under the shifted law at most $C_j L^{j/2}$ by the normal density, justifying differentiation. Use radius $2L$ for the difference of two successive restrictions. By the fourth moment and the coincidence estimate the differentiated differences are bounded by $C_j L^{j/2}e^{-cL/4}$. This gives the upper bounds of \eqref{boundsF} by summation.

For the lower bound use the contraction in \citet[proof of Proposition 3.4]{CLT}. Choose $L_0$ fixed so the extreme trials lie in $[-L_0,L_0]$ and put $\psi(x)=\max(-L_0,\min(x,L_0))$. At every restriction the symmetric second difference at zero can only decrease on replacing $ux$ by $u\psi(x)$. For maxima, pair the two choices of input sites and compare the absolute differences of the perturbation. For the polymer, the product of sums pairs the two exponentials into a hyperbolic cosine of the difference. Write
\begin{equation*}
 G=G^\perp+N\psi\,,\qquad N=(G(L_0)-G(-L_0))/(2L_0)\,.
\end{equation*}
The residual is independent of $N$ and the variance of $N$ is $d/(2L_0)$. At the limiting restrictions, before averaging $N$, the expectation over $G^\perp$ and the slab is a convex $L_0$-Lipschitz function $f(x)$ of the coefficient $x$ of $\psi$. The two trials imply
\begin{equation*}
 f(M)+f(-M)-2f(0)\geq c M-C
\end{equation*}
for all $M>0$ with uniform constants. Indeed use the rightmost trial at $M$, the leftmost at $-M$, and the moment bound for the envelope with the residual input at zero coefficient. For a large fixed $M$ the measure $f''$ therefore has mass at least $c/2$ on $[-M,M]$ by integration against $(M-|x|)_+$. Convolution with the normal density gives second derivative bounded below by a common positive constant on $[-1,1]$. Apply this lower bound to symmetric differences for the original directions, then let the restriction grow and the difference step tend to zero.
\end{proof}


\begin{proposition}\label{equal}
For every fixed integer $n\geq1$, along every sequence tending to infinity the limit points of $a_{\lfloor T/n\rfloor}/a_T$ lie in $[c n^{-1/3}, C n^{-1/3}]$, with common constants. Every limiting function of Lemma~\ref{curmean} satisfies $F'(0)=0$.
\end{proposition}
\begin{proof}
Write $h=\lfloor T/n\rfloor$. Subadditivity bounds the ratio between $1/(n+1)$ and one. Extract a subsequence with $a_h/a_T\to r$ and $F_T\to F$, $F_h\to F_0$ as in Lemma~\ref{curmean} using the same Gaussian rate. We claim that
\begin{equation}\label{splitF}
 F(u)=n r F_0(ru)\qquad(|u|< b/2)\,.
\end{equation}

Split the evolution into $n$ pieces of duration $h$, with the bounded remainder at the starting end of the evolution in lattice time, meaning the end where the output is read. Use a moving pin at each cut, advancing by $l_h$ on each full piece and by $\lfloor vj\rfloor$ for a remainder of $j$ steps. The final pin differs from $l_T$ by $O(n)$ sites. Changing it in the terminal Gaussian input has vanishing effect on the scaled mean, since translating the input grid and subtracting its value at the new pin preserves the Gaussian increment law and changes the mean by $O_b(n/a_T^2)$ in these units.

With the value at each pin subtracted, the input to a full piece in its own units converges to $G_{r u}$. Indeed for the last piece this follows by Brownian scaling. For each other piece the input is the output of a suffix of length $j h$, $1\leq j<n$. Apply Lemma~\ref{pinning} to this suffix in its units, with tilt $u a_{jh}/a_T$. The ratio stays in $[1/(n+1),1]$, and changing a pin by $O(n)$ sites after subtraction preserves convergence. Convert to the piece units by Brownian scaling, passing to convergent ratios. Independence from the piece follows from the disjoint layers.

We justify substitution in the mean. At a pin the value change in a piece, divided by $a_h$, is uniformly integrable as the difference of two suffix values. Each uses the full Gaussian terminal input and has the first estimate of Lemma~\ref{pinning} with bounded scale ratios. The bounded misalignment of pins only adds a Gaussian increment over $O(n)$ sites. The aggregate for the change can be restricted to cut sites at distance at most $R a_h^2$ from their pin at vanishing scaled loss in probability as $R$ grows. This follows from confinement for the whole suffix including the piece, since its height unit divided by $a_h$ is bounded for fixed $n$. On the compact cut the 1-Lipschitz property and independence allow replacement in law by the Gaussian input of tilt $u a_h/a_T$, with vanishing error in bounded Lipschitz distance. This replacement also localizes and has uniformly integrable change, so the expectation of each change in piece units is $F_h(u a_h/a_T)+o(1)$. The bounded remainder has vanishing scaled change by tightness of the pinned suffix on compacts and the fixed number of new rewards. For its mean use uniform integrability of the two suffix values as above. Summing proves \eqref{splitF}.

Differentiate twice at zero. By \eqref{boundsF},
\begin{equation*}
 c\leq n r^3\leq C\,.
\end{equation*}
To bound the first derivative on a given sequence take $nT$ for the longer duration and extract again at each fixed $n$. The absolute derivative of the new limiting mean at zero is $n r^2|F'(0)|\geq c n^{1/3}|F'(0)|$ by \eqref{splitF}. It is bounded independently of $n$, so $F'(0)=0$.
\end{proof}

\begin{corollary}\label{sides}
Under \textbf{I}, there are $b_0>0$, $C<\infty$ such that for all large $T$ and either prescribed sign there is probability at least $b_0$ that some $j$ satisfies
\begin{equation}\label{rightleft}
 b_0 a_T^2\leq \pm(j-vT)\leq C a_T^2\,,\qquad K_T(j)\geq-C a_T\,.
\end{equation}
\end{corollary}
\begin{proof}
Take a subsequential limit as in Lemma~\ref{curmean}. Equations \eqref{boundsF} and $F'(0)=0$ give $F(\pm u)-F(0)\geq c u^2$ at a common small fixed $u>0$. The corresponding random differences have uniformly integrable absolute values and exponential upper limiting tails with common constants by Lemma~\ref{pinning}. Thus each exceeds $cu^2/2$ with probability bounded below for large $T$, using first a large fixed truncation. Take a maximizing site in the tilted expression, at loss at most $\log(T+1)/a_T$ in the polymer. Relative to the untilted output the gain cannot exceed $\pm u(j-l_T)/a_T^2$ plus that loss. Confinement, the lower trial and the Brownian oscillation place this site within a fixed multiple of $a_T^2$ and its unpriced score above $-C a_T$, losing less than half the probability. Common limiting constants give the assertion on all sequences by subsequence selection.
\end{proof}

