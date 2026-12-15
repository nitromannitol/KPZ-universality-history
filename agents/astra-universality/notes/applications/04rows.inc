
\section{Directed lattice paths at two temperatures}\label{sec:rows}
Write $[s,i]=(i,s-i)$ for the site at station $i$ of time layer $s$ in $\Z^2$. At each step time increases by one and the station increases by zero or one. Give the sites independent and identically distributed real rewards $\eta$, with $\E|\eta|^p<\infty$ for each $1\leq p<\infty$. Use the operations
\begin{equation*}
 \mathcal A_0(a)=\max_j a_j\,,\qquad
 \mathcal A_1(a)=\log\sum_j e^{a_j}\,.
\end{equation*}
The value for an empty list is $-\infty$. For fixed $\tau\in\{0,1\}$ let $G(U,V)$ be $\mathcal A_\tau$ applied to the path rewards from $U$ to $V$, adding site rewards along each path and omitting the last. At positive temperature absorb the inverse temperature into $\eta$.

\subsection{A criterion on rows}
Let $I_0$ be an open interval of real parameters. Let $P\in C^2(I_0)$ satisfy $0<P'<1$ and $P''>0$ there. For each $\mu\in I_0$ assume there is a field $H^\mu_s(i)$, defined up to an additive constant on the same space as the rewards, with the following properties.
\begin{enumerate}
\item Its differences are stationary under lattice translations, and
\begin{equation}\label{rec}
 H^\mu_s(i)=\eta_{[s,i]}+
 \mathcal A_\tau\big(H^\mu_{s+1}(i),H^\mu_{s+1}(i+1)\big)\,.
\end{equation}
The differences on row $t$ are independent of the rewards on all rows $s<t$. For $U=[s,i]$, $V=[t,j]$,
\begin{equation}\label{meanrow}
 \E[H^\mu_s(i)-H^\mu_t(j)]=(t-s)P(\mu)-\mu(j-i)\,.
\end{equation}
\item Uniformly in $\mu$ on compact subintervals, for each $1\leq p<\infty$, with constants depending on $p$, the subinterval and the model,
\begin{equation}\label{momrow}
 \|H^\mu_s(i+k)-H^\mu_s(i)-\mu k\|_p\leq C_p\sqrt{|k|}
 \qquad(k\in\Z)\,.
\end{equation}
\end{enumerate}

Fix $m_N\in I_0$ with $m_N\to m\in I_0$ for positive integers $N$. Write $v_N=P'(m_N)$ and give $[s,i]$ coordinates
\begin{equation*}
 \left(\frac{s}{N},\frac{i-v_N s}{N^{2/3}}\right)\,,
\end{equation*}
in time and then space. Use the centered score
\begin{equation}\label{res}
 R_\mu(U,V)=G(U,V)-(t-s)P(\mu)+\mu(j-i)\,.
\end{equation}
Let $K^N$ denote $R_{m_N}/N^{1/3}$ from \eqref{res} in these coordinates, interpolating linearly in each original station and layer variable. For interpolation alone assign zero at infeasible pairs. Every compact in $\D$ uses only feasible corners for large $N$.

For a test on the initial data in reversed time, use the reflected centered row with linear interpolation,
\begin{equation*}
 X_N(k/N^{2/3})=
 N^{-1/3}\big(H^{m_N}_0(-k)-H^{m_N}_0(0)+m_N k\big)\,.
\end{equation*}
Consider the tests
\begin{equation}\label{rowtest}
 \E X_N(1)^2\longrightarrow D>0\,,\qquad
 \E[(X_N(z)-X_N(y))(G^N_c-G^N_d)]\longrightarrow0\,,
\end{equation}
where $G^N_c,G^N_d$ use $X_N$ in condition 4 of Section~\ref{sec:limits}, for every list there. The reflection lets us use the evolution \eqref{rec} and the same order of sites as in that condition.

\begin{theorem}\label{directed}
Under \eqref{rec} to \eqref{momrow} and the accompanying assumptions, $K^N$ is tight. Every subsequential law satisfies conditions 1 and 2 of Section~\ref{sec:limits}, with
\begin{equation}\label{lambdaP}
 \lambda=\frac{1}{2P''(m)}\,.
\end{equation}
If \eqref{rowtest} holds, then in $C(\D)$,
\begin{equation*}
 B^{-1}K^N_{s,t}(Ax,Ay)\tod\DL(x,s;y,t)\,,
\end{equation*}
with $A,B$ from \eqref{AB}. The conclusion holds jointly with the same limit for all four choices of counting the endpoints.
\end{theorem}

