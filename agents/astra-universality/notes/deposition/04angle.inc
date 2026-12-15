
\section{Angles of maximizing paths}\label{sec:angle}
We first rule out a long interval of velocities at almost the same nonzero supporting slope. At zero slope we only need to rule out contact with a boundary speed. The next proposition is used solely to keep long parts of paths in a compact interval of interior velocities.

\begin{proposition}\label{barrier}
The contact set $I_0$ is contained in $(-1,1)$. For every compact set of nonzero slopes, uniformly there for $l\geq2$,
\begin{equation}\label{modb}
 u_d(l)=\max I_{d-e^{-l}}-\min I_{d+e^{-l}}
 \leq C l^{-1/2000}\,.
\end{equation}
Consequently $\bD=\{d:I_d\subset(-1,1)\}$ is an open interval containing zero. All supporting slopes for each compact set of interior velocities lie in a compact subset of $\bD$.
\end{proposition}

\begin{proof}
We give a single strip argument for two cases. In the first suppose along a sequence $l\to\infty$ that, for $d$ in the stated compact set,
\begin{equation}\label{slow}
 u=u_d(l)\geq l^{-1/2000}\,,\qquad
 u_d(l-\sqrt l)\leq (1+\eps^4)u\,,\qquad \eps=l^{-1/10}\,.
\end{equation}
Let $\alpha=\min I_{d+e^{-l}}$ and $\beta=\max I_{d-e^{-l}}$. In the second case suppose $I_0$ meets the boundary. Then by symmetry $I_0=[-1,1]$. Take $d=0$, $\alpha=-1$, $\beta=1$, $u=2$ and $\eps=l^{-12}$. In either case put
\begin{equation*}
 v_0=(\alpha+\beta)/2\,,\qquad N=\exp(2l-\sqrt l)\,,\qquad b=b(d)\,.
