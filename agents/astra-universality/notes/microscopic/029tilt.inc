
\subsection{Width cannot grow linearly}

For any $t$ write $s=S_t,w=W_t$, $a_t=s/w$ and
\begin{equation}\label{qdef}
             q(z)=P(m+z)-P(m)-vz=\sup_x\{z(x-v)-\psi_m(x)\}\,.
\end{equation}
For some $c_2>0$ and all large $t$,
\begin{equation}\label{oneq}
                       t q(\pm c_2 a_t)\leq C s\,.
\end{equation}
Indeed $|x-v|\leq(w/t)\max(1,t\psi_m(x)/s)$ by dilation. Take $c_2$ also small enough for the enlarged admissible label range, using $w\geq cs$. More generally for any admissible $m'=m+z$ in a fixed enlargement,
\begin{align}
 |z|\leq D a_t,\quad t q(z)\leq D s
 \quad&\Longrightarrow\quad
 S_{m',H}\leq C_D(H/t)^{1-\eta}s\quad (H\geq t)\,.\label{movetilt}
\end{align}
Here and later the extra subscript indicates the label. Use the original preferred ends for $h\leq t$, changing their scores by $z(c_h-vh)-h q(z)$. Their moving displacements are at most $Cw$ by \eqref{preferdisp}, \eqref{centerwidth}. For clocks use the same interior interval, absence convention and small-duration choices throughout the enlarged range. Now apply \eqref{grow}.

Return to the recurrent profile. Suppose the third slope vanishes. Then for each fixed $L>0$,
\begin{equation}\label{flatlevels}
                 \ell_m(L s/t)/\ell_m(s/t)\longrightarrow1\,.
\end{equation}
Indeed the monotone coordinate $Z^*$ is constant in the limit, and for fixed sufficiently distant dyadic translates the levels in \eqref{3mono} bracket both $s/t$ and $L s/t$ by \eqref{grow}. Thus the right endpoints of these nested intervals all differ by $o(w/t)$ from the right endpoint $b$ at depth $s/t$. This speed is in the required interior for clocks by the contact margin and $s=o(t)$.


Fix $0<4\lambda<c_2$, and put $z=\lambda a_t$. Then
\begin{equation}\label{linearq}
                  q(i z)=i z(b-v)+o(s/t)\qquad(i=1,2)\,.
\end{equation}
For the upper bound use that every contact at $m+iz$ belongs to a fixed larger sublevel at $m$. Indeed $z(x-v)\leq q((i+1)z)-q(iz)$ at such a contact $x$, by testing $x$ at the larger tilt. For the lower bound test the right endpoint at depth $Ls/t$ and then send $L$ to zero.

Take $y$ to be the preferred displacement at label $m+z$ at duration $nl$, $c_0t\leq l\leq t$. The mean score at that label is at least $-C n^{1-\eta}s$ by \eqref{movetilt}. Test the same pair at $m$ and $m+2z$, where it has nonpositive centered mean. Subtracting the deterministic changes of centering and using \eqref{linearq} gives
\begin{equation*}
             z|y-bnl|\leq C n^{1-\eta}s+o_t(s)\,,
\end{equation*}
the error here being for fixed $n$. The negative part at $m$ has expectation at most $C' n^{1-\eta}s+o_t(s)$ by the same deterministic shift. Hence \eqref{longtest} holds. By Lemma~\ref{signs} a displacement moving right by at least $c w$ in this frame is possible with cost $O(s)$ at a duration comparable to $t$. Its velocity must belong to a fixed larger sublevel by the mean score upper bound as in Proposition~\ref{costwidth}. This contradicts \eqref{flatlevels} and proves positivity of the third slope.

\subsection{Returning to the contact speed}

All three slopes are now positive. In particular $w=o(t)$ by the third slope at negative translates. For $b=v$, \eqref{longtest} follows from preferred displacements at $nl$, since \eqref{grow} and the third slope at positive translates give
\begin{equation*}
      \lim_{n\to\infty}\limsup_{t\to\infty}
                (S_{nt}/(ns)+W_{nt}/(nw))=0\,.
\end{equation*}
Thus \eqref{twosigns} holds with $b=v$, locally at the profile for large indices.


\begin{lemma}\label{shortboth}
Suppose $w=o(t)$ and earlier times $d$ at arbitrarily small fixed ratios to $t$ admit \eqref{twosigns} in the contact frame, with common constants in $d,S_d,W_d$ units. Suppose $u_d/u_t$ is arbitrarily large at these times. Precisely, for each $J$ one can choose $d/t$ bounded below by a positive constant depending on $J$ and above by $1/J$, with $u_d/u_t\geq J$. Then at any integer duration $h$ in a fixed compact range in $t$ units and any displacement $y$ with $|y-vh|\leq D w$,
\begin{equation}\label{anycost}
                         \|\widehat K_h(y)\|_2\leq C_D s
\end{equation}
at all large $t$. Constants may depend on the ratio bounds. The same conclusion holds eventually along the sequence converging to our recurrent profile.
\end{lemma}
\begin{proof}
For each sign repeat the earlier connection until the remainder in duration is between one and two of its lengths. Append the preferred displacement for that remainder, contributing $O(W_d)$ to moving displacement by \eqref{centerwidth} and \eqref{ratios}. Thus the two resulting displacements bracket the indicated range by taking $J$ large, since $(t/d) W_d/w=u_d/u_t$. Each has expected negative part at most $C_J s$ by concatenation. The negligible absence errors for clocks at these fixed ratios are handled as in \eqref{perdist}.

The expected score as a function of displacement on lattice stations is concave by ordering. Indeed use starts $0,1$ and ends $y,y+1$, and take expectations. The bound holds at every intermediate station in the directed lattice case since displacements are feasible, and for undirected open strips of duration at least two since all displacements are allowed. For clocks take a fixed compact interior containing the velocities from one bracket to the other with a margin. All are interior for $t$ sufficiently large since $w=o(t)$ at fixed $J$. Absence at any of the four pairs costs an error $C e^{-ct}$ in each second difference by the word bound. This affects linear interpolation over $O(t)$ stations by at most $C t^2 e^{-ct}$, by subtracting a suitable small quadratic. For Poisson points use the quadratic formula by shear. Thus every intermediate station has mean score at least $-C_J s$. By \eqref{charge} this bounds the negative first moment as well. Apply \eqref{pointtail} after Markov's inequality for \eqref{anycost}. Along a sequence converging to the recurrent profile use arbitrarily early backward returns to the two-sign neighborhood, as $u_d/u_t$ tends to infinity in these limits.
\end{proof}

There is also a positive trial with a prescribed central displacement. In a neighborhood of the profile, for some constants $p,c,C>0$ at every sufficiently large index, there is a deterministic integer duration $h\in[ct,Ct]$ such that
\begin{equation}\label{highreturn}
 \PP\{K_h(y)\text{ in the tube of radius }Cw\text{ is at least }cs\}\geq p
                 \qquad (|y-vh|\leq 2)\,.
\end{equation}
This is a separate probability for each $y$.


\begin{proof}
Along a sequence approaching the profile take the trial of Lemma~\ref{postrial}. Pass to a subsequence on which its moving displacement in $w$ units has a limit $x$. If $x=0$, repeat a sufficiently large fixed number of times, then append a $t$-connection correcting the displacement. Its expected loss is at most $C s$ with constant independent of the repetition count for large enough $t$, by \eqref{anycost} with $D=1$. Require the repeated trials to succeed and use independence and Markov's inequality on the last connection.

If $x\ne0$, take a large forward return $j=2^i$ to the two-sign neighborhood. Use the opposite sign there to obtain a deterministic displacement of magnitude between $c W_{jt}$ and $C W_{jt}$ in the moving frame with mean negative part at most $C S_{jt}$. Repeat the original trial the least number of times sufficient to offset it. The remaining displacement to reach the requested station is $O(w)$, correctable in duration $t$ by \eqref{anycost}. The gain, at least $c(W_{jt}/w)s$, dominates the two expected losses by an arbitrarily large factor by the positive second slope, on first choosing $j$ sufficiently large. The number of repetitions is bounded at fixed $j$. Thus the combined event has probability bounded below uniformly at large $t$, using independent slabs and the absence bounds. The total duration is the same for all the requested corrections. Confine by \eqref{charge} at this bounded multiple of $t$, taking a large fixed radius and discarding at most half the gain and half the probability. This proves \eqref{highreturn} along a subsequence, which suffices by the diagonal observation.
\end{proof}