We use the independent strips of the time increment proof in \citet[Part P, lemma on time increments without a logarithmic loss]{U}. The proof below uses only moment estimates on a row. A second use of nearby parameters gives tightness directly. Uniformly over all long intervals we put most of the equilibrium mass from one start to the right of all terminals under consideration and from another to the left. This bounds spatial increments by stationary increments. On short intervals a large fixed change of slope in scaled units confines the part of the sum that can contribute. The spatial bounds then give continuity in time.

\subsection{A time increment bound}
All estimates will be uniform on compact subintervals of $I_0$. We may couple finitely many parameters with the same rewards by sampling the countable arrays of differences independently conditional on the common reward array \citep[Theorems 2.1.22 and 4.1.18]{Dur}. Define
\begin{align*}
 C_\mu(U,V)&=H^\mu_s(i)-H^\mu_t(j)\,,\\
 S_\mu(U,V)&=C_\mu(U,V)-(t-s)P(\mu)+\mu(j-i)\,,\\
 L_\mu(U,V)&=R_\mu(U,V)-S_\mu(U,V)\,.
\end{align*}
Both $C_\mu$ and $S_\mu$ are additive differences. For $k\geq1$, \eqref{rec} implies
\begin{equation}\label{total}
 \mathcal A_\tau\big(L_\mu(U,[s+k,j]):j\in\Z\big)=0\,.
\end{equation}
At positive temperature $\exp L_\mu$ gives the endpoint probabilities of the chain with single-step probabilities $\exp(\eta_U-C_\mu(U,V))$ at the two successors $V$ of $U$. This follows by multiplying and summing. At zero temperature every maximizing choice in \eqref{rec} gives a path with $L_\mu=0$ at every prefix. In both cases $L_\mu\leq0$.