\end{equation*}
The plane exceeds $f$ by at most $2e^{-l}$ on $[\alpha,\beta]$, by evaluation at the contacts and concavity. The margin \eqref{margin} holds for velocities in $[\alpha+u/16,\beta-u/16]$ at durations $N l^{-510}\leq n\leq4N$ with $D$ fixed large. Indeed evaluation of the two outer support planes at $\alpha,\beta$ and testing the middle minimum at $d$ bounds the gaps below by $u/16-2e^{-l}$ if $D>|d|+1$. Thus on this interval the score at a prescribed pair differs from the plane by at most $C_m\sqrt{nl}$ except with probability $n^{-m}$ for every fixed $m$, by Proposition~\ref{rough}. The plane error $2ne^{-l}$ is smaller than $l^{-D'}\sqrt n$ for every fixed $D'$ in this range.

\step{A near-optimal path can stay in a strip}
For $N l^{-500}\leq n\leq 3N$ let $w=\lfloor\eps u n\rfloor$. For $\gamma=\alpha,\beta$ let $L$ be the greatest centered score at slope $d$ of a path remaining within distance $w$ of the line $x=\gamma t$ for duration $n$, with both endpoints free inside the strip. Set $B$ equal to the positive part of the greatest centered score from any station within $2w$ of zero with unrestricted end. We prove, for every $M\geq0$,
\begin{equation}\label{stripmean}
 \E\max(L,-M)\geq-C\eps(M+\sqrt{n\log l})\,.
\end{equation}
First, $\|B\|_{\exp}\leq C\sqrt{n\log l}$. Partition its starts into intervals of length at most $u n/(20l^2)$, using $O(l^2)$ intervals. Prefix each one by an independent slab of duration $n/l^2$ from a single station situated so that the midpoint has velocity $v_0$, up to rounding. For a start selected by the later slab the prefix reaches that start with centered score at least $-C\sqrt{n/l}$ with conditional probability at least $3/4$, by the preceding rough estimate. Hence for $z\geq C'\sqrt n$ the upper tail of $B$ at $z$ is at most $C l^2 e^{-cz^2/(n+z)}$ by \eqref{freeupper}. Integration gives the claimed norm.

It suffices by reflection to take $\gamma=\beta$. At fixed $n,l$ use $m$ consecutive slabs of duration $n$, with $m\to\infty$. With probability tending to one there is a path from zero ending at $\beta mn+o(mn)$ with centered score at least $-(2e^{-l}+o(1))mn$. This follows from the extremal contact property after \eqref{freeupper}, at slope $d-e^{-l}$ in the first case and at zero in the second. Here the $o(1)$ can be chosen deterministic by a diagonal choice at fixed $n,l$.

For such a path write $Z(s)$ for its station minus $\beta s$. In slab $j$ let $P_j$ be its maximum increase in chronological order, $D_j$ its oscillation and $\Delta_j$ its net change, including left limits. We have $D_j\leq 2P_j-\Delta_j$ by bounding an intervening decrease by the increases before and after it minus the net change. With probability tending to one, simultaneously for these paths,
\begin{equation}\label{motion}
 \sum_j D_j\leq C m n\eps^4 u\,.
\end{equation}
In the first case put $\rho=e^{-l+\sqrt l}$. The centered score in slab $j$, starting in $[kn,(k+1)n)$, is at most
\begin{equation*}
 -\rho P_j+n\big(b(d-\rho)-b-\rho\beta\big)^++3W_{j,k}\,,
\end{equation*}
where $W_{j,k}$ bounds the upper errors on all subpaths for the two planes of slopes $d,d-\rho$. Use the second plane on the part realizing $P_j$ and the first elsewhere. Its time coefficient can have either sign, so take the positive part before bounding the length by $n$. The variables $W_{j,k}$ can be chosen from their own slabs with exponential norm at most $C\sqrt{n\log n}$. Within a fixed enlargement of the starting interval by $C_1n$ use \eqref{freeupper} on all integer stations and a unit mesh of times including the slab boundaries. Round outwards and wait, at cost $O(1)$ in the plane. This costs only a polynomial factor in the tails. For paths leaving this enlargement, add a constant times $n$ plus the greatest word length from the starting interval, times a sufficiently large constant, on the event that length exceeds $C_1 n$. This has the claimed bound by \eqref{word}. In the second case $P_j$ itself has such an upper bound from the slab, by the same argument with the Poisson law of the furthest displacement replacing the score estimate.

Use the enumeration of interval lists from \eqref{highcell} and exponential Markov. With probability tending to one all relevant lists have $\sum_j W_{j,k_j}\leq C m\sqrt{n\log n}$, or the corresponding bound for the increases at speed one. In the first case $b(d-\rho)-b-\rho\beta\leq\rho\eps^4 u$ by \eqref{slow}. After division by $\rho n$, the two additional errors per slab are bounded by
\begin{equation*}
 C\rho^{-1}\big(e^{-l}+\sqrt{\log n/n}\big)=o(\eps^4 u)\,.
\end{equation*}
Use the total centered score lower bound and $\sum_j\Delta_j=o(mn)$ to obtain \eqref{motion}. For speed one $\sqrt{\log n/n}=o(\eps^4)$ gives it directly.

To count narrow strips, at the start of slab $j$ take center $\lfloor\beta jn\rfloor+k_j\lfloor w/8\rfloor$, starting at $k_0=0$. Keep the index until $Z(jn)$ differs from $k_{j-1}\lfloor w/8\rfloor$ by more than $w/3$, then reset to the nearest index. Each reset requires at least $w/5$ variation since the preceding reset, and the index change is at most a constant times that variation divided by $w$. Mark slabs with $D_j>w/3$. By \eqref{motion} the sum of absolute index changes and the number of marked slabs are at most $C m\eps^3$. In each unmarked slab the path stays in the translated strip. In every marked slab it starts within $2w$ of the center.

The number of index lists with markings is bounded by $\exp(C m\eps^3\log(2/\eps)+o(m))$ by choosing the change locations, absolute sizes with bounded sum, signs and markings. For a fixed list bound the score above by the sum of independent translates of $\max(L,-M)$ on unmarked slabs and $B$ on the rest. All have exponential norm at most $C(M+\sqrt{n\log l})$. At scale $m$ times this bound, an upward deviation by a fraction $\eta\leq1$ has probability at most $e^{-c\eta^2m}$, by exponential Markov using the centered moment generating function bound $1+Cz^2$ at normalized arguments $|z|\leq c$. Take $\eta=C'\eps$ to absorb the list count. The change of means from the marked slabs at the same scale is $O(\eps^3)$. Comparing to the lower score and sending $m\to\infty$ proves \eqref{stripmean}.

\step{Connections near the middle}
We improve the rough estimate at $|z/t-v_0|\leq u/4$. For integers $0\leq j\leq 12$ and $N l^{-450+20j}\leq t\leq2N$ we claim
\begin{equation}\label{midclaim}
 \PP\{K_t(0,z)<bt+dz-C_j\sqrt t(\sqrt{\log l}+\eps^{j/2}\sqrt l)\}
 \leq l^{-50}\,.
\end{equation}
The rough estimate gives $j=0$. For the induction use $t'=t-D_0\sqrt{t\log l}$, with $D_0$ a sufficiently large fixed constant. Put $r=D_1\eps t'$ for a large fixed $D_1$ and choose durations
\begin{equation}\label{durations}
 n_1+n_2=t'-3r\,,\qquad \alpha n_1+\beta n_2=z-3v_0r\,.
\end{equation}
Both $n_i$ are between $c t$ and $t$, since the change in velocity from replacing $t$ by $t'$ is $o(u)$. Take two independent strips of those durations and velocities $\alpha,\beta$, with the widths used above. Center their starting stations at the nearest integers to $v_0r$ and $2v_0r+\alpha n_1$ respectively. The three intervening or exterior connections of duration $r$ have velocities within $u/8$ of $v_0$ for every choice of endpoints in the strips if $D_1$ is large. In fact their displacement errors from $v_0 r$ are at most $2\eps u t'+2$.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1.15cm,y=.8cm,>=Stealth]
\fill[blue!9] (1,-.28)--(4,-1.68)--(4,-1.12)--(1,.28)--cycle;
\fill[blue!9] (5,-1.68)--(8,-.28)--(8,.28)--(5,-1.12)--cycle;
\draw[dashed] (0,0)--(9,0);
\draw[thick,->] (0,0)--(1,.15);
\draw[blue!70!black,thick] (1,.15)--(2,-.52)--(3,-.83)--(4,-1.49);
\draw[thick,->] (4,-1.49)--(5,-1.25);
\draw[blue!70!black,thick] (5,-1.25)--(6,-1.03)--(7,-.5)--(8,.2);
\draw[thick,->] (8,.2)--(9,0);
\foreach \x/\lab in {.5/r,2.5/n_1,4.5/r,6.5/n_2,8.5/r}{\node at (\x,.69) {$\lab$};}
\foreach \x in {1,4,5,8} {\draw[gray,dotted] (\x,.46)--(\x,-1.87);}
\end{tikzpicture}
\caption{Two strips in the frame moving at $v_0$, with time increasing to the right. After observing the strips one specifies the three connections in independent intervals.}
\end{figure}

