
\section{The beta and gamma families at both temperatures}\label{sec:gamma}

Let $(Z_t)_{t>0}$ denote a family of laws, using subscripts for parameters and taking independent samples unless the same variable is used twice. Use one of the following three choices.
\begin{enumerate}
\item At $\tau=1$, take $Z_t$ the logarithm of a rate-one gamma variable of shape $t$.
\item At $\tau=0$, take $Z_t$ the negative of an exponential variable of rate $t$.
\item At $\tau=0$, take $-Z_t$ integer valued with $\PP\{-Z_t\geq k\}=e^{-tk}$ for integers $k\geq0$.
\end{enumerate}
Write $\phi_t=\E Z_t$ and $q_t=\Var Z_t$. Fix $\kappa,b>0$. Table~\ref{tab:families} gives the four reward pairs, using independent $U=Z_\kappa$ and $V=Z_b$ at each site. It also specifies a variable $r$ that parametrizes the slope $\mu$ and the mean $P(\mu)$ of \eqref{meanrow}. The parameter $b$ is unused in the first two rows. The names refer to the positive-temperature laws.

\begin{table}[tbp]
\centering
\small
\begin{tabular}{@{}lllll@{}}
\toprule
Family & $(\eta_0,\eta_1)$ & $r$ & $\mu$ & $P(\mu)$\\
\midrule
Inverse gamma & $(-U,-U)$ & $(0,\kappa)$ & $\phi_r-\phi_{\kappa-r}$ & $-\phi_{\kappa-r}$\\[2pt]
Gamma & $(U,0)$ & $(0,\infty)$ & $\phi_r$ & $\phi_{\kappa+r}$\\[2pt]
Beta & $(U-W,V-W)$ & $(0,\infty)$ & $\phi_r-\phi_{\kappa+b+r}$ & $\phi_{\kappa+r}-\phi_{\kappa+b+r}$\\[2pt]
Inverse beta & $(W-U,V-U)$ & $(0,\kappa)$ & $\phi_r-\phi_{\kappa-r}$ & $\phi_{\kappa+b-r}-\phi_{\kappa-r}$\\
\bottomrule
\end{tabular}
\vspace{3pt}
\caption{Rewards and centering for the three choices of the base law. In the last two rows $W=U\oplus V$.}\label{tab:families}
\end{table}

For each family allow also the reflected model with exchanged components. Use $\tilde\mu=-\mu$, $\tilde P(\tilde\mu)=P(\mu)-\mu$, so the new velocities are $1-P'(\mu)$. In the beta case varying $\kappa,b$ already includes all such pairs of edge laws. This gives a second velocity interval for each fixed law.

\begin{theorem}\label{twelve}
For every choice in Table~\ref{tab:families}, take $r$ in the indicated interval. Then $P$ is smooth on the open interval of slopes with $P''>0$ and $0<P'<1$. In the coordinates of Section~\ref{sec:rows} with $m=\mu(r)$, the field conclusion of Theorem~\ref{directed} holds at $v=P'(m)$ with
\begin{equation}\label{Dforms}
 D=\frac{d\mu}{dr}(r)\,,\qquad
 \lambda=\frac{1}{2P''(m)}\,,\qquad
 B=\left(\frac{D^2}{4\lambda}\right)^{1/3}\,,\qquad
 A=\frac{2B^2}{D}\,.
\end{equation}
This holds with $m_N\to m$ in the same interval, for departure or arrival pairs, and for reflected models with the reflected centering and the same constants at corresponding slopes.

The velocity ranges in the table orientation are $(0,1)$ in both inverse families. In the gamma family the range is $(0,1)$ except with the geometric base, when it is $(0,e^{-\kappa})$. In the beta family it is $(0,v_*)$, with
\begin{equation*}
 v_*=
 \begin{cases}
 b/(\kappa+b)&\text{for the gamma and exponential bases},\\
 (e^{-\kappa}-e^{-\kappa-b})/(1-e^{-\kappa-b})&\text{for the geometric base}\,.
 \end{cases}
\end{equation*}
\end{theorem}

At positive temperature these are the four laws in \citet[(1.7)--(1.10)]{CN}, up to choice of axes and the common rate. Their local stationary identities are given there with references. The inverse gamma family gives the log-gamma polymer. For its landscape convergence see \citet[Definition 1.4 and Theorem 1.6]{Zhang} in the diagonal direction and \citet[Part P, theorem labelled \texttt{pol:loggamma}]{U} in interior directions. At zero temperature the inverse gamma family gives exponential and geometric vertex last passage. The inverse beta family with geometric base gives the negatives of the energies in \citet[(III.11)--(III.15)]{Thiery}, with $q=e^{-\kappa}$ and $q'=e^{-b}$. With exponential base these energies are in (V.8) there. Indeed $V-U$ is a difference of waiting times. For the geometric base, the probability of a nonnegative difference is $(1-e^{-b})/(1-e^{-\kappa-b})$ by summing the geometric series. The conditional nonnegative difference has law $-U$ and the conditional negative difference has law $V-1$ by memorylessness. For the exponential base the corresponding probability is $b/(\kappa+b)$ and the conditional laws are $-U$ and $V$. The first reward is the positive part in both cases.

