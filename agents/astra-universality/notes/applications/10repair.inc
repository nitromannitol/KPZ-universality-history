
\subsection{Returns to a row}
We say an estimate holds with \textbf{rapid error} if for every $D_0>0$ it holds outside a set of probability at most $C_{D_0}N^{-D_0}$ for all sufficiently large $N$. This permits polynomially many applications. We use jointly only a finite or prescribed polynomial number of labels, with a common environment unless stated otherwise. As in Section~\ref{sec:rows}, conditional distributions give these couplings.

By applying \eqref{udom} in both orders, the absolute potential difference across one edge is at most the cost of the edge. Write $M_0=(\log N)^{C_0}$. On one row and for each fixed origin $i$, put $Z(k)=H_s^m(i+k)-H_s^m(i)-mk$. For $l$ in a polynomial range we have
\begin{equation}\label{umax}
 \left\|\max_{|k|\leq l}|Z(k)|\right\|_p\leq C_p\sqrt l
 \quad(p\geq1)\,,\qquad
 \sup_{|k|\geq l}\frac{|Z(k)|}{|k|}\leq c_0
 \quad\text{with rapid error}\,,
\end{equation}
for each fixed $c_0>0$. For the first bound take $p\geq4$ and round dyadic subdivisions as in the proof of \eqref{par}. Stop at spacing comparable to $l^{1/4}$. The initial and parent links use \eqref{momrow}, and the omitted variation is at most $C(M_0+1)l^{1/4}$ by the deterministic bound.

For the second bound take blocks of length $l'=\lfloor\sqrt l\rfloor$. The last incomplete block costs at most $C(M_0+1)l'=o(l)$. The absolute centered block differences divided by $l'$ form a stationary sequence with $p$-th moments at most $C_p(l')^{-p/2}$. By \citet[Lemma 6.2.2]{Dur} applied to their $p$-th powers minus $(c_0/2)^p$, the probability that some initial average of the powers exceeds $(c_0/2)^p$ is bounded by $C_p(2/c_0)^p(l')^{-p/2}$. Indeed use the shift on the sequence and then increase the number of blocks in the maximal inequality. Use Jensen and both orientations, then choose $p$ large.

For $\nu,m\in I_0$ and $U=(i,s)$, $V=(j,t)$, dominance gives
\begin{equation}\label{uforce}
 L_m(U,V)\leq S_\nu(U,V)-S_m(U,V)
       +(t-s)(P(\nu)-P(m))-(\nu-m)(j-i)\,.
\end{equation}
For $s=t$ take $\nu=m\pm u_0$ with $u_0>0$ fixed and small, choosing the sign of $j-i$. For every fixed $\epsilon>0$, by \eqref{umax} with $c_0=u_0/4$, with rapid error,
\begin{equation}\label{usamerow}
 L_m(U,V)\leq -u_0 |j-i|/2\qquad(s=t,\ |j-i|\geq N^\epsilon)\,,
\end{equation}
simultaneously from all $U$ in a polynomial box, with no restriction on the other station. These uses of $u_0$ are uniform on the original compact subinterval by working with slightly larger subintervals for the row estimates.

Every calibrated path from $U$ has $L_m=0$ along its prefixes. Thus it can return to the initial row only within $N^\epsilon$ stations. Fix $h=t-s\geq2$ in a range $h\leq N^B$ with $B\geq1$ fixed. Keep the crossing between the last return before the first hit of $t$ and that hit. Replace the prefix through the first edge of this crossing by one step up and at most $N^\epsilon$ horizontal edges on the adjacent row, as in Figure~\ref{fig:urepair}. The new path from $U$ is open, and the added cost is at most $M_0(1+N^\epsilon)$ by nonnegativity. For $h=1$ we can instead join along the initial row for a closed path with the same bound. This applies with rapid error at all starting sites in the box and for all the indicated heights and calibrated paths. No bound on the time spent below the starting row is needed.


\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=.67cm,y=.56cm,>=Latex]
 \draw[step=1,very thin,gray!20] (-1,-2) grid (10,5);
 \foreach \y/\lab in {0/s,1/{s+1},5/t}{
 \draw[gray] (-1,\y)--(10,\y) node[right,black] {$\lab$};}
 \draw[thick,densely dashed] (0,0)--(0,-2)--(2,-2)--(2,-1)--(3,-1)--(3,1);
 \draw[orange!85!black,very thick] (0,0)--(0,1)--(3,1);
 \draw[blue!75!black,very thick] (3,1)--(4,1)--(4,3)--(6,3)--(6,2)--(8,2)--(8,4)--(9,4)--(9,5);
 \foreach \p in {(0,0),(3,0),(3,1),(9,5)}\fill \p circle (2.4pt);
 \node[below left] at (0,0) {$U$};
 \node[above right] at (9,5) {$V$};
 \node[below right] at (3,0) {last return};
 \draw[<->] (0,1.75)--(3,1.75) node[above,midway] {$<N^\epsilon$};
\end{tikzpicture}
\caption{The dashed prefix of a calibrated path ends one step above its last visit to the initial row. The orange replacement makes an open crossing to the same terminal.}\label{fig:urepair}
\end{figure}

There is also a polynomial bound on the possible stations of a calibrated path on every row $s+k$ with $0\leq k\leq h$. In the moving frame for each bounded velocity $v$, we have with rapid error
\begin{equation}\label{polycut}
 L_m(U,(j,s+k))\leq -c |j-i-\lfloor vk\rfloor|
 \quad\text{if } |j-i-\lfloor vk\rfloor|\geq N^{B+2}\,.
\end{equation}
Indeed take the same two auxiliary labels in \eqref{uforce} and split the two centered differences at the station $i+\lfloor vk\rfloor$. The first portion costs at most $C(M_0+1)h$ by the edge bound. The remaining terms are again controlled by \eqref{umax} on each of the indicated rows. Thus the estimate holds uniformly from polynomially many deterministic origins. It holds also for $L_m^{\rm o}$ and $L_m^{\rm c}$ whenever they are defined.