A strip has centered score at least $-C\sqrt{n_i\log l}$ with probability at least $3/4$. Indeed use $M=C\sqrt{n_i\log l}$ in \eqref{stripmean} and $\E L^+\leq\E B$, taking $C$ large. Conditional on the strips, the three connections satisfy the preceding induction estimate since $r\geq Nl^{-450+20(j-1)}$. Thus with probability bounded below by a fixed positive constant, the score by time $t'$ is at least $bt'+dz$ minus a constant times $\sqrt t(\sqrt{\log l}+\eps^{j/2}\sqrt l)$. We used $\sqrt r\leq C\sqrt{\eps t}$. The mean time to hit this level at $z$ is at most $t'+C\sqrt t$ by \eqref{inverse} and the prescribed route bound on its mean. A second use of \eqref{inverse} gives probability at least $1-l^{-50}$ of hitting it by $t$ for fixed large $D_0$. The change of level from $t'$ to $t$ costs $O(\sqrt{t\log l})$. This proves \eqref{midclaim}.

\step{Two independent choices}
For $N l^{-100}\leq n\leq 3N/2$, take two parallel translates of one strip with starting centers zero and $3w+2$. They use disjoint clocks. Put $M=\eps^{-1/4}\sqrt n$, $X=\max(L,-M)$ and let $X'$ be the other copy. In front of the two strips add a slab of duration $r=D_2\eps n$ from station $-\lfloor v_0r\rfloor$ for fixed large $D_2$. All connections to the strip starts have velocities within $u/8$ of $v_0$. Let $U$ be the free score from this earlier station, centered at slope $d$, for the full duration $n+r$. We have
\begin{equation}\label{twochoices}
 \E\max(X,X')\leq\E U+C\sqrt{r\log l}+C l^{-40}\sqrt n\,.
\end{equation}
Indeed if the better strip reaches $-M$, connect to its chosen start. Conditional on the strips, the first moment of the centered negative part of this connection on existence is $O(\sqrt{r\log l})$. Use \eqref{midclaim} with $j=12$ and the rough estimate at cost $C\sqrt{rl}$ on its exception, with a further exception $O(r^{-10})$ costing at most $Cr$ on existence. Absence has conditional probability $O(r^{-10})$, so contributes negligibly by $U\geq-b(n+r)$ and the moment bound on the maximum. If both strips are below $-M$, the loss is bounded by $(-M-U)^+$. Test a station nearest velocity $v_0$ at duration $n+r$. By \eqref{midclaim} its score exceeds $-M$ after centering except with probability $l^{-50}$. On that exception use the rough estimate at $C\sqrt{nl}$ with the same negligible remainder. All uses of \eqref{midclaim} here are in its time range.

Now $\E U\leq0$ and $\E|X-\E X|\leq\E|X-X'|=2(\E\max(X,X')-\E X)$. Combining \eqref{stripmean} with \eqref{twochoices} proves
\begin{equation}\label{stripabsolute}
 \E|X|\leq C\sqrt n\big(\sqrt{\eps\log l}+l^{-40}+\eps^{3/4}\big)
 \leq C\eps^{1/3}\sqrt n\,.
