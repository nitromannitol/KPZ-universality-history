
\section{Repeated meetings near a contributing site}\label{sec:nested}

Use the same two ordinary problems as in Proposition~\ref{keep}, one for each group with its own offers. We now use \eqref{twomom} to obtain many good radii for a site selected by either weight. The argument uses the nested conditional tests of \citet[Lemmas \texttt{o:cylinder}, \texttt{o:renew} and \texttt{o:project}]{AP}, as in \citet[Section 27]{BD}.

\begin{proposition}\label{manymeet}
Fix $D_0\ge2$, $0<\epsilon<1/4$ and $\delta>0$. There exists $\vartheta>0$ such that, except with probability $C n^{-c}$, at every positive site of \eqref{sites} at least a fraction $1-\delta$ of the radii of \eqref{exradii} have the following property. In the coordinates \eqref{coordinates} at that site take the ordinary paths of each group of slack at most $\vartheta$ and staying within $|y|\le D_0$ over $|u|\le8$. Within each group, for every two such paths,
\begin{enumerate}
\item their positions at every cut in $|u|\le4$ differ by at most $\epsilon$,
\item they have a meeting on every interval of length at least $\epsilon$ in $|u|\le4$.
\end{enumerate}
\end{proposition}

\begin{proof}
Take the paths of item 1 of Proposition~\ref{keep}, the same pair at all radii. At each radius round the site $o$ to $z=z_r(o)$ on a grid of time spacing $r$ and station spacing $\lfloor W_r\rfloor$, rounding the station on the line through the site at the new time. Use \eqref{cylinder} for the distinct resulting centers with $a=6r$ and a fixed $D$ to be chosen. These centers obey the multiplicity and time margins in Proposition~\ref{countmeet}. Every cylinder and the larger local time windows in the proof are in the part of the experiment with common fine spacing $d$ by \eqref{sites} and \eqref{exradii}. For applications of the constant-spacing estimates we may end both problems at $q$ with the matrix continuations as terminal offers, conditioning on the later data. Their possible terminal stations form finite lists. A path of the specified slack retains at most that slack on this restriction with the best continuation, and ordinary witnesses continuing together can use the same best continuation.


\step{Regular occurrences}
At each site use Proposition~\ref{freq} with the original and the conditional refresh tests at some large fixed $Z$. It gives both on all but a fraction $\delta/4$ of the radii, simultaneously for all sites, with error $O(n^{-10})$, independently of the choice of $D$. Together with the conclusions and motion bounds of Proposition~\ref{keep}, these imply the following assertions, calling the corresponding radii regular.

The two supplied paths have slack at most one in $r$ units and no meeting up to $t_z-4a$. Their positions and absolute scores of pieces are bounded in these units on $|t-t_z|\le20a$. In fact each visits a point in the unit box at $o$ by the cell width and the common exit. Apply Lemma~\ref{near} on each side with the long chord bound of Proposition~\ref{keep} over a length of order $r n^{h_0/2}$ in physical time. For every path tested in the statement with $\vartheta\le1$, the endpoints at $u=\pm8$ are bounded by assumption. Its score between them has a lower bound by Proposition~\ref{compact} and substitution. Thus we have the uniform bounds there, including the movement modulus. The constants in all these bounds are fixed before $D$.

Choose $D$ larger than ten times the position bounds plus ten. We have the regular occurrences of Corollary~\ref{detect}, hence $D_z=1$ and \eqref{outercount}. The constant for $I_z$ and the cost of restoration in that corollary are independent of $\vartheta$.

\step{A test on one cylinder}
Given $\mathcal F_z$, take best prefix and suffix offers at the time faces of $\mathcal C_z$ separately in each group, restricting the crossing to use just the stations and data in the cylinder as in Section~\ref{sec:separation}. Use coordinates centered now at $z$ in $r$ units. Test paths of slack at most $2\vartheta$ in this optimization, staying within $|y|\le D-1$ and having crossing score at least $-M_1$ for a fixed $M_1$ specified below. In either group let $B_z$ record a failure of at least one of the two requirements with tolerances $\epsilon/2,\epsilon/8$, respectively, on $|u|\le5$.


For any fixed $\epsilon_1>0$,
\begin{equation}\label{cylbad}
                      \PP(B_z\mid\mathcal F_z)\le\epsilon_1
