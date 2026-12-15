
\section{Moving two sets of starts apart}\label{sec:move}
In the transposed rule every used mark has its source at the ringing station. We can therefore transfer a prefix using only types determined immediately before the mark. The next comparison adapts the saving at a switch of \citet[Propositions \texttt{c:shift} and \texttt{s:save}]{AP}. It uses the two rows of \eqref{cases} separately.

\subsection{Assigning the clocks}
Work in the setting of Section~\ref{sec:contact} with $\BK$. Translate the first family by a fixed integer $u$ and leave the second fixed. Translate both offers of the first family with it, including the terminal function. Thus an old route if translated exactly would have unchanged total. The two terminal functions in the new problem may differ. Keep the lag. Write $U'$ for the new optimum.

At each time a column $i$ of strict type one requests that its old clock be used at $i+u$ in the new field. A column of strict type two requests its own clock at $i$. Read the type at the cut just before each mark, making no request from an unreachable column. Settle conflicts by a fixed priority between the two families, and use fresh independent clocks at targets with no request. The old field continues to use all its own clocks. The rule is defined also at exceptional lags by a deterministic choice in ties.

The new clocks are independent of one another and of rate one. We also need a conditional version. For a fixed set of target columns and a common deterministic interval, the law there is unchanged given the old clocks outside a square containing those columns and all their possible sources on that interval. To see this expose all clocks except the finitely many possible old sources and fresh target clocks during that interval. Expose the times of their superposition. At each time its label is uniform and independent of preceding labels by the Poisson conditional law. The rule using the exposed past selects one distinct label for each target. The probabilities of the targets and their complement are therefore fixed even given all the times and preceding labels. Poisson splitting gives the assertion. Marks outside this superposition cannot jump at one of the target columns under the rule. The construction on the full slab is measurable since the old types have a finite reachable diagram almost surely. We use this construction separately at every lag with the same measurable rule.

For $u=-m<0$ no conflict is possible by ordering. Every strict prefix transfers, and therefore $U'\geq U$ for almost every lag.

\subsection{An improvement}
Fix $K_0\geq1$. Consider a route of the second family with total at least $U-K_0$, starting at a strict second offer, optimal in its own family to each station it visits and passing through a station of strict type one. Along such a route the best first prefix minus the best second prefix is nondecreasing by substitution. Let $t$ be the first switch to type one, and $i$ the station just after the switch. Take also a strict first maximizing prefix to this station, followed by the same old continuation. Both routes are within $K_0$ of winning. Before the switching mark the two prefixes are within two columns of each other. In particular $E_p(K_0+3,l)$ holds for $p=(\lfloor t\rfloor,i)$.

\begin{proposition}\label{save}
Use either row of \eqref{cases}. For $r\geq m_N$ a large enough integer and $m\geq C_1 r$, use the preceding coupling with $u=-m$. At lag $l$ suppose such a switch exists with $t\geq C_2 r$, or with distance at least $C_3 r$ from the second starting column to the start of every strict first prefix reaching the switch. Outside old events of integrated lag probability at most $C e^{-c r^{4/5}}$, the conditional probability given the old clocks of $U'\geq U+1$ is at least
\begin{equation}\label{saveprob}
 \exp(-C r\log r)\,.
\end{equation}
Constants can depend on $K_0$. In the second row one can thus prescribe the exceptional integral to be at most a prescribed $\eps>0$ with a fixed $r$ and positive success probability, uniformly in $N$.
\end{proposition}
\begin{proof}
Require $\G_p(r)$ by Proposition~\ref{contacts}. Both routes have a fixed velocity margin $\eta>0$ from the two speed boundaries on all segments containing the switch with length at least $D_1 r$. Take $S$ a large integer multiple of $r$ and $D'$ a sufficiently large fixed integer multiple of $S$, writing $C_2 r=D'$. With $C_3$ large, the word test forces $t\geq D'$ also in the separation alternative.

