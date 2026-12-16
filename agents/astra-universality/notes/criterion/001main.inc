{\small
\noindent\textbf{Open in general.} The four lines below are a proposed criterion.
\par\noindent\textbf{Proved.} Theorems~\ref{thm:kend}, \ref{thm:kfield} and \ref{thm:kshape} give the endpoint test, field equivalence and first-order law.
Section~\ref{sec:guide} marks the proved applications, using the companion proofs.
\par\noindent\textbf{Status.} No independent check. The viscous limit uses an unverified draft.\par}

\begin{principal}[One kernel law, one velocity]\label{maintheorem}
Fix an interior velocity $v$.
\begin{description}
\item[(S)] $G_{s,t}=K_{s+1}\otimes\cdots\otimes K_t$ is a product of inverse Monge kernels.
\item[(I)] The factors are independent copies of a stationary, spatially local kernel $K$.
\item[(N)] The typical rate $f(v)$ is below the best attainable rate $s(v)$.
\item[(T)] $\displaystyle\lim_{u\to\infty}\E\big[|X\vee(-u)|^5\ind_{\{|X|>u\}}\big]=0.$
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
below. At an interior speed $G_n/n$ stays tight in $\R$ also at nearby
speeds, where $G_n=G_{0,n}(0,\lfloor nv\rfloor)$.
Missing entries must disappear on each scaled compact in the conclusion.

\smallskip
\noindent
\textsc{Two rates.}
Write $f(v)$ for the limit in probability of $G_n/n$.
For $I_j=[j,j+1)$ in state space put
\begin{equation*}
 s(v)=\sup_{m\ge1} b_m(v),\qquad
 b_m(v)=\frac1m\min_{j=\lfloor mv\rfloor,\lceil mv\rceil}
 \operatorname{ess\,sup}\inf_{x\in I_0,\,y\in I_j}G_{0,m}(x,y)\,.
\end{equation*}

\noindent
\textsc{One local variable.}
Apply a kernel to a parabola.
Using $J=K$ and its transpose, put
\begin{align*}
  R_J(x)&=\bigoplus_y\{J(x,y)-(y-x)^2\}\,,\\
  B(K)&=\left(\bigoplus_{x,y}\{K(x,y)-x^2-y^2\}\right)^+\!,
 & E(K)&=\sup_{x,\,J=K,K^\top}\{|R_J(x)|-x^2\}\,.
\end{align*}
Use two independent factors and take
$X=B(K_1)^{9/10}-E(K_2)^{9/10}$.
Test (T) requires finite values almost surely.
A gain $h$ can reach order $\sqrt h$ stations under a quadratic
cost. The exponent accounts for this multiplicity,
$5\cdot 9/10=5-1/2$. There is no scale draw.
\clearpage
