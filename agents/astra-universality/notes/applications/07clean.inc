
\section{Vertex weights with a log-concave distribution function}\label{sec:vertex}

Use the lattice of Section~\ref{sec:rows} and take $\tau=0$. Assume the closed support of the reward distribution is a bounded nondegenerate interval. Assume its distribution function is log-concave and its density belongs to $L^{1+\eta_0}(\R)$ for some $\eta_0>0$. Write $f(v)$ for the limiting mean score per step at horizontal fraction $v$, and
\begin{equation*}
 b(d)=\max_{0\leq u\leq1}\{f(u)-du\}\,.
\end{equation*}
For fixed $0<v<1$ use the directional difference
\begin{equation*}
 C^v(U,V)=\lim_{n\to\infty}\big(G(U,[n,j_n])-G(V,[n,j_n])\big)
 \qquad(j_n/n\to v)\,.
\end{equation*}
The limit exists almost surely simultaneously in $U,V$ and in the indicated sequences for each fixed $v$, by \citet[Propositions 4.1 and 12.1]{Ve}. Set
\begin{equation*}
 D_v=\lim_{k\to\infty}k^{-1}\Var C^v(0,[0,k])\,.
\end{equation*}

\begin{theorem}\label{vertex}
For every deterministic $v_N\to v$ in $(0,1)$, take $P(\mu)=b(-\mu)$ and $m_N=-f'(v_N)$ in Section~\ref{sec:rows}. The conclusion of Theorem~\ref{directed} holds with $\lambda=-f''(v)/2$ and $D=D_v$.
\end{theorem}

For a fixed direction this is the field conclusion of \citet[Theorem 1.1]{Ve}. We use only estimates from Sections 3 to 12 there. In particular, the test of the entire profile in \eqref{prices} follows by applying their estimate for prices in the opposite spatial order.

\begin{proof}
First normalize the interval of support to $[0,1]$. This gives precisely assumption (B) of \citet[Section 1.1]{Ve}. The shape exists by their Section 3.1. By their Proposition 12.1 both $b$ and $f$ are locally $C^{2,\delta}$ on their respective interiors for locally positive exponents, with $b''>0$ and $f''<0$. By their (6.23) and the inverse relation in the proof of Proposition 12.1, $P'(-d)=v$ and $P''(-d)=-1/f''(v)$ for $d=f'(v)$. Every real $d$ is so obtained.

For $\mu=-d$ put $H^\mu_s(i)=C^v([s,i],0)$. Lemma 3.1 and Proposition 4.1 of \citet{Ve} give stationary differences, additivity, recovery, mean horizontal increment $d+b(d)$ and mean vertical increment $b(d)$ for $C^v$. Recovery is the identity
\begin{equation*}
 H^\mu_s(i)-\max\big(H^\mu_{s+1}(i),H^\mu_{s+1}(i+1)\big)=\eta_{[s,i]}\,.
\end{equation*}
Thus \eqref{rec} and \eqref{meanrow} hold. Differences on a row use only weights on that and later rows by the directional limit with departure weights. Their (4.3) in direction $(1,-1)$ gives \eqref{momrow} uniformly on compact slope intervals.

In \citet[Section 4.2]{Ve} the centered height $Z_j$ at station $j$ equals $H^\mu_0(-j)-H^\mu_0(0)-dj$. Section 11.2 there proves existence, positivity and local H\"older continuity in $d$ of the variance rate $D_v$. By their (11.4), for $d=f'(v_N)$ and $n=\lfloor MN^{2/3}\rfloor$, the error for the expected maximum of the $Z_j$ with arbitrary prices against Brownian motion of rate $D_{v_N}$ is at most $Cn^{1/2-\gamma'}$ for some $\gamma'>0$ independent of large $N$. Reflect the list and the Brownian motion. Changing the rate to $D_v$ using the same standard Brownian motion costs at most
\begin{equation*}
 C\sqrt n\,\big|\sqrt{D_{v_N}}-\sqrt{D_v}\big|=o(N^{1/3})\,,
\end{equation*}
by Brownian scaling and integrability of the unit supremum. This proves \eqref{prices}, so Corollary~\ref{price} applies.

For a change $\eta\mapsto a+c\eta$ with $a\in\R$ and $c>0$, the shape changes to $a+cf$. In the differences the added term is $a$ times the difference of time layers, so $D_v$ changes by a factor $c^2$. Formula \eqref{AB} leaves $A$ unchanged and multiplies $B$ by $c$. The centered departure score changes by exactly the same factor. All other endpoint conventions have bounded errors.
\end{proof}
