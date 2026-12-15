
\subsection{Time increments in a characteristic direction}
We now remove the power loss on large scales. Put
\begin{equation*}
 \delta_0=1/30\,,\qquad
 a_h=h^{1/3}+N^{\delta_0}h^{1/6}\,,\qquad w_h=a_h^2\,.
\end{equation*}
The second summand permits the deterministic cap estimate over very short separations.

\begin{lemma}\label{usharp}
For every fixed $B\geq1$, $1\leq h\leq N^B$ integral, and $p\geq1$, with $v_\mu=P'(\mu)$,
\begin{equation*}
 \|S_\mu((0,0),(\lfloor v_\mu h\rfloor,h))\|_p\leq C_{p,B}a_h\,.
\end{equation*}
\end{lemma}
\begin{proof}
Lemma~\ref{urough} with $r=r_0 h^{-1/3}$ and Proposition~\ref{ucurve} give the bound with $C_{p,B,\eta} N^\eta h^{1/3}$ for every fixed $\eta>0$, since $R_*\leq C h^{2/3}$. Take $p\geq24$ and abbreviate the increment in the statement, translated by $i$ stations, as $J_i$. As in Lemma~\ref{chartime} work on an open interval $I$ with compact closure in $I_0$. Put $\rho(\mu)=1\wedge\dist(\mu,\partial I)$ and
\begin{equation*}
 F=1+\sup_{\mu\in I,\,1\leq h\leq N^B}\rho(\mu)\|J_0\|_p/a_h\,.
\end{equation*}
Fix $\eta=\delta_0/20$. Then $F\leq C N^\eta$ and the part with $\rho(\mu)< N^{-2\eta}$ is bounded. It suffices to work at $\rho=\rho(\mu)\geq N^{-2\eta}$.

\step{Uniform increments in one strip}
For $\rho(\nu)\geq\rho/2$, $b=F/\rho$, $1\leq D_0\leq N^{B+5}$, the estimate \eqref{par} now reads
\begin{equation}\label{upar}
 \left\|\max_{\substack{0\leq k\leq h\\ |j-i-v_\nu k|\leq D_0 w_h}}
 |S_\nu((i,0),(j,k))|\right\|_p
 \leq C a_h(b+\sqrt{D_0})\,.
\end{equation}
Indeed use the same dyadic construction, now with $a_l/a_h\leq(l/h)^{1/6}$ for $1\leq l\leq h$. On a row, for each spacing $l$ up to the largest polynomial distance used, we have the bound $C\sqrt{|l|}+C N^{\delta_0/2}$ by \eqref{momrow} and the deterministic estimate for $|l|< N^{\delta_0/4}$. The constant error includes the one rounding step. Thus at depth $j'$ each link costs in $p$-norm at most
\begin{equation*}
 C a_h\big(b2^{-j'/6}+\sqrt{D_0}\,2^{-j'/2}\big)+C N^{\delta_0/2}\,.
\end{equation*}
The first part is summable after multiplication by $C4^{j'/p}$. The second part sums to at most $C N^{\delta_0/2}(h+D_0 w_h)^{2/p}\leq C a_h\sqrt{D_0}$, since $h\leq a_h^3$ and $N^{\delta_0}\leq a_h$.

\step{Independent strips}
For $1\leq z\leq N^\eta$ put $R=K\sqrt b z^{3/4}$ with $K$ a sufficiently large fixed constant. Then $R\leq C N^{9\eta/4}=o(\rho a_h)$ uniformly, so the labels $\nu=\mu\pm u$, $u=\delta R/a_h$, satisfy $\rho(\nu)\geq\rho/2$ for small fixed $\delta>0$. In \eqref{uforce} take the sign of $j-i-v_\mu k$. Beyond radius $Rw_h$ the deterministic part is at most
\begin{equation*}
 -u|j-i-v_\mu k|+C h u^2\leq -3u |j-i-v_\mu k|/4\,,
\end{equation*}
on choosing $\delta$ small. For the shell between radii $2^l Rw_h$ and $2^{l+1}Rw_h$ apply \eqref{upar} with $D_0=C'2^l R$, since $k|v_\nu-v_\mu|\leq C u h\leq C Rw_h$. Use shells only through the cutoff \eqref{polycut}, increasing it by two stations to allow rounding. By the sum in the proof of Lemma~\ref{chartime}, the total error probability for exclusion of a calibrated visit beyond radius $Rw_h$ is at most $C_p z^{-9p/8}$. In this range of $z$ all rapid errors can be absorbed into this bound.

Take the independent closed strip scores as in Lemma~\ref{urough}, now at height $h$ only, with radius $2Rw_h$ and separation $\lceil6Rw_h\rceil+3$. The rounding error of one station does not affect the enlargement. A repair at the first row costs at most $N^{\delta_0}$ with rapid error and fits in this enlargement. Its cost is at most $a_h$. All three spatial costs used to compare the two independent scores have $2p$-norm bounded by $C_p a_h\sqrt R$ by \eqref{umax}. At threshold $a_h F^{1/4}z/\rho$ the resulting probability is bounded by $C_p z^{-5p/4}$. The scalar median comparison of Lemma~\ref{chartime} therefore gives, for a fixed median $m_J$,
\begin{equation*}
 \PP\{|J_i-m_J|>C a_h F^{1/4}z/\rho\}\leq C_p z^{-9p/8}
 \qquad(1\leq z\leq N^\eta)\,.
\end{equation*}
The omitted tail contributes at most $C_p a_h^p$ to the $p$-th moment. Indeed $\|J_i-m_J\|_{2p}\leq C_p a_h N^{\eta/4}$ by the initial estimate at exponent $\eta/4$. Use Cauchy--Schwarz with the probability at $z=N^\eta$. Integration through the cutoff and $|\E J_i|\leq 1$ now give $F\leq 1+C_p F^{1/4}$ after increasing $C_p$. This proves the bound on compact subintervals of $I$.
\end{proof}

