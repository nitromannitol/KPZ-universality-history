
\subsection{Finding the scale without a limiting distribution}

We give a scalar version when the response to a random
boundary price is available. Write $\B$ for an independent
two-sided standard Brownian motion pinned at zero and
$[x]_L=\max(-L,\min(x,L))$. Use either orientation of
the score, fixed throughout. Set
\begin{equation}\label{tcal}
 M_n(D,R)=\max_{|x|\le R}
                \{Y_n(0,0;x,1)+\sqrt D\,\B(x)\}.
\end{equation}

\begin{corollary}\label{tcalibration}
\proved Under \textup{(S,I,T)} and a uniform positive
lower bound on $\PP\{Z_n>c_0\}$ for some $c_0>0$ and
all large $n$, \textup{(N)} is equivalent to existence
of a $D>0$ such that
\begin{equation}\label{tzeromean}
 \lim_{L\to\infty}\limsup_{R\to\infty}\limsup_n
               |\E[M_n(D,R)]_L|=0 .
\end{equation}
Then $D=2H^2/A$.
\end{corollary}
\begin{proof}
The positive lower bound passes to all limits with
threshold reduced by half. By Theorem~\ref{tidentify}
all limits are landscapes in possibly different units.
Their multipliers $H$ are bounded above and away from
zero by tightness and the positive lower bound,
using the common unbounded one-point law before
multiplication. The same holds for $A=\sqrt{H/\lambda}$.
Pass on each subsequence to such a limit for fixed
$L,R$. Removal of $R$ and then $L$ for these limits
is uniform in their units. Indeed
\eqref{tcell} summed over the integer cells leaves a
negative quadratic upper bound plus a variable with
uniformly bounded second moment, and the trial at
zero gives a lower bound with the same moment control.
For the input use the Brownian bound by a random
constant plus $|x|$, as in M, Section 37.

At the variance $2H^2/A$ the resulting mean is
zero by Brownian invariance, composition and scaling
\citep[Lemma 4.1 and its proof]{IP}. The mean is
strictly increasing in $D$. To see this add an independent
Brownian motion of the difference of variances.
Condition on everything but this new input. Compare
an old maximizing site and a site one unit to its
right. The conditional expectation of the new maximum
at these two sites strictly exceeds the old value,
since the added increment has full support and the
added value at the first site has mean zero. One may
take the leftmost old maximizer, measurable by testing
maxima on compact intervals with rational boundaries.
This proves uniqueness of the zero. Thus
\eqref{tzeromean} fixes $D$ for every limit, and so
fixes both multipliers. The equivalence follows from
Theorem~\ref{tmain}.
\end{proof}

