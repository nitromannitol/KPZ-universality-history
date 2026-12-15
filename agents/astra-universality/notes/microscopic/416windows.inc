
\section{The time and place of a displacement}\label{sec:retain}

We return to the weights of Section~\ref{sec:intervals}. We specify the quantitative margins because the comparison of weights in Lemma~\ref{stable} has a cost for every pair of cells. Besides the displacement and the two meshes in Proposition~\ref{usecomp} we will use a list of larger radii about a cell. We compare two experiments with the same label, cap, sizes and meshes, except that their horizons and their offers may differ. The marking convention of \eqref{manyret} is used throughout.

\subsection{Choices and scale margins}

Take $0<\delta_1<10^{-8}\eta$, $\delta_2=\delta_1/100$. Choose dyadic retained $d,b,r_*$ respectively in
\begin{equation}\label{threecuts}
 [n^{1-1/48},n^{1-1/64}]\,,\quad
 [n^{1-2\delta_1},n^{1-\delta_1}]\,,\quad
 [n^{1-2\delta_2},n^{1-\delta_2}]\,.
\end{equation}
These can be chosen by \eqref{manyret}. Take $0<\sigma<10^{-5}$ in \eqref{meshradius}. With $r_*$ in place of $r$ in \eqref{shiftchoices} take the same $\rho,\tau_*,G,L$ as in that display, increasing the logarithmic power in $G$ as needed. Use $z=n^{-3\delta_1}$ in \eqref{weight}.

The margins used below follow from \eqref{allpower}, \eqref{bothR} and \eqref{grow}. In particular for polynomially separated $h<j$ we have
\begin{equation}\label{sratios}
    \frac{S_h}{S_j}\le(h/j)^{1/8}\,,\qquad
    \frac{a_j}{a_h}\le(h/j)^{1/9}\,,\qquad
    \frac{W_h}{W_j}\le(h/j)^{1/5}
\end{equation}
since the two ratios on the right are $S_h/S_j$ and $(S_h/S_j)^2$ up to $n^{o(1)}$.


It follows that \eqref{choices} holds with a fixed positive power. In fact $d S_{r_*}/(b S_d)\le C n^{2\delta_1-\eta/64}$, while
\begin{equation}\label{finetiny}
             \tau_*/G\le n^{-1/700}\,,\qquad
             R_0/W_{r_*}\le n^{-1/400}\,,\qquad
             n/b\le n^{2\delta_1}\,.
\end{equation}
The first two terms of \eqref{choices} follow directly from \eqref{sratios}. We also have $G^2/\rho=n^{o(1)}$ by \eqref{bothR}.

Use Propositions~\ref{separate} and \ref{common} first on $[0,1]$ with band $[1/4,1/3]$, failure exponent two and $\nu=1/2000$, writing $L_{\rm sep}$ for a common sufficiently large exponent. These constants work at every retained size at least $n^{1-\delta_2/4}$ using a dyadic bottom cutoff comparable to $n^{1-1/128}$ by \eqref{finetiny}. Choose
\begin{equation}\label{paramlist}
   0<h_0<\frac{\delta_2}{10^5(1+L_{\rm sep})}\,,\qquad
       \lambda=h_0/1000\,,\qquad \theta=\lambda/1000\,.
\end{equation}
Take a target size $t$, an integer horizon $N$ and a retained size $q$ in the respective ranges
\begin{equation}\label{target}
  \tfrac12 n^{1-\lambda}\le t\le 2n^{1-\lambda}\,,\qquad
      n^{1-\lambda/4}\le N\le n\,,\qquad
      n^{1-\lambda/2}\le q\le n^{1-\lambda/3}\,.
\end{equation}
Here $q$ is a common initial duration for the two experiments. Use consecutive coarse steps of length $b$, each with fine steps of length $d$. Enlarge the last coarse step by the remainder of $N$ modulo $b$ and subdivide it at spacing $d$ enlarging its last fine step by the remainder modulo $d$. In particular the meshes agree up to $q$.


Use two nonempty finite groups on the station grid, with
\begin{equation}\label{groups}
  A<B\,,\qquad A\cup B\subset[-n^\theta W_t,n^\theta W_t]\,,
                   \qquad \dist(A,B)\ge n^{-\theta}W_t\,.
\end{equation}
Use deterministic offers of magnitude at most $n^3$. The separation is larger than $W_b$ by \eqref{sratios}.