Set $j=i+\lfloor(1-\eta/2)S\rfloor$. On $[t-S,t-S+\delta S]$ for small fixed $0<\delta<\eta/8$, the second prefix is strictly to the left of $j$ and still strict of type two, by applying the angle estimate to the remaining segments to the switch. Hence $j$ is never of strict type one there. Take old connections from the first prefix at $t-D'$ to $j$ at $t-S$, and from $j$ at $t-S+\delta S$ to $i$ just before the switch. Their displacements have absolute values at most $(1-\eta)D'+S+2$ and $(1-\eta/2)S+1$ respectively. Use the local connection test on a fixed enlarged velocity interval, with $D'/S$ and $S/r$ large. For the second test the stations are within $C S$ of $p$, so use the first dyadic length above $S$ and the endpoint range in the test. For the first use the corresponding length for $D'$. Both paths and the old portion they replace use at most $C D'$ marks in a square of radius $C_4 D'$ about $p$ by the word tests.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1.14cm,y=.85cm,>=Stealth]
\draw[thick,blue!70!black] (0,-1.15)--(2,-.92)--(4,-1.4)--(6.5,0)--(8,.15);
\draw[thick,orange!75!black] (0,.3)--(2,.54)--(4,.4)--(5,.46)--(6.5,0);
\draw[dashed,thick] (0,-1.15)--(4,1.55) (5,1.55)--(6.5,0);
\draw[green!50!black,very thick] (4,1.55)--(5,1.55);
\foreach \x in {4.1,4.28,4.45,4.6,4.85}{\fill[green!40!black] (\x,1.55) circle (2pt);}
\foreach \x in {0,4,5,6.5} {\draw[gray,dotted] (\x,1.75)--(\x,-1.7);}
\node[below] at (0,-1.7) {$t-D'$};
\node[below left] at (4,-1.7) {$t-S$};
\node[below right] at (5,-1.7) {$t-(1-\delta)S$};
\node[above] at (4.5,1.64) {$j$};
\node[above right] at (6.5,.1) {switch at $i$};
\end{tikzpicture}
\caption{The detour before translation. The waiting station lies beyond the second prefix. After translation the waiting interval has fresh clocks.}
\end{figure}

Enlarge this square by a fixed factor to include neighboring columns. Throughout $[t-D',t)$ the strict first prefix stays within $C_4 D'$ of $i$. Thus at the translates by $-m$ of the connections and waiting station, no old type two source makes a request, for $m>3C_4 D'$ with $C_4$ sufficiently large. At $j-m$ during the waiting interval there is no request at all.

\step{Time gaps}
In the enlarged square require a count of at most $C_5 r^2$ and the following gap condition. The product of each collection of at most $C_6 r$ distinct gaps in the ordered times, including the exterior gaps and capping each gap at one, is at least $\exp(-C_7 r\log r)$. Take $C_6 r$ large enough for all marks used by the two connections. Also require that no two distinct times differ in absolute value by an amount within $e^{-r}$ of $D', S$ or $(1-\delta)S$.

At a prescribed square these tests fail with probability at most $C e^{-cr}$. Use the Poisson tail and the second factorial moment formula for the count and pair tests. Given count $k\leq C_5 r^2$, the gaps divided by the side length are uniform on the simplex of $k+1$ parts by the order statistic density. The density of each list of $b\leq k$ specified parts is bounded by $k^b$ by integrating out the remaining parts. Their product to power $-1/2$ thus has mean at most $(2k)^b$, also bounding the corresponding moment of the capped gaps. For all $k+1$ parts omit a largest part, paying at most $(k+1)^{3/2}$ for its lower bound and choice. This includes the deterministic gap for $k=0$. Markov's inequality and the union over at most $(C_5r^2+2)^{C_6r+1}$ choices give the assertion for large $C_7$. The last assertion of Proposition~\ref{contacts} permits imposing these local tests at $p$ within the stated exceptional integral.

\step{Using fresh clocks}
Transfer the first prefix up to $t-D'$. In the two chosen connections use each requested old mark at its translated column. For every remaining mark require a fresh mark at its translated source in the preceding gap, capped at one and shortened at an intervening one of the three cuts $t-D',t-S,t-(1-\delta)S$. Use the middle third of this shortened interval. The windows are disjoint, respect both cuts and order, and are free of requests. Indeed the type of the untranslated source is unchanged up to the mark throughout the window since only it and its neighbors can change it. A request from type two at the translated source has already been excluded. At most three gaps are shortened, each to at least $e^{-r}$ before taking thirds by the pair test with the switch time. Thus the product of the window lengths is at least $\exp(-C r\log r)$. For length $u\leq1$ the fresh probability is at least $u/2$.

In the waiting interval at $j-m$ require $\lceil C D'+K_0+2\rceil$ fresh stays, enough to more than replace the lost prefix reward. Requiring a mark in each of that many equal subintervals costs at most $C' r$ in negative log probability. The fresh requests in the two connections have disjoint times from the waiting interval. At the translated $i$ ignore the switch mark. Copy the suffix after it, since each used source there was strict of type one along the second-family route after switching. This route with translated first-family offers beats $U$ by at least one, proving \eqref{saveprob}.
\end{proof}