\end{equation}

\step{Contradiction on prescribed pairs}
Repeat \eqref{durations} and the three connections with $t'=N$ for $|z/N-v_0|\leq u/8$. Each strip fails to reach $-M$ in its own units with probability at most $C\eps^{1/3+1/4}$ by \eqref{stripabsolute}. Off these failures and the negligible missing connections, the expected negative part of the centered score is bounded by the two first moments in \eqref{stripabsolute} and $C\sqrt{\eps N\log l}$ for the connections. On failure use \eqref{midclaim} at $N$ with cost $C\sqrt{N\log l}$, then the rough bound on its exception and the cap on the remaining $O(N^{-10})$ event. Thus
\begin{equation*}
 \E|\capK_N(0,z)-bN-dz|\leq C\eps^{1/4}\sqrt N\,.
\end{equation*}
Indeed the expected centered value is nonpositive by comparison to $U_N^d(0)-bN$, so the positive part costs at most the negative part. Take three intervals in Proposition~\ref{sweeptest} of lengths at least $c uN$ with displacements in this range. In the first case the range might approach an edge as $l$ grows. The proof of that proposition is still uniform here. Its only use of compact interiority is the simultaneous connection event. All required speeds are at distance at least $u/4$ from either edge, so the Poisson bound gives failure at most $C N^2\exp(-c u^2N)$, smaller than every power of $N^{-1}$. Take $H=C'\eps^{1/4}\sqrt N$ by Markov. We get
\begin{equation*}
 u(d^2+1/\log N)\leq C\eps^{1/2}\,.
\end{equation*}
This contradicts \eqref{slow} in the first case and $u=2$, $\eps=l^{-12}$ in the second.

It remains to obtain \eqref{modb}. If $u_d(l)>2l^{-1/2000}$ for arbitrarily large $l$, iterate the failure of \eqref{slow} at $l$, $l-\sqrt l$ and successive such reductions down to $l/2$. The lengths grow and always exceed the new threshold. In at least $c\sqrt l$ steps each increases by a factor at least $1+l^{-2/5}$, contradicting the bound two. This proves the estimate. In particular a nonzero slope has a single contact. The remaining assertions follow by the closed and ordered subgradient graph, boundedness of all supports on compact interior intervals and the result at slope zero.
\end{proof}

\begin{corollary}\label{angle}
Let $P\subset\bD$, $V\subset(-1,1)$ be compact. For constants $C,c>0$ and $0<v_*<1$, whenever $T\geq L\geq C$, the following holds except on an event of probability at most
\begin{equation}\label{angleerror}
 C(1+T)^C\exp(-cL^{1/10})\,.
