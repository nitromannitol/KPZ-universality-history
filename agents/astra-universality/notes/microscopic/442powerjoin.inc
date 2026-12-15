
\section{Continuation from a finite interval}\label{sec:continue}

The next consequence explains the use of a finite $H$. It also yields local uniformity even if the initial pressure test was given at only one label.

\begin{proposition}\label{extendroom}
Fix the constants in \eqref{room}, with $0<c_0\le1$. There is $H_0$ such that if \eqref{room} holds up to any $H\ge H_0$, it holds at all sizes with these same constants. On open neighborhoods of labels satisfying it at all sizes we have \eqref{curvp}, \eqref{cubicscale} and \eqref{sigmapos} with locally uniform constants.
\end{proposition}
\begin{proof}
Take $\lambda'>0$ from Proposition~\ref{powervariance}, reducing it to have
\begin{equation}\label{reserve}
      1-4\lambda'>3(\beta+\epsilon_0)\,,\qquad
           1/(1-\lambda')<1+\epsilon_1
\end{equation}
with $\epsilon_1$ from \eqref{allsmaller}. Use constants in that proposition and in Lemma~\ref{working} allowing also the weaker constants supplied by the neighborhood argument \eqref{allsmaller}, for $D=1$ there.


\step{An expectation identity below the horizon}
Use all large $t\le H^{1-2\lambda'}$, $n=\lceil t^{1/(1-\lambda')}\rceil$, and in the definitions of Section~\ref{sec:calibration} set
\[
    B=S_n n^{-3\tau/2}\,,\qquad H_y=K^{[B]}_t(y)/s\,,
    \qquad g_t=\sqrt{2\Gamma^H(m)}/\sqrt{R_t}\,.
\]
In particular use one and the same $H_y$ in the function $J_t$ at all the arguments $x$. We can omit the extra candidate, using the preferred trial for the lower bound. The tail bounds and \eqref{JGlocal} hold by Lemma~\ref{working}. Use \eqref{manyret} with the extension described there when we require retained sizes. We claim \eqref{jointilt} holds at zero and on $|x|\le x_0$ for retained sizes, decreasing $x_0$ to be less than one.

Indeed let $m'=m+x a_t$ as in that lemma. By \eqref{allsmaller} and \eqref{reserve} the primed label has \eqref{room} with fixed weakened constants up to a horizon $H'\ge n$. By \eqref{change} or identity the same $B$ is permitted for every $m'$ here, since $C^{-1} n^{-2\lambda'}\le S'_n/S_n\le C n^{2\lambda'}$. Thus we may use the same initial clipped slab and the same clipping on its continuation. The mean comparison \eqref{meanjoin} with this clipping has additional error bounded by
\[
         C n^{-c_2} S'_n\le C n^{-c_2+2\lambda'}s
\]
by \eqref{shortmom}, with $c_2>2\lambda'$ by our choices. For the composition leading to \eqref{finjoin} use the clipped law for all three optimizations, \eqref{meshnear}--\eqref{meshfree} at the primed label, and a sufficiently small power window using the shortened ranges. Choose the window and cell exponents in the proof there small compared to $\lambda'$ and the powers furnished by Proposition~\ref{powervariance}. Its clipped \eqref{priceBM} now gives coefficient $\sqrt{2\Gamma^{H'}(m')}$. To replace this by $\sqrt{2\Gamma^H(m)}$, use \eqref{finiteg} at a size $\lfloor t^{\alpha/8}\rfloor$ with $\alpha$ from \eqref{aglob}, decreased to at most one. Thus the replacement costs at most a negative power of $t$ times the square root of the window size in transverse units, since $R_t\ge c$. Taking the window exponent small enough proves the claim.

