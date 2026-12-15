
\section{Which endpoint rewards can be counted?}\label{sec:endpoints}
We complete the proof of Theorem~\ref{row}. Take fixed $i_0,i_1$, $j=1+\min(i_0,i_1)$, and now use the units $T,w_T,h_T$ of \eqref{units}. Recall $M_T=T a_T^2\asymp T w_T$. By Lemma~\ref{neighborhood} and tightness of the field $\bar L_T$, on the lattice in each compact set we have simultaneously
\begin{equation}\label{ends}
 -o_{\PP}(1)\leq\bar L_T-L_T^{i_0,i_1}
 \leq o_{\PP}(1)+C\frac{N_j(U)+N_j(V)}{a_T}\,.
\end{equation}
Indeed the bounded shifts of the endpoints give a negligible modulus on a fixed enlargement and \eqref{sites} applies to the positive corrections. Linear interpolation preserves the bounds using the same convex combinations on the right. Thus convergence jointly with $\bar L_T$ holds on finite lists, also for varying arguments. For convergence in measure on each compact set, the expected volume where a site term exceeds $\eps$ tends to zero by \eqref{ordstat} and integration. These observations apply to finite collections by union bounds.

\step{Sufficiency}
For uniform convergence the count of possible endpoints is $O(M_T)$ and for a fixed pair of time slices it is $O(a_T^2)$ including interpolation layers. Use \eqref{ordstat} and the union bound in \eqref{ends}.

For $1\leq r<\infty$ suppose that $M_T S(\eps \Xi_T)^j\to0$ for all $\eps>0$, where in this section $\Xi_T=a_T M_T^{1/r}$. With probability tending to one all the endpoint terms $N_j$ on the compact enlargement are at most $\Xi_T$. We have
\begin{equation}\label{inttail}
 \frac{\E[N_j^r\ind_{\{N_j\leq \Xi_T\}}]}{a_T^r}\longrightarrow0\,,
\end{equation}
writing $N_j$ here for the value at one site. Indeed set $T_l=\lfloor 2^{-l}T\rfloor$ for successive $l$ down to $T_l=1$. By subadditivity and monotonicity of $a_T$ the ratios $\Xi_{T_l}/\Xi_{T_{l+1}}$ are bounded by a fixed constant for $T_{l+1}\geq1$. Thus the contribution to the numerator from $(\Xi_{T_{l+1}},\Xi_{T_l}]$ is at most
\begin{equation*}
 C a_{T_l}^r M_{T_l} S(c \Xi_{T_l})^j
\end{equation*}
by \eqref{ordstat}. The factor after $a_{T_l}^r$ is bounded and tends to zero at each fixed $l$. Divide by $a_T^r$ and sum using the geometric bound of \eqref{scale}. The remaining bounded interval is negligible. This proves \eqref{inttail}. Integrate the interpolated bound in \eqref{ends}, truncating each site term first, and use convexity of the $r$th power, \eqref{inttail} and Markov's inequality. This proves sufficiency on each compact, hence locally.

\step{Necessity}
Tightness in each stated topology would force the difference from $\bar L_T$ to tend to zero in probability in that topology. Indeed every joint subsequential limit of the tight pair agrees on a countable dense set for the continuous topologies and agrees in measure for $L^r$, by the convergence already proved. This also gives the assertion on a fixed pair of time slices using continuous spatial functions.

Suppose first that $i_0\leq i_1$. At a start $U$ consider the event that all $j$ possible sites on its first paid layer have rewards below $-u$. This event has probability $S(u)^j$. For all ends in a fixed compact target rectangle separated in time from a compact rectangle of starts, \eqref{above} applied after omitting this first layer gives, on this event,
\begin{equation}\label{spike}
 L_T^{i_0,i_1}\leq L_T^{i_0+1,i_1}-u/h_T
                 \leq\bar L_T-u/h_T+o_{\PP}(1)
\end{equation}
simultaneously at all such lattice pairs. The last error bound is an unconditional uniform estimate. With an interior margin we have at least $c M_T$ starts with disjoint first-layer sets. For a fixed starting time take its interpolation layer with time weight at least $1/2$. On this layer there are at least $c a_T^2$ starts with disjoint sets. Take $u=\eps a_T$. If the appropriate test fails, along a subsequence the probability of at least one event stays bounded away from zero by independence. All other corners have the uniform lower bound on the difference in \eqref{ends}. Thus even at an interpolated starting time the difference at the spatial location of the chosen site is bounded below by a fixed positive amount outside a vanishing error. This contradicts the uniform convergence in probability of the difference.

For $L^r$ take $u=\eps a_T M_T^{1/r}$. On a rectangle of starting arguments about a chosen site of side lengths $1/(2T)$ and $1/(2 w_T)$, this lattice site has interpolation weight at least $1/2$. Indeed space is interpolated on its layer before time interpolation. The terminal rectangle may be decreased by a fixed margin. Using \eqref{spike} for every terminal corner and \eqref{ends} for the other starting corners, the integral of the $r$th power of the absolute difference is bounded below by a positive constant outside a vanishing error on the event of at least one such start. The volume of the starting rectangle is comparable to $1/M_T$. Independence forces the claimed test. When $i_1<i_0$ reverse both coordinates to use the same argument. This completes the proof of Theorem~\ref{row}.