Divide each coarse exit face into half-open station cells of width $w_c=\lfloor W_n n^{-6 h_0}\rfloor$, indexed in increasing order with edges at integer multiples of $w_c$. A site $o=(x_o,t_o)$ denotes the pair of a slab and a cell by the cell's left edge and exit time. Keep the list
\begin{equation}\label{sites}
 \mathcal O=\{o:n^{1-2h_0}\le t_o<q/2,\
                         |x_o-v t_o|\le n^{h_0} W_n\}\,.
\end{equation}
Its size is at most $n^{3\delta_1}$ by \eqref{finetiny}. Take the dyadic list
\begin{equation}\label{exradii}
     \D_n=\{r\text{ retained}:n^{1-4h_0}\le r\le n^{1-3h_0}\}\,.
\end{equation}
By \eqref{manyret} it contains at least $c\log n$ indices. In the interval tests for this list take $L_0$ comparable to $n^{1-6h_0}$ and dyadic, with $\nu=h_0$. In particular $b\le L_0$ and both $w_c$ and $\rho$ are $o(W_r)$ by powers.


\subsection{Removing the ends}

At a specified site allow one extra displacement $e=0,\pm\rho$ at the exit as in Corollary~\ref{windows}. The displacement can be taken at any station. We also allow an independent redraw of that coarse slab, with the same choices of displacement. A path of group $J$ in any of these problems is relevant if its total before lag is at least $M_J-20G$, using the original maximum. We first use one such redraw at each slab as an additional random sample. Whenever a marginal failure bound is rapid we may also take a conditional probability bound $n^{-100}$ for failure over that redraw, off a rapid exception in the original sample, by Markov's inequality.

\begin{proposition}\label{keep}
For some $c>0$ we have
\begin{equation}\label{retainedX}
           \E\sum_{o\notin\mathcal O} X_o\le C n^{-c}G^2\,,
                 \qquad \E\left(1-\sum_{o\in\mathcal O}Y_o\right)
                         \le C n^{-c}\,.
\end{equation}
Except with probability $C n^{-c}$ the following hold at every $o\in\mathcal O$ of positive weight $X_o+Y_o$.
\begin{enumerate}
\item Two ordinary paths, one per group, have slack at most $4G$, reach the same station of the cell on exit and continue together. Before the slab they have no meeting, including at its entrance, and are strictly ordered there and earlier.
\item At time $t_o$ all relevant paths of either group in the original problems are within $n^{-h_0} W_r$ of $x_o$ for every $r\in\D_n$, on both sides of their possible displacement. This holds also with conditional probability at least $1-n^{-100}$ for all relevant paths on redraw of this slab.
\end{enumerate}
We use also the following bounds with rapid error. In all the options the total is at most $M_J+G$ for each group. On any relevant path, its two portions before and after the displacement have slack at most $30G$ for their own ends, in the array used. At $r\in\D_n$ they have bounded absolute chord velocities in $r$ units for durations at least $\Lambda r$. These rapid estimates may use the same conditional convention for redraws.
\end{proposition}


\begin{proof}
For comparison inside each group set its highest offer equal to zero by subtracting a constant. This has no effect on the two slacks. When both groups are so normalized, lag is to be translated by their difference in the price comparisons. Indeed one can always keep the combined prices fixed up to a common additive constant. Use Corollary~\ref{meshang} including the redrawn arrays with rapid error throughout.

\step{Repair of a displaced path}
At $r_*$ the change in a continuation from moving its prescribed station by at most $\rho$ is at most $\Lambda S_{r_*}$. Redrawing one coarse slab also changes any free score or free continuation starting at the slab entrance by at most $\Lambda S_{r_*}$. Increase the exponent in $G$ to make the sum of these errors at most $G/10$. This proves the upper bound for every option. From a relevant path we may keep the prefix through the entrance and take the best original continuation. This gives an ordinary path of slack at most $21G$ for its own group. Keeping the prefix up to the displacement in the array used and reoptimizing the continuation without the shift gives the same slack bound there. The old suffix from the shifted station has slack at most $21G$ against its free continuation. It follows also by substitution that the two portions have the asserted individual slacks on all pieces and that \eqref{allmove} applies on both of them. For the prefix use the repaired free path from its own initial station. In particular this gives the last chord assertion, since $G/S_r$ is small by a power at every radius of \eqref{exradii}.

