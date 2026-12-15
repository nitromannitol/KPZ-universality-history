\section{Brownian data and the field limit}\label{sec:limit}

It is enough to test a single Brownian input. Here we avoid proving tightness of a spatial profile at a time much longer than the time in the field limit. The expected maxima comparison acts directly on a finite set of prices in the shorter slab.

\subsection{A test of the output}

Take a large integer $t$, $n=\lceil t^{1/(1-\lambda)}\rceil$, and the station grid and $w$ of Section~\ref{sec:calibration}. Take the same sufficiently small $\gamma>0$ as in that section. On this grid use the centered score from station $i$ at zero to $y$ at time $t$. Define
\begin{equation}\label{probe}
 Z_t(i)=\max_{|y-vt|\le n^\gamma w}
   \left\{\frac{K(i,0;y,t)}{t^{1/3}}+
                    \varsigma(m)\B\left(\frac{y-vt}{t^{2/3}}\right)\right\}\,,
\end{equation}
using an independent Brownian motion. At the integer nearest to $vt$ allow also the field value $-n^3$. Take fixed distinct $x_i\in\R$ indexed by $1\le i\le j$, nearest integers $p_i$ to $t^{2/3} x_i$, and real $c_i$.

\begin{lemma}\label{BMtest}
Uniformly over the indicated labels and admissible caps, with $j,x_i,c_i$ fixed,
\begin{equation}\label{output}
   \E\max_i(c_i+Z_t(p_i))=
                  \E\max_i(c_i+\varsigma(m)\B(x_i))+o(1)\,.
\end{equation}
For each $i$ the variables in \eqref{probe} at $p_i$ have uniformly bounded second moments. The maximizing positions in the Brownian coordinates there are tight.
\end{lemma}
\begin{proof}
The moment and localization assertions follow exactly from item 1 and \eqref{JGlocal} in Section~\ref{sec:calibration}, translating the initial station. In these units each translation is bounded by a constant. The near-central clock station exists with exponentially high probability by the interior velocity bound.

Use the uniform $N$ of \eqref{meanjoin}. Compare the expectation
\begin{equation*}
       t^{-1/3}\E\left[
          \max_i\{t^{1/3}c_i+U_{N+t}(p_i)\}
                                      -\widetilde U_N(y_0)\right]
\end{equation*}
in two ways. In this display $\widetilde U_N$ uses the last slab and $y_0$ is nearest to $vt$. By \eqref{priceBM} at horizon $N+t$, \eqref{meanjoin} at zero tilt and \eqref{cubicscale}, it equals the right side of \eqref{output}. Indeed we can subtract the longer free value at zero in place of the continuation at expected cost $o(t^{1/3})$ before division, and the distinct positions have separations comparable to $w$.


Alternatively compose on the grid as in \eqref{finjoin}, now simultaneously from the finitely many starts. The same restriction holds since $|p_i|\le C w$ and the displacement allowed by \eqref{allmove} is $o(n^\gamma w)$. The same approximation holds at each $p_i$, so the errors bound the error for the maximum as well. Use the single offer at $y$ given by
\begin{equation*}
                \max_i\big(t^{1/3} c_i+K(p_i,0;y,t)\big)
\end{equation*}
with the stated extra field value in the correct units. The rounding of only the continuation, the pricing comparison at horizon $N$ and the removal of rounding in the proof of Lemma~\ref{join} apply unchanged. Their errors after division by $t^{1/3}$ are $o(1)$ by \eqref{cubicscale}. Use Brownian scaling and shift the pin in expectation to $vt$. This gives the left side of \eqref{output} up to $o(1)$.
\end{proof}