\begin{lemma}\label{chartime}
For every $p\geq1$ and integer $h\geq1$,
\begin{equation*}
 \|S_\mu([0,0],[h,\lfloor P'(\mu)h\rfloor])\|_p\leq C_p h^{1/3}\,.
\end{equation*}
\end{lemma}
\begin{proof}
Take $p\geq12$ and an open interval $I$ with compact closure in $I_0$. Write $\rho(\mu)=1\wedge\dist(\mu,\partial I)$ for $\mu\in I$. Set $v_\mu=P'(\mu)$ and $J_i=S_\mu([0,i],[h,i+\lfloor v_\mu h\rfloor])$. For integer $n\geq1$ put
\begin{equation*}
 F=1+\sup_{\mu\in I,\,1\leq h\leq n}\rho(\mu)h^{-1/3}\|J_0\|_p\,.
\end{equation*}
This is finite by \eqref{rec} and \eqref{momrow}. A single vertical step costs at most $|\eta|$ plus the absolute value of one spatial difference and $\log 2$ before centering.

\step{A maximal estimate}
Fix $\mu\in I$ and $h\leq n$. Put $a=h^{1/3}$, $w=a^2$ and $b=F/\rho(\mu)$. For $\nu\in I$ with $\rho(\nu)\geq\rho(\mu)/2$ and $D_0\geq1$,
\begin{equation}\label{par}
 \left\|\sup_{\substack{0\leq k\leq h\\ |j-i-v_\nu k|\leq D_0w}}
 |S_\nu([0,i],[k,j])|\right\|_p
 \leq C_p a(b+\sqrt{D_0})\,.
\end{equation}
Use integer parameters $k$ and $l=j-i-\lfloor v_\nu k\rfloor$. Subdivide the two parameter intervals dyadically, rounding down and freezing a subdivision once it contains all integers. Include both ends and zero at the first level. The spatial interval can be $|l|\leq\lceil D_0w\rceil+1$. A parent link at depth $j'$ is a time step on the rounded characteristic followed by a spatial step. The difference between rounding the time increment and subtracting two rounded displacements is at most one station, used only for a nonzero time increment. The two steps before this adjustment have sizes at most $C2^{-j'}h$ and $C2^{-j'}D_0w$, with a step zero once frozen. By additivity, stationarity, the definition of $F$ and \eqref{momrow}, the link has $p$-norm at most
\begin{equation*}
 C_p a\big(b\,2^{-j'/3}+\sqrt{D_0}\,2^{-j'/2}\big)\,.
\end{equation*}
This includes the initial links at depth zero. Taking maxima over $C4^{j'}$ links costs at most $(C4^{j'})^{1/p}$, summable against the two powers. This proves \eqref{par}. The same construction on one row bounds its centered oscillation over $d\geq1$ consecutive spacings by $C_{2p}\sqrt d$ in $2p$-norm.

\step{A deterministic strip}
Let $z\geq1$ and $R=K\sqrt b\,z^{3/4}$ for a large fixed $K$. First suppose $R\leq c_0\rho(\mu)a$. Use $\nu=\mu\pm u$ with $u=\delta R/a$ for small fixed $\delta>0$ and $c_0\in(0,1)$ such that $\delta c_0\leq1/2$. At a site $V=[k,j]$ let $d=j-i-v_\mu k$, $U=[0,i]$. With the sign of $d$, the upper bound $R_\nu\leq S_\nu$ gives
\begin{equation*}
 L_\mu(U,V)
 \leq S_\nu(U,V)-S_\mu(U,V)-u|d|+C h u^2\,.
\end{equation*}
Here $C$ can be taken as $\sup_{\overline I} P''/2$. Choose $\delta$ with $C\delta\leq1/4$. In the range $2^lRw\leq |d|\leq2^{l+1}Rw$, $l\geq0$, the displacement from either characteristic is at most $C'2^lRw$ by the mean value theorem. By \eqref{par} and Markov's inequality, except with probability
\begin{equation*}
 C_p\sum_{l\geq0}
 \left(\frac{b+\sqrt{2^l R}}{2^l R^2}\right)^p
 \leq C_p\big((b/R^2)^p+R^{-3p/2}\big)
 \leq C_p z^{-9p/8}\,,
\end{equation*}
we have $L_\mu(U,V)\leq-u|d|/2$ for all such sites at $1\leq k\leq h$. At positive temperature the probability for the chain to leave $|d|\leq Rw$ is at most $(h+1)^2 e^{-\delta R^2 a/2}<1/2$, choosing $K$ large, by summing the marginals. At zero temperature a recursively maximizing path stays in this strip.

If $R>c_0\rho(\mu)a$, take the strip of radius $R'w$ with $R'=R/(c_0\rho(\mu))$. It contains every path since $R'w\geq h$. In the first case take $R'=R$. In both cases $R'\leq C R/\rho(\mu)$.

\step{Independent copies}
Let $Y_i$ be the result of $\mathcal A_\tau$ over paths of duration $h$ from $[0,i]$ staying in this strip, applied to the path rewards centered by $-hP(\mu)+\mu(j-i)$ with $j$ the last station. There is always a path following the rounded characteristic. Including at each terminal the additional value
\begin{equation*}
 H^\mu_h(j)-H^\mu_h(i+\lfloor v_\mu h\rfloor)
       -\mu(j-i-\lfloor v_\mu h\rfloor)\,,
\end{equation*}
makes the unrestricted answer exactly $J_i$. The restricted answer with this addition is in $[J_i-\log2,J_i]$ outside the preceding exceptional event, by the retained probability or the maximizing path. Removing the addition costs at most the centered oscillation of the row on this strip. Its $2p$-norm is at most $C_p a\sqrt{R'}$.

Take $i'=i+\lceil4R'w\rceil+3$. The variables $Y_i,Y_{i'}$ are independent copies by disjointness. The difference $J_i-J_{i'}$ has $2p$-norm at most $C_p a\sqrt{R'}$ by additivity and \eqref{momrow} on the two boundary rows. Since
\begin{equation*}
 \sqrt{R'}\leq C F^{1/4}\rho(\mu)^{-3/4}z^{3/8}\,,
\end{equation*}
Markov's inequality at threshold $T_z=aF^{1/4}z/\rho(\mu)$ costs at most $C_p z^{-5p/4}$ for each of these three spatial terms. Consequently
\begin{equation*}
 \PP\{|Y_i-Y_{i'}|>5T_z\}+\PP\{|J_i-Y_i|>2T_z\}\leq C_p z^{-9p/8}\,.
\end{equation*}
Each tail of $Y_i$ at $5T_z$ about a median is bounded by twice the first probability by placing $Y_{i'}$ on the opposite side of that median. Thus $J_i$ is within $7T_z$ of a deterministic number, possibly depending on $z$, except with probability $C_p z^{-9p/8}$. For all large $z$ this interval contains every median of $J_i$. Around a fixed median the bound therefore holds at $14T_z$, increasing the probability constant to cover bounded $z$. Integrating and using $\E J_i=0$ gives $\|J_i\|_p\leq C_p aF^{1/4}/\rho(\mu)$. Hence $F\leq1+C_p F^{1/4}$ independently of $n$. Restricting to a compact subinterval of $I$ proves the result.
\end{proof}

