
\section*{A Lindeberg question}

\textbf{Proposed assertion for arrays (false).}
On a planar network with one space coordinate and ordered time layers, update each height by combining the incoming heights plus their scores, using a maximum or the logarithm of a sum of exponentials. In experiment $n$ let the local score vectors $X_{n,z}$ be independent over sites $z$, with laws allowed to depend on $n,z$. Require genuine local randomness and an interior direction $v$ away from flat or saturated directions. For every $R,\epsilon>0$ put
\begin{align*}
 D_n(R)&=\{(x,t):|t|\le Rn,\ |x-vt|\le R n^{2/3}\}\,,\\
 p_{n,z}(\epsilon)&=\PP\{\|X_{n,z}\|_\infty>\epsilon n^{1/3}\}\,.
\end{align*}
Is the single condition
\begin{equation}\tag{L}\label{Lindeberg}
                  \sum_{z\in D_n(R)}p_{n,z}(\epsilon)\longrightarrow0
                   \qquad (R,\epsilon>0)
\end{equation}
sufficient for locally uniform convergence in law of the centered scores to the directed landscape in deterministic units of time $n$, space $n^{2/3}$ and height $n^{1/3}$? Is it necessary under uniform negligibility $\max_{D_n(R)}p_{n,z}(\epsilon)\to0$?

\medskip
\textbf{What holds.} Independence gives an exact interpretation. The probability that any input in the box exceeds the indicated size lies between $1-\exp(-\sum p_{n,z})$ and $\sum p_{n,z}$. For one fixed law on the unit lattice \eqref{Lindeberg} is therefore equivalent to
\[
                      u^5\PP\{\|X\|_\infty>u\}\longrightarrow0\,,
\]
by the count of sites and taking $n=\lfloor u^3\rfloor$ for the reverse implication.

For steps $(0,1),(1,1)$ with a real reward paid on arrival, the converse holds without uniform negligibility. It needs only tightness in the locally uniform topology after centering by a plane of bounded slopes, or by any deterministic function with changes $o(n^{1/3})$ across single steps in the boxes in question. Indeed choose one start on the moving axis at time $-\lceil(R+2)n\rceil$, rounded to the grid. Both parents of every site in the box are reachable for $0<v<1$ and large $n$. The height there minus the aggregate of the two parental heights is exactly the reward. Bound its absolute value by the larger absolute increment plus $\log2$. The scaled increments vanish uniformly in probability by tightness and continuity on a fixed enlarged compact set. This proves \eqref{Lindeberg}.

\textbf{What fails.} The counterexample on the next page has bounded inputs of equal mean and variance at every site. It preserves the whole shape of the homogeneous law. General local scores also require care on the converse side, since a large cost can be bypassed.
\clearpage
