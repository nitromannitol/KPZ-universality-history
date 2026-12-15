
\section{The individual tail test}\label{sec:jump}

Set $b_j^*=b_j(0)$ and write $G^0,G^b,G^X$ for the uncentered aggregates in the fixed law, with the shifts added, and with all changes in \eqref{sitecouple}, respectively. From $G^b$ on a layer interval $(l,k]$ subtract the sum of the $b_j^*$ there. Relative to $G^0$ the remaining change on a path in $|u|\le R$ has absolute value at most
\begin{equation}\label{sumshiftvar}
                      \sum_{l<j\le k} V_j(R).
\end{equation}
This comparison applies to the aggregate on any family restricted to that window.

\begin{proposition}\label{jumps}
Under the assumptions of Section~\ref{sec:array}, if \eqref{arraycount} holds, then, uniformly on compact sets of grid pairs,
\begin{equation}\label{compactagree}
                          (G^X-G^b)/a\pto0 .
\end{equation}
Conversely if the field of $X$ has the asserted limit under any of the indicated centerings and units, then \eqref{arraycount} and \eqref{compactagree} hold.
\end{proposition}
\begin{proof}
The errors $E_z$ can be omitted throughout the argument. By \eqref{thinerror} and the deterministic speed bound they change all the relevant scores by $o(a)$ with probability tending to one, including all restrictions to specified families. The same is true with any fixed enlargement of the time and space box.

\step{Sufficiency}
We have \eqref{basetest}--\eqref{farjump}. Subtract the plane for the fixed law and the sum of the $b_j^*$ over each interval. On compact moving windows there are no jumps with probability tending to one by \eqref{nearjump}. By Lemma~\ref{paydistance} and the basic homogeneous limit, restricting the fixed-law problem to a sufficiently large fixed window leaves the aggregate at least $-La$ with arbitrarily high probability for suitable $L$. Thus by \eqref{sumshiftvar}, the shifted field restricted to that window has the same lower bound with a larger fixed constant. On this window the full problem has this lower bound too, by \eqref{nearjump}.

For all large dyadic $R$, paths of maximal absolute moving position in $[R,2R)$ have aggregate in the shifted field at most $-c_C a R^2/2$ with arbitrarily high probability simultaneously. Indeed use Lemma~\ref{paydistance} and absorb \eqref{sumshiftvar} at $2R$ by \eqref{subquadratic}, enlarging the box constant there to cover all possible radii. By \eqref{jumpbudget} the additional gain in the full field is at most $o_{\PP}(1)a(1+4R^2)$ simultaneously. Both fields can therefore discard all paths leaving a second sufficiently large fixed window at a loss of $o(a)$ by geometric summation, choosing its size after the lower bound. Inside this window use \eqref{nearjump} again. This proves \eqref{compactagree}.

\step{Necessity inside fixed windows}
Suppose the limit holds. The paid-vertex recursion in the answer to the first question gives \eqref{Lindeberg}, and therefore \eqref{basetest} and \eqref{nearjump}. By Lemma~\ref{escapeconverse}, the full and restricted scores agree up to $o_{\PP}(a)$ in the two limits there. With fixed radius there are no jumps inside with probability tending to one. The identical restriction of $G^b$ can be undone by Lemma~\ref{paydistance} as above without using \eqref{jumpbudget}. This proves \eqref{compactagree} already. In particular, by using \eqref{sumshiftvar} on a sufficiently large fixed window, for any one fixed pair of limiting arguments the full score minus the fixed-law plane and the sum of $b_j^*$ is tight in units of $a$, independently of the centering used for the assumed limit.

\step{Necessity outside fixed windows}
Suppose now that \eqref{farjump} fails along a subsequence for $C,\epsilon$ fixed. By \eqref{nearjump} and independence, there are $R_n\to\infty$ and $p>0$ such that with probability at least $p$ there is a site $z=(x,j)\in B_n(C)$ satisfying
\[
               |u_z|\ge R_n,\qquad J_z>\epsilon a(1+u_z^2).
\]
Indeed remove each fixed inner window in turn, using $1-\prod(1-p_i)\ge1-\exp(-\sum p_i)$. We keep all these tests, writing $I_z$ for the event at the individual site and $\mu=\sum_z\PP(I_z)\ge p$.

Take the endpoints at times $\pm Tn$ at stations nearest to $\pm v Tn$ with $T$ a sufficiently large fixed integer. Both chords through $z$ have velocities in the regular neighborhood of $v$. Indeed their deviations are at most $(a^2|u_z|+1)/((T-C)n)$ and $|u_z|\le 2Ca$. In the fixed law the centered aggregate through this site is bounded below by
\begin{equation}\label{detourfar}
           -C_2 a(1+u_z^2)/(T-C)-O_{\PP,T}(a)
\end{equation}
uniformly in a deterministic $z$ conditional just on $I_z$, which leaves the fixed-law array fresh. For each chord take the tangent at its actual velocity, using just the uniform lower bound on deterministic pairs from the proof of Theorem~\ref{powerresult}. To see the uniformity, use the lower bound for clipped scores there with Lemma~\ref{allcuts} and then \eqref{paypower}. The errors \eqref{smallpay} and the two $o_{\PP}(a)$ endpoint errors of \eqref{vtail} at a deterministic pair are uniform on the compact label interval. The change back costs at most the squared moving displacement divided by duration times an absolute constant, by the local bound on $|f''|$. We may require each of the two paths to stay within $|u_z|$ in moving units of the straight line between its ends. In the frame of each actual velocity, the aggregate of excluded paths in that centering is at most $a[O_{\PP,T}(1)-c_T |u_z|]$ by \eqref{chargepower} with its diameter penalty, using \eqref{cubicscale}. Since $|u_z|\ge R_n\to\infty$, this restriction does not affect \eqref{detourfar}. Composition at $z$ counts its arrival just once. In particular $C_2$ is independent of large $T$.

For each fixed $z$, conditional on $I_z$ and on the fixed-law data, a fixed path through $z$ has probability at least $p_T>0$ of avoiding all negative jumps, by \eqref{clearway} in a larger box. For maxima take a fixed choice of optimizer through $z$ within the indicated tubes in the fixed law. For sums the expected surviving fraction of the corresponding partition function is at least $p_T$, so with probability at least $p_T/2$ at least $p_T/2$ survives. In either case impose this survival test and \eqref{detourfar} with a fixed error constant, the latter chosen so that its conditional probability given $I_z$ is at least half.

The number $N$ of sites passing all three tests has $\E N\ge p_T\mu/4$ and $\E N^2\le\mu+\mu^2$, the latter by dropping all requirements except the independent $I_z$. Cauchy--Schwarz gives $\PP(N>0)\ge c_{p,T}>0$. No estimates for an optimizer chosen after observing the field of jumps are needed.

Thus after subtracting also the sum of $b_j^*$, we can add at least $J_z-o(a u_z^2)+\log(p_T/2)$ to \eqref{detourfar} for the full score. Indeed use \eqref{sumshiftvar} at $2|u_z|+2$ and \eqref{subquadratic} for each fixed $T$. Choose $T$ with $C_2/(T-C)<\epsilon/2$ before taking the limit. With probability bounded away from zero the centered score divided by $a$ then exceeds every fixed constant as $n\to\infty$. This contradicts the tightness just obtained and proves the proposition.
\end{proof}