We check the four rows in one calculation. It uses the independence of a total and a difference. This gives the local stationarity tests and the coupling for the beta family. We only need independent differences within each equilibrium row. There is no formula for a passage distribution in the argument.

\begin{lemma}\label{rowlemma}
For a pair law as in Section~\ref{sec:edges}, suppose at each $\mu$ we have independent $I,J$ with moments of all orders locally bounded in $\mu$. Suppose
\begin{equation}\label{assign}
 \E I=P(\mu)\,,\qquad \E(I-J)=\mu\,,
\end{equation}
and for $\Delta$ of law $I-J$ independent of the rewards,
\begin{equation}\label{localstat}
 I'=\eta_0\oplus(\eta_1+\Delta)\,,\qquad J'=I'-\Delta\,,\qquad (I',J')\law(I,J)\,.
\end{equation}
Then there is a field as in \eqref{edgerec} with stationary differences, the stated independence of a row from earlier rewards, and \eqref{meanrow} and \eqref{momrow}. If $\Var(I-J)$ is continuous and positive at $m$, then \eqref{rowtest} holds with its value at $m$.
\end{lemma}
\begin{proof}
Start at the top of a finite interval of layers with independent differences $\Delta_i=H_{s+1}(i+1)-H_{s+1}(i)$ of the specified law, independent of all earlier pairs. Pin one value and use \eqref{edgerec}. At site $[s,i]$ the two differences from the successors are $I'_i,J'_i$ in \eqref{localstat}. These variables, over both indices and components, are independent since each site uses a separate $\Delta_i$ and its own pair. The new row differences $I'_{i+1}-J'_i$ are thus independent with the original law. Iterate. The laws of rewards and differences, discarding the pin, are consistent on all such intervals. They define a stationary law on the lattice by \citet[Theorem 2.1.21]{Dur}, applying the extension to real coordinates and taking one countable intersection for the identities. Means follow from \eqref{assign} by telescoping.

For an even integer $p\geq2$ the expansion of the $p$-th centered moment of a sum of $k\geq1$ consecutive increments has only $O_p(k^{p/2})$ potentially nonzero terms, since each index must occur at least twice. The moments are locally bounded, giving \eqref{momrow} and all smaller orders. For the reflected row in \eqref{rowtest}, round every spatial argument down to the mesh. The increment from $y$ to $z$ after rounding is centered and independent of all earlier differences used by the two maxima. The unit variance on this mesh converges to $\Var(I-J)$ at $m$ by additivity. Replacing rounded by interpolated values costs $O(N^{-1/3})$ in $L^2$ at each argument, so both tests follow by the Lipschitz bound for the maxima and Cauchy--Schwarz.
\end{proof}


\begin{proof}[Proof of Theorem~\ref{twelve}]
\step{Base laws}
For independent $X=Z_s,Y=Z_t$ in each of the three cases we have
\begin{equation}\label{split}
 X\oplus Y\law Z_{s+t}\,,\qquad X\oplus Y\text{ is independent of }X-Y\,.
\end{equation}
For gamma variables this is the sum and proportion identity \citep[proof of Lemma 3.2, p.~12]{Log}. At zero temperature the minimum of the two waiting times has survival function the product of the two survival functions. Conditional on both waits being at least $u$, subtracting $u$ from both preserves their joint distribution, for every admissible $u\geq0$ on the line or on the integers. This proves independence of their difference from the minimum, including ties. In all cases $X-(X\oplus Y)$ and $Y-(X\oplus Y)$ are functions of the difference. All variables $Z_s$ have moments of every order locally bounded on $s>0$, by the densities or the geometric series. The same holds for finite expressions below by $|x\oplus y|\leq |x|+|y|+\log2$.

In the order of the three base laws,
\begin{equation*}
 \phi_t=\psi(t),\quad -1/t,\quad -1/(e^t-1)\,,
 \qquad
 q_t=\phi'_t=\sum_{k\geq0}(t+k)^{-2},\quad t^{-2},\quad \sum_{k\geq1}ke^{-kt}\,,
\end{equation*}
where $\psi=\Gamma'/\Gamma$. For the first law differentiate $\log\E\exp(u Z_t)=\log\Gamma(t+u)-\log\Gamma(t)$ at zero and use \citet[(5.2.2) and (5.15.1)]{NIST}. For the others the formulas follow by differentiation of the elementary transforms.

