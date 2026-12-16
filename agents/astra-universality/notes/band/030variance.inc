
\section{A variance bound and supporting slopes}\label{pressure}

Assume (N) from now on. Choose a step $i$ whose reward
is nonconstant and write $\eta(x,l)$ for its reward on
leaving $x$ at time $l$. We first show that this step is used
with positive density in expectation. No condition on
dependence between directions at a fixed departure is
needed beyond (I).

\begin{lemma}\label{vol}
For the scales in \eqref{scales} at all sufficiently large $t$ one has
\[
               t\le C W_t\Var U_t(0)\le C'W_t S_t^2.
\]
Also $f(v)<s(v)$ at every interior $v$, where $s(v)$ is
the limiting rate of the essential supremum of $G$ at
that velocity.
\end{lemma}
\begin{proof}
Use the free path measure with tilt $m$ over $t$ layers.
We give the path count also for a prescribed endpoint
within one of an interior contact displacement $vt$.

\step{Interior velocities on fixed blocks}
Fix a small $\delta>0$ such that velocities off
$[\delta,d-\delta]$ have deficit at least $\delta$,
decreasing $\delta$ using the compact label range.
Take $L$ a sufficiently large fixed integer. Divide time
into $q=\lfloor t/L\rfloor$ full blocks and a final part
of length less than $L$. For any fixed list of cut
positions with at least half the full blocks outside
the indicated velocity range, the centered score summed
between successive cuts has expectation at most
$-\delta qL/2$. Its probability of exceeding $-\delta qL/4$
is at most $e^{-c_\delta t}$ by bounded differences
in the independent layers. There are at most
$(1+dL)^{q+1}$ lists. Choose $L$ to absorb this count
both in the probability estimate and in summing their
weights. The full score is at least $-o(t)$ with probability
tending to one by \eqref{mean}, \eqref{freemean} and
concentration. Hence with probability tending to one
at least half the mass has a list with at least half
the full blocks interior. In such a block, conditional on
the list, the probability to take step $i$ first is bounded
below by a fixed constant. At least one such route is
possible since $L\delta\ge d$, and there are at most
$(1+d)^L$ paths of score bounded in absolute value by $CL$.
In particular the sum of the expectations of the path masses $p_{x,l}$
on steps of this direction is at least $ct$.

In the free problem it still exceeds $c't$ when restricted
to $|x-vl|\le D W_t$ for a sufficiently large fixed $D$.
Indeed the expected mass outside can be made arbitrarily
small as a fraction of $t$, by M, (4.8), in that frame,
the count of endpoints and Proposition~\ref{first} for
the free lower tail.

\step{Changing a local reward}
Fix $u\in\R$, $a>0$ so that $\eta\ge u$ and
$\eta\le u-a$ have positive probabilities.
In the input interval for $(x,l)$ impose the first event.
The increase coupling of M, Section 6, applies to the
independent uniforms. Condition the fresh inputs on this
increasing event and couple to dominate the old ones,
keeping all other inputs. In the event $\eta\le u-a$,
the resulting log sum rises by at least
\[
           \log(1+(e^a-1)p_{x,l})\ge a p_{x,l}.
\]
Other steps affected by the same uniforms can only help.
Given the outside data the masses $p_{x,l}$ at all
realizations of the interval compare within a fixed
factor. Only one layer changes and every path weight
changes by a bounded factor. The expected increase
is therefore at least $c\,\E p_{x,l}$. The input boxes
have bounded overlap degree. In the free problem
M, (6.2), applied to at most $Ct W_t$ intervals gives
the first inequality. For the second use
Proposition~\ref{first}.

Finally replacing all entries by their essential
suprema realizes the finite essential supremum in the
sense of approximation. Indeed one can require each of
finitely many entries within any positive tolerance of
its supremum simultaneously by association of increasing
events. This gives $s$ by the deterministic shape argument.
Under the path measure at the prescribed endpoint, Jensen's
inequality bounds the gain in this change below by the
average total increase on the old paths. The preceding
low reward estimate bounds its expectation below by $ct$.
Every interior velocity admits a supporting label, so
this proves the strict inequality.
\end{proof}

\begin{proposition}\label{rough}
The conclusions of M, Sections 8--13, hold. In particular
$f$ is continuously differentiable on the interior and
on compact label ranges there is $\alpha>0$ such that
\begin{equation}\label{hol}
       |m_1-m_2|\le C |v_1-v_2|^\alpha
          \qquad (v_j\text{ a contact at }m_j).
\end{equation}
\end{proposition}
\begin{proof}
The point, charge, window and variance estimates needed
there are proved above. Those sections precede any use of
the estimate $W_t\le C t^\epsilon S_t^2$ in the argument
for general growth rules. We detail the transfer.

In M, Section 8, endpoint entropy is at most $\log(1+dt)$.
The failures used for the zero limiting free loss are
decreasing events of independent uniforms. Thus M, (8.1),
holds. The rest of Section 9 and Section 10 use independence
on disjoint time intervals, the bounds just obtained,
and the ordered inequality for arbitrary prescribed
endpoints. The trial strips used to obtain independent
copies can be enlarged by $r+d$ on both sides for the input
sets, since these strips are placed apart by a fixed margin
in units of a diverging width. The product of disjointly
supported probability bounds in the cell comparisons uses
the independent layers. All motions over short durations
have deterministic speed bound $d$. Integer concavity
used in M, Lemma 10.2, was checked in Section~\ref{shape}.
Consequently the selection in M, Proposition 11.1, and
its Corollary 11.2 apply without any change in the
criterion for selection.

For M, Proposition 11.3, the first links use deterministic
paths with bounded costs. In its second assertion use the
increasing events for the different middle pairs on the
common uniforms. The resulting event reads in the same
strip enlarged by the fixed input radius. It allows the
coupling in M, Proposition 12.1, on the entire input box.
The boxes still have bounded overlap degree. The
contribution of each block to the log sum is taken at
its two cut positions. On a coupled increase all other
contributions cannot decrease. This proves both estimates
of that proposition. In particular the proof does not
need a representation with independent outgoing rows.
Now apply M, Lemma 13.1 and Proposition 13.2, including
the scaled slope estimate there. The proof on a label
interval gives \eqref{hol} on any compact label range
by using an enlarged interval. Concavity then gives
the stated differentiability on $(0,d)$.
\end{proof}