\end{equation}
For every maximizing path between stations of velocity in $V$ in $[-T,T]\times[0,T]$, every subpath of duration at least $L$ has absolute velocity at most $v_*$. This also holds for a maximizer from an affine line of slope $d\in P$ or to a free endpoint with price $-d$ times the displacement, with the specified endpoint in the window. Both orientations and the two one-sided values at marks are allowed.
\end{corollary}
\begin{proof}
Choose $0<v_0<v_1<v_*<1$ with $(-v_0,v_0)$ containing $V$, all contacts for $P$ and the contacts at zero. Enlarge the spatial window by a fixed factor to cover every path from or to a station in the original window, using \eqref{word}. On this enlarged window we have the following estimates simultaneously outside \eqref{angleerror}. At duration $k\geq L$ and velocity $|v|\leq v_*$ a prescribed pair has score at least $kf(v)-C k^{3/5}$. Use Proposition~\ref{rough} on a slightly larger compact and round times inwards to a unit mesh, extending by waiting. For every piece of duration $r\leq k$ and displacement $z$ its score is at most
\begin{equation}\label{allupper}
 r b(q)+qz+Ck^{3/5}
\end{equation}
for all $q$ in a fixed sufficiently large compact slope interval. Apply \eqref{freeupper} on times rounded outwards with slopes on a mesh of size $(1+T)^{-2}$. The Lipschitz bound on $b$ permits this mesh. Test $k$ on dyadic ranges and sum the tails over the polynomial number of choices. Allow left limits by approximation. For the transposed convention use reversal and reflection. A free optimizer of duration $k$ has centered score at least $-C k^{3/5}$ by testing a nearest displacement to a contact times $k$. Its whole velocity is therefore in $[-v_0,v_0]$, by applying \eqref{allupper} at the original slope plus and minus a small fixed number. This uses the closed subgradient graph and compactness of $P$.

Consider a maximizing segment of duration $k\geq L$ and velocity $v\in[-v_*,v_*]$. Take a supporting slope $p$ there. All such slopes lie in a fixed compact subset of $\bD$ by Proposition~\ref{barrier}. For a subsegment of length $k'\geq k^{4/5}$ and velocity $w$, compare to the lower bound at $v$ using \eqref{allupper} at $p$ on the two exterior pieces and at $p\pm h$ on the subsegment, where $h=k^{-1/10}$. We obtain
\begin{equation*}
 \min I_{p+h}-Ck^{-1/10}\leq w\leq\max I_{p-h}+Ck^{-1/10}\,.
\end{equation*}
For instance $k'(hw-b(p-h)+b(p))\leq Ck^{3/5}$. For $p$ sufficiently close to zero all the indicated contacts lie in $[-v_1,v_1]$. Otherwise \eqref{modb} applies with $l=(\log k)/10$. Thus $|w|\leq\max(|v|,v_1)+C(\log k)^{-1/2000}$. To reach any desired subsegment of duration at least $L$, take nested segments containing it, reducing the length at each step to its $4/5$ power or to the final length if larger. The sum of errors is at most $C'(\log L)^{-1/2000}$ by geometric summation in reverse order. This is less than $v_*-v_1$ for large $L$.
\end{proof}

\begin{corollary}\label{neighbors}
With the same conventions and failure bound, all adjacent differences of $H^d_{s,t}$ and $U^d_{s,t}$ in the window are bounded by $C L$ for $d\in P$. This holds also for changes of one station at either end of a point score when both velocities belong to $V$ and the duration is at least $L$.
\end{corollary}
\begin{proof}
For duration at least $L$ take the last $L$ time units of a maximizing path to the better endpoint. The start of that segment can reach the other endpoint since its velocity to it lies in $[-(1+v_*)/2,(1+v_*)/2]$ for large $L$. Impose the interior lower estimate on that compact interval as well. The old part earns at most $CL$ by \eqref{allupper} and the replacement earns at least zero. Use the first $L$ units for a change of start. Shorter affine evolutions use the word bound on intervals of length $L+2$, with the trivial trial of staying and $|d|$ bounded. The assertions for $U$ use the bounded price difference as well.
\end{proof}
