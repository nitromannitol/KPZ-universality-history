
\section*{A criterion for independent arrays}

Consider paths on $\Z^2$ with steps $(0,1),(1,1)$. Pay a real reward at each arrival. Use the maximum total reward or the log of the sum of exponentials of total rewards. Write $a=n^{1/3}$, $u=(x-vj)/a^2$ at site $(x,j)$ and $0<v<1$.

\begin{principal}[Signed shifts and large rewards]
Take independent inputs of laws
\[
               X_{n,x,j}\ \law\ \xi+b_{n,j}(u)+J_{n,j}
\]
with independent summands. The notation specifies a fresh draw at \emph{each site}. Take any fixed nonconstant law $\xi$ with $\PP(\xi>y)=O(y^{-6})$. Exclude the percolation cone \eqref{badcone} for maxima. The law of $J_{n,j}$ may vary arbitrarily on $\{0\}\cup\{|y|\ge a\}$ with mass at least $1/2$ at zero.

For the deterministic shifts $b_j=b_{n,j}$ require just a spatial modulus, for each $C>0$,
\begin{equation}\tag{S}\label{spatialmod}
  \lim_{\delta\downarrow0}\limsup_n
  \frac1a\sum_{|j|\le Cn}\sup_{|u-w|\le\delta}
                   |b_j(u)-b_j(w)|=0 .
\end{equation}
The field converges locally uniformly in law to the directed landscape in fixed KPZ units after subtraction of a plane with bounded coefficients if and only if the following hold for all $C,\epsilon>0$.
\begin{enumerate}
\item For some bounded real sequence $c_n$ the cumulative shifts satisfy
\begin{equation}\tag{H}\label{homarray}
 \sup_{\substack{-Cn\le l<k\le Cn\\ |u|\le C}}
          \left|\sum_{l<j\le k}(b_j(u)-c_n)\right|=o(a).
\end{equation}
\item No individual input can give a visible change, counting favorable inputs out to the distance their value can pay for.
\begin{equation}\tag{L$^*$}\label{arraycount}
 \sum_{|x|,|j|\le Cn}
 \left[\ind_{\{|u|\le C\}}\PP(X_{n,x,j}<-\epsilon a)
       +\PP(X_{n,x,j}>\epsilon a(1+u^2))\right]\longrightarrow0 .
\end{equation}
\end{enumerate}
Use the units of the fixed law and add $c_n$ to its growth rate.
\end{principal}
Here $J_{n,j}$ has the same law at every station in layer $j$. Sections~\ref{sec:array}--\ref{sec:signed} also allow the law of the large rewards to depend on the station. We prove the theorem on layer bounds in Section~\ref{sec:layers}.
\clearpage