\end{equation}
when $\vartheta$ is sufficiently small and $n$ large. Apply Propositions~\ref{separate} and \ref{common} to $[-6,6]$ with finitely many fixed bands such that every interval of length $\epsilon/8$ under consideration contains one. Choose $H$ sufficiently large in terms of all the constants and the error, then take $2\vartheta\le H^{-L}$. The restrictions on the data are exactly those of the propositions.

\step{Detecting a failure at the next radius}
If a regular $r$ fails one of the assertions at $o$, and $r'\le r/B_1$ is another regular radius there, set $w=z_{r'}(o)$. We claim
\begin{equation}\label{cylstep}
     \mathcal C_w\subset\mathcal C_z\,,\qquad
              \E[I_w\ind_{B_z}\mid\mathcal F_w]\ge1/2
\end{equation}
for sufficiently large fixed $B_1$ depending also on $\vartheta$. Indeed $S_{r'}/S_r+W_{r'}/W_r\le C(r'/r)^\kappa$ by \eqref{pastpower}. This and the rounding give the containment. A separation failure near the smaller cylinder persists with separation above $\epsilon/2$ just before or just after its time interval, by moving the cut at most $20 r'$ and using the modulus at the larger radius. A meeting failure leaves a subinterval of length $\epsilon r/8$ wholly to one side of that time interval. The required enlargement to $|u|\le5$ at $z$ covers both operations by the time rounding and large $B_1$.


On every passing refresh of $\mathcal C_w$ restore the offending paths by Corollary~\ref{detect} on the side of that witness of failure. The slack in the full problem becomes at most $\vartheta S_r+C S_{r'}\le2\vartheta S_r$. On the time interval of $\mathcal C_z$ the unchanged pieces are portions of the offending paths and of the supplied paths from the same site, with their original bounds at $r$. There is at most one new link on each restored path. Its score is at least $-C S_{r'}$ and its range at most $C W_{r'}$ from the smaller center line. Thus the restored paths there stay in $|y|\le D-1$ at $z$ and have crossing score at least $-M_1$ for a fixed constant chosen from these bounds before choosing $\vartheta$. Their steps read data only in the cylinder by \eqref{thin}. Optimizing the exterior offers and restricting to this cylinder cannot increase their slack. This proves $B_z$ on each passing refresh. Use the probability estimate in the proof of Corollary~\ref{detect} at $w$ to obtain \eqref{cylstep}.


\step{Nested centers}
For fixed radii write $D_{z,w}$ for the indicator of \eqref{cylstep}. We have, with constants independent of the ratio of the two radii and of $\epsilon_1,\vartheta$,
\begin{equation*}
 \sum_z \E D_z\le C_2\,,\qquad
 \sum_{w:\mathcal C_w\subset\mathcal C_z}
                    \E[D_{z,w}\mid\mathcal F_z]\le C_2\sqrt{\epsilon_1}\,.
\end{equation*}
For the second estimate use nested conditional expectation to bound the left side by twice the conditional expectation of $\ind_{B_z}\sum_w I_w$ with the same range of $w$. Apply Cauchy--Schwarz, \eqref{cylbad} and \eqref{twomom}. The conditional second moment applies since each smaller $Q_w$ is contained in $\mathcal C_z$, so one can condition first outside their union.

For a decreasing list of $k+1$ radii with successive ratios at least $B_1$, the expected number of chains passing the first and successive tests is therefore at most $C_2(C_2\sqrt{\epsilon_1})^k$. Indeed for any initial segment the tests are measurable outside its last cylinder, so one can sum the extensions by the preceding bound. Take $\delta<1$ without loss and choose $\epsilon_1$ so small that $2(C_2\sqrt{\epsilon_1})^{\delta/4}<1/2$. Then choose $\vartheta$ and $B_1$. If some positive site fails on more than a fraction $\delta$ and the simultaneous preliminary estimates hold, at least $\delta|\D_n|/2$ radii are regular failures there. Split the ordered list $\D_n$ by ranks modulo an integer $b_1$ with $2^{b_1}\ge B_1$. Some class of size $j\ge c_{b_1}\log n$ contains at least $\delta j/2$ regular failures at that site. They give a chain with $k\ge\delta j/4$. Sum over at most $2^j$ sublists, then over the fixed number of classes. This gives the claimed power bound.
\end{proof}