\step{Strict margins before a drop}
Item 3 of Lemma~\ref{pathmass} supplies the paths for a positive integrand at a site. The opposite margins through the entrance force absence of any meeting up to and including that cut. In fact for a positive entrance time the two prefixes to the entrance are optimal for their own ends and have bounded velocity in $d$ units by \eqref{allmove}, as their duration is at least $b$ and $G/S_d+\Lambda=o(b/d)$. Apply the proof of Proposition~\ref{usecomp} up to this entrance, changing the higher priced prefix to the other station if there were a meeting. The threshold $3R_0+10$ only changes a fixed constant in the cost $O(n^\sigma S_d)$, which is $o(\tau_*)$. At time zero use the initial separation. The order follows from the labels or the step bounds.


The same implication holds for the test at the final cut in Lemma~\ref{pathmass}. If $C_p^B(l-2\tau_*)>M_A-4G$ at one of its lags, take the winning prefix of that label to such a terminal state and an ordinary optimizer of $A$. At $l-\tau_*$ the first beats every rival on its prefix by at least $\tau_*$ by substitution. On the other path the margin is at least $G$ since $l\le\Delta-G$. Again the two paths have individual slacks at most $4G$ and have no meeting up to the terminal cut.

\step{At late times}
Use a retained $l_1$ in $[n^{1-7\lambda/8},n^{1-3\lambda/4}]$. The starting window has width at most $W_{l_1}$ by \eqref{sratios}. Apply Corollary~\ref{meshang} to its free scores to get
\begin{equation*}
         |M_A-M_B|\le\Lambda S_{l_1}
\end{equation*}
with the groups normalized separately, by testing the two zero offers. Thus each of the pairs just obtained has slack at most $n^{-\lambda/50} S_q$ for the single optimization with all these normalized offers, by \eqref{sratios} and the size of $G$. On restricting to $[0,q]$ with terminal offers the true matrix continuations from $q$, this slack bound persists. The positions at the two faces and the crossing scores are bounded in absolute value by $\Lambda$ in $q$ units by \eqref{allmove} applied from each path's own start, since $G/S_q=o(1)$.


Choose a fixed $c_1>0$ so small that $c_1 L_{\rm sep}<\lambda/50$. By Proposition~\ref{common} on $[0,q]$ with $H=n^{c_1}$ every such pair must meet in $[q/4,q/3]$ except with probability $n^{-2c_1}$. The continuation offers are independent of the data in this interval of optimization. This rules out the terminal event and every positive weight with $t_o\ge q/2$, since its slab entrance is later than $q/3$.

\step{Early times and transverse extent}
Choose a retained size $l_2$ in $[n^{1-2h_0},n^{1-h_0}]$. Over time up to $n^{1-2h_0}$ any witness has moving displacement at most $\Lambda W_{l_2}$ by \eqref{allmove}, since $G/S_{l_2}=o(1)$. This is $o(n^{-\theta}W_t)$ by \eqref{sratios}, ruling out any shared exit. To bound the transverse extent of ordinary witnesses, every free trial from the indicated starting stations has score of magnitude at most $\Lambda S_n$, by \eqref{meshfree} and the free tails, taking a union over the polynomial number of possible stations. Now \eqref{diamcharge} at $N$ implies that all witnesses stay in moving distance $\Lambda W_n$ of the reference line. This rules out sites outside the remaining range in \eqref{sites}. The pathwise mass bounds in Lemma~\ref{pathmass}, with $p\tau_*/G\le n^{2\delta_1-1/700}$, imply \eqref{retainedX}.


\step{All relevant paths at a positive site}
For either group separately use Proposition~\ref{separate} on $[0,q]$ with $H=n^{10h_0}$. Its tests hold for the ordinary witnesses and all repaired paths in the original array by \eqref{allmove}, since $21G/S_q\le n^{-\delta_2/20}$ and $10 h_0 L_{\rm sep}<\delta_2/20$. Here one keeps just the offers of that group. By \eqref{sites} the entrance is in the required time range. Thus the original witness and the repaired path of its group are within $n^{-10 h_0} W_q$ at that entrance, except with probability $2 n^{-20h_0}$ over the original arrays.


On the slab the two moving displacements are at most $\Lambda W_{r_*}$ by \eqref{allmove} at $r_*$, also for the options in their own arrays. Including the cell width and the possible shift therefore costs at most
\begin{equation*}
           n^{-10 h_0} W_q+w_c+\Lambda W_{r_*}
                           \le n^{-h_0} W_r
\end{equation*}
by \eqref{ratios}, \eqref{sratios} and \eqref{exradii}. Only the rapid estimates here and in the repair step involve redraws. Apply the conditional convention above, using a polynomial union. This proves the proposition.
\end{proof}