\step{Local stationarity}
In each case we realize the input $\Delta$ and the rewards with the required independence and verify that the outputs are independent. We denote these outputs by $I,J$ in the check. We obtain $\Delta=I-J$ and the means of Table~\ref{tab:families}. In particular this verifies the self-consistency of the input law in Lemma~\ref{rowlemma}.

\smallskip\noindent
\textsc{Inverse gamma.}
Let $X=Z_{\kappa-r}$, $Y=Z_r$ be independent and put $T=X\oplus Y$. Use rewards $(-T,-T)$ and $\Delta=Y-X$, independent by \eqref{split}. Then $I=-T+(0\oplus\Delta)=-X$ and $J=-Y$.

\smallskip\noindent
\textsc{Gamma.}
Let $X=Z_r$, $Y=Z_\kappa$ be independent. Use rewards $(Y,0)$ and $\Delta=X$. Then $I=T=X\oplus Y$ and $J=T-X$ are independent by \eqref{split}.

\smallskip\noindent
\textsc{Beta.}
Use independent $X=Z_r$, $Y=Z_\kappa$, $Z=Z_b$ and put
\begin{equation*}
 T=X\oplus Y\,,\qquad V=Y\oplus Z\,,\qquad W=T\oplus Z=X\oplus V\,.
\end{equation*}
Use rewards $(Y-V,Z-V)$ and $\Delta=X-W$. These are independent since the reward pair is independent of $(X,V)$. Distributivity gives
\begin{equation*}
 (Y+W)\oplus(Z+X)= (Y+T)\oplus(Z+T)=V+T\,.
\end{equation*}
Thus $I=T-W$ and $J=T-X$. The latter is independent of $(T,Z)$ by \eqref{split}, hence of $I$. Since $W$ is independent of $X-W$ by \eqref{split} on $(X,V)$, we have $\Var\Delta=q_r-q_{\kappa+b+r}$.

\smallskip\noindent
\textsc{Inverse beta.}
Use independent $X=Z_r$, $Y=Z_{\kappa-r}$, $Z=Z_b$, and put $T=Y\oplus Z$, $V=X\oplus Y$. Use rewards $((V\oplus Z)-V,Z-V)$ and $\Delta=X-Y$. The difference is independent of $(V,Z)$. Since
\begin{equation*}
 (V\oplus Z)\oplus(Z+X-Y)=V\oplus(Z+V-Y)=V+T-Y\,,
\end{equation*}
we have $I=T-Y$ and $J=T-X$. The former is independent of $(T,X)$ and hence of $J$.

\smallskip
In the other three cases besides beta the input is a base variable or a difference of independent base variables. Thus in all four cases $\Var\Delta=\mu'(r)>0$ by the formulas for $q$ and the strict decrease of $q$. In particular slope is a valid parameter with smooth inverse, and the estimates are locally uniform in slope.

\step{Curvature}
The functions $q,-q'$ are strictly positive and strictly log convex with positive second logarithmic derivative. Indeed each is a Laplace transform of a positive measure on $(0,\infty)$ not concentrated on one point. For the power terms use
\begin{equation*}
 (t+k)^{-2}=\int_0^\infty u e^{-tu-ku}\dd u\,.
\end{equation*}
The second derivative of the logarithm is the variance under the normalized exponentially weighted measure, by differentiating twice. For the geometric base there are positive masses at every positive integer. All differentiations converge locally uniformly for $t>0$. It follows that $q_{r+c}/q_r$ has strictly positive derivative in $r$ for fixed $c>0$, and likewise for $-q'$.

For the four rows respectively, division of the derivatives in Table~\ref{tab:families} gives
\begin{align*}
 v_1&=\frac{q_{\kappa-r}}{q_r+q_{\kappa-r}}\,,&
 v_2&=\frac{q_{\kappa+r}}{q_r}\,,\\
 v_3&=\frac{q_{\kappa+r}-q_{\kappa+b+r}}{q_r-q_{\kappa+b+r}}\,,&
 v_4&=v_1\left(1-\frac{q_{\kappa+b-r}}{q_{\kappa-r}}\right)\,.
