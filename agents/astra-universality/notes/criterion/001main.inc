{\small
\noindent\textbf{Open in general.} The four lines below are a proposed criterion.
\par\noindent\textbf{Proved.} Theorems~\ref{thm:kend}, \ref{thm:kfield} and \ref{thm:kshape} give the endpoint test, field equivalence and first-order law.
Section~\ref{sec:guide} marks the proved applications, using the companion proofs.
\par\noindent\textbf{Status.} No independent check. The viscous limit uses an unverified draft.\par}

\begin{principal}[One kernel law, one velocity]\label{maintheorem}
Fix an interior velocity $v$. Write $G_n=G_{0,n}(0,\lfloor nv\rfloor)$.
\begin{description}
\item[(S)] $G_{s,t}=K_{s+1}\otimes\cdots\otimes K_t$ is a product of inverse Monge kernels.
\item[(I)] The factors are independent copies of a stationary, spatially local kernel $K$.
\item[(N)] For some $m\ge1$ and $a<b_m(v)$, $\PP\{G_n<na\}\to1$.
\item[(T)] $\displaystyle\lim_{u\to\infty}\E\big[|Y\vee(-u)|^5\ind_{\{|Y|>u\}}\big]=0.$
\end{description}
Under \textup{(S,I)}, the proposed conclusion is that \textup{(N,T)} are
necessary and sufficient for the following convergence. For some
$b,c\in\R$ and $A,H>0$, writing $p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\begin{equation*}
 \frac{G(p_n(x,s),p_n(y,t))-nb(t-s)-cA n^{2/3}(y-x)}
           {H n^{1/3}}\ \tod\ \DL(x,s;y,t)
\end{equation*}
in law locally uniformly on $s<t$ after interpolation. Here
$\DL$ is the standard directed landscape.
\end{principal}

\noindent
Use counting measure on $\Z$ or length on $\R$. Write $\bigoplus$
for supremum or log integral of the exponential, with $-\infty$
for no transition. Thus $(J\otimes K)(x,y)=\bigoplus_z(J(x,z)+K(z,y))$.
For $x<x'$ and $y<y'$ require
\begin{equation*}
           K(x,y)+K(x',y')\geq K(x,y')+K(x',y)\,.
\end{equation*}
Stationarity means joint shifts of both indices. Restrictions to
well separated intervals admit independent approximations as specified
below. Interior means $G_n/n$ stays tight in $\R$ at all nearby speeds.
Missing entries must disappear on each scaled compact in the conclusion.

\smallskip
\noindent
\textsc{Best attainable rate.}
For $I_j=[j,j+1)$ in state space put
\begin{equation*}
 b_m(v)=\frac1m\min_{j=\lfloor mv\rfloor,\lceil mv\rceil}
    \operatorname{ess\,sup}\inf_{x\in I_0,\ y\in I_j}G_{0,m}(x,y)\,.
\end{equation*}

\noindent
\textsc{One observation of one factor.}
Draw $i\ge1$ independently with probability proportional to $1/L$,
where $h=2^i$, $L=\lceil h^{2/3}\rceil$. At every $|x|\le L$ take the
row and column aggregates $\bigoplus_{|y-x|\le L}K(x,y)$ and
$\bigoplus_{|y-x|\le L}K(y,x)$. Set $Y=h$ if some aggregate
exceeds $h$, otherwise $Y=-h$ if some falls below $-h$, otherwise
$Y=0$. This counts a large score once even if many starts can use it.
\clearpage