In particular the Gaussian test at two stations in Proposition~\ref{gpos} applies by Lemma~\ref{working}. At retained times its negative mean test uses Lemma~\ref{negative} for the clipped matrices (with bottom cutoff comparable to $n Q^{-1/128}$) and \eqref{meshfree}. Thus \eqref{gup} and \eqref{gdown} both hold. Since $R_t\ge c$ everywhere, one retained time suffices to get $\Gamma^H(m)\ge c'>0$ for all large $H$, and at each retained time $R_t\asymp1$. We also have \eqref{secondJ} at these times, by its proof with the clipped initial slab and the two prescribed lower trials from Lemma~\ref{working}.

\step{Absolute units from overlapping comparisons}
We spell out how much of the second difference argument fits below $H$. Use the notation $A_h(m)$ of Theorem~\ref{curvature}, and fix any large retained $r\le H^{1-2\lambda'}$. For constants $\epsilon>0$ small compared to the error exponent $\chi$ in \eqref{jointilt} and $\delta=\alpha\epsilon/4$, put $h_*=a_r r^{-\delta}$. We have, uniformly,
\begin{equation}\label{pricediff}
  |\log A_{zh}(m)-\log A_h(m)|\le C h^\epsilon
             \qquad(h_*\le h\le c_1,\ 1\le z\le2)
\end{equation}
with $c_1$ small and fixed. In fact $h/a_r\ge h^\epsilon$ by \eqref{aglob}, first at $h_*$ and then above it. The first crossing of the upper threshold $h/a_t>h^\epsilon$ as in Theorem~\ref{curvature} therefore occurs no later than $r$ and no later than a fixed power of $1/h$ by \eqref{aglob}. A retained $t$ between thresholds exists by \eqref{manyret}, with $t\ge h^{-1/2}$, using the mark interval ending at or before $H$. At this $t$ the Taylor calculation there applies.


Here a new selection is allowed for each $h$, extending the starting index downwards as in \eqref{manyret}. Use the polynomial range in $1/h$ just specified, ending at its intersection with sizes at most $r$. The constants of the comparisons are independent of this choice: the marking and retention parameters are fixed, and the coefficient comparisons use the same original $V_N(k)$ regardless of the selection.

The fixed annulus bound from Theorem~\ref{curvature} still uses only \eqref{holgrad}, so \eqref{pricediff} gives $A_{h_*}(m)\asymp1$ by summing up to that annulus. Apply \eqref{jointilt} again, now at $r$ itself, with arguments $0,\pm r^{-\delta}$. It gives
\[
       \frac{r a_r^2}{S_r} A_{h_*}(m)=
                J_r''(0)+O(r^{-\delta}+r^{2\delta-\chi})\,.
\]
Consequently $r S_r/W_r^2\asymp1$, and since $R_r\asymp1$ we have
\[
                      S_r\asymp r^{1/3}\,,\qquad W_r\asymp r^{2/3}\,.
\]
Use \eqref{manyret} in $[H^{1-4\lambda'},H^{1-2\lambda'}]$. By monotonicity the lower bound there implies $S_l\ge c H^{(1-4\lambda')/3}\ge c_0 l^{\beta+\epsilon_0}$ throughout $[H,2H]$ for $H\ge H_0$, by \eqref{reserve}. Iterate. The same proof covers real $H$ since all indices used are integers.


\step{Open neighborhoods}
Given \eqref{room} at every length, repeat the finite criterion at $c_0/2$ and the corresponding sufficiently large $H_0$. The finitely many inequalities are strict and persist on a neighborhood since the scales $S_l$ are continuous in the label. This gives \eqref{room} to infinity with common constants there. Apply \eqref{pricediff} down to zero and the remainder of Theorem~\ref{curvature}, with no cap change, to obtain \eqref{curvp}. The coefficient estimates just proved give \eqref{sigmapos} and \eqref{Rbounded} with $H=\infty$. Corollary~\ref{cubic} gives \eqref{cubicscale} everywhere on a slightly smaller neighborhood. By \eqref{finiteg} the coefficient is locally H\"older there as well.
\end{proof}

The finite implication concerns expected values. It does not require sampling a rescaled field. In particular once one has an exponent in \eqref{symmpower} in a direction, no such tests at neighboring labels are required.