\end{align*}
All lie in $(0,1)$. The first, second and fourth have strictly positive derivatives by $q'<0$ and the ratio inequality just proved. For the third, $v_3/(1-v_3)$ is the integral of $-q'_{r+t}$ on $[\kappa,\kappa+b]$ divided by the integral on $[0,\kappa]$. The logarithmic derivative of either integral is the weighted mean of $(\log(-q'))'(r+t)$ on its interval, with weights $-q'_{r+t}$. The first mean is strictly larger. Thus $P''(\mu(r))=v_i'(r)/\mu'(r)>0$ in every case.

All left limits of the velocities are zero because $q_r$ diverges as $r\downarrow0$. The right limits of the first and fourth are one for the same reason. At infinity the three pairs $(q_t,-q'_t)$ are componentwise asymptotic to
\begin{equation*}
 (t^{-1},t^{-2})\,,\qquad (t^{-2},2t^{-3})\,,\qquad (e^{-t},e^{-t})\,,
\end{equation*}
respectively, by integral comparison for the series of powers and the first term for the geometric series. Substitution into $v_2$ and the two integrals for $v_3$ gives precisely the right limits stated in the theorem.

\step{Field convergence}
The first two rows use case 1 of Proposition~\ref{edges}, the third uses case 3 by \eqref{split}, and the fourth uses case 2 by $(U\oplus V)-U=0\oplus(V-U)$. Lemma~\ref{rowlemma} therefore gives all required row properties and both tests. For reflected models exchange $I,J$ and negate $\Delta$ in \eqref{localstat}. This gives the same independent output laws in exchanged order, since adding $-\Delta$ to the first original expression gives the second. Now $\E J=P(\mu)-\mu$ and the variance and second derivative in \eqref{Dforms} are unchanged. Apply Proposition~\ref{edges}.
\end{proof}


\subsection{The missing interior speeds}
In the following result include both orientations for a given law when determining the range in Theorem~\ref{twelve}. In particular for beta the range from the second orientation starts at $1-v_*(b,\kappa)$, with the parameters exchanged.

\begin{proposition}\label{missing}
For each model of Theorem~\ref{twelve} and each $v\in(0,1)$ outside the stated ranges, the score from $[0,0]$ to $[n,\lfloor nv\rfloor]$ is nonpositive and divided by $n$ tends to zero in probability. For these velocities no fixed affine centering in time and displacement and positive constant multipliers of the $1:2:3$ scales can give the field conclusion at $v$.
\end{proposition}
\begin{proof}
It suffices to use departure pairs, since reversal and translation give the same fixed-pair law for arrival pairs. The relevant models are gamma with geometric base and beta with each base, including their reflections. At zero temperature at least one reward is zero and neither is positive. In the positive-temperature beta model the two exponentials sum to one, giving a transition probability and total endpoint mass one.

Use these probabilities at positive temperature. At zero temperature choose an edge of reward zero, resolving ties with independent coins of fixed bias. In the environment averaged law the station increases by independent Bernoulli steps, by freshness of each new layer. We may take their mean exactly $v$.
\begin{itemize}
\item With gamma and geometric base the possible means form $[e^{-\kappa},1]$.
\item For beta with gamma base the probability of an increase averages to $b/(\kappa+b)$ by the gamma proportion law. For beta with exponential base the probability of $V>U$ equals $b/(\kappa+b)$.
\item For beta with geometric base the interval is $[\PP\{V>U\},1-\PP\{U>V\}]$. The left endpoint is $e^{-\kappa}(1-e^{-b})/(1-e^{-\kappa-b})$ by the geometric series. The right endpoint is $1-v_*(b,\kappa)$.
\end{itemize}
Reflections exchange increases and stays.

Take $h=\lfloor(1-\delta)n\rfloor$ with $0<\delta<1/2$. The mass at layer $h$ within distance $\delta n\min(v,1-v)/2$ of $vh$ tends to one in probability. Indeed the expectation of the mass outside tends to zero by the Bernoulli variance bound. With probability tending to one some station there has mass at least $1/(2h+2)$. Choose it measurably from the first $h$ layers. Its score is at least $-\log(2h+2)$ in both cases and it can reach the target for large $n$. From there take a prescribed feasible continuation determined by the station and target. The continuation uses independent fresh layers with bounded first absolute moments. Its expected absolute cost on the success event is at most $C(\delta n+1)$. Superadditivity, Markov's inequality and then $\delta\downarrow0$ prove the first assertion.

An affine centering with nonzero linear growth along $v$ therefore destroys tightness. Otherwise the centered score is bounded above by a constant for these endpoints. After division by a positive multiple of $n^{1/3}$ every possible limit is supported in $(-\infty,0]$. The landscape at $(0,0;0,1)$ has the GUE Tracy--Widom law \citep[Definitions 1.2 and 10.1 and Theorem 2.3]{DOV} with unbounded right support \citep[Theorems 1.1 and 1.3 with $\beta=2$]{RRV}. The rounded endpoints tend to the specified arguments, contradicting the field conclusion.
\end{proof}

This obstruction concerns the fixed affine centering and the field limit. It leaves the fluctuation scale at the separating speeds undetermined here.

