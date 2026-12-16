
\section{The score and its two scales}\label{shape}

All assertions below are proved. We work on the event
of probability one that the band, minor and deterministic
bounds hold at all rows and all times. We use the notation
and numbered results of M in the version in the bibliography.
For a step of size $j$ the reward from station $x$ is
$\log Q(x,x+j)$. Thus $G$ is the log sum of
exponentials of path scores. The shape, pressure, deficit,
centered score and free value are
\begin{align*}
 f(v)&=\lim_{h\to\infty}h^{-1}\E G(0,0;\lfloor vh\rfloor,h),
 & P(m)&=\max_{0\le v\le d}(f(v)+mv),\\
 \psi_m(v)&=P(m)-mv-f(v),
 &K(x,s;y,t)&=G(x,s;y,t)+m(y-x)-(t-s)P(m),\\
 K_h(y)&=K(0,0;y,h),&
 U_h(x)&=\log\sum_y\exp K(x,0;y,h).
\end{align*}
A contact at label $m$ is any maximizer in the pressure.
All estimates are uniform on fixed compact label intervals
with arbitrary fixed enlargements allowed. Positive constants
$c,C$ may change from one line to the next. The notation
$\Lambda$ denotes bounds by powers of $\log(2+n)$ at
comparison size $n$, with constants and exponents allowed
to change. Rapid error means $O_D(n^{-D})$ for every $D>0$.
Constants may depend on the law and on fixed ranges and
exponents in a test.

\subsection{Elementary estimates}

Minors of size two stay nonnegative under products.
For a minor on two fixed rows and columns expand in
intermediate pairs in increasing order by Cauchy--Binet
\citep[Section~0.8.7]{HJ}. Only finitely many terms occur.
Consequently $g_h(j)=\E G(0,0;j,h)$ is concave in the
integer $j\in[0,dh]$. Apply the ordered inequality in
logs to two successive starts and ends with equal
matched displacements and take expectations by stationarity.

The proof of M, Section 3.1, of existence of $f$ and
its continuity and concavity on $[0,d]$ applies.
Here and below we give the changes needed to use results
for a smaller band or independent sites. Superadditivity
follows by fixing intermediate stations. For the rational
net argument the adjustment by bounded steps realizes
any remaining displacement in the band of the remaining
duration. The number of paths to $j$ is at most
$\binom{h+j}{j}$. Along each, the mean differs from the
mean on the zero axis by $O(j)$ and centered deviations
have subgaussian scale $C\sqrt h$ by bounded differences
on time layers \citep[Theorem~1]{War}. Thus the mean rate
tends to the mean on the axis as $j/h\to0$. Indeed
the excess from maximizing is at most $C\sqrt{h\log\binom{h+j}{j}}$
and the log sum costs at most $\log\binom{h+j}{j}$ on
top of the maximum. Reflect $x$ to $dt-x$ at time $t$
for the other end. This proves also uniform convergence
at possible displacements as in M, (3.3).

In fact
\begin{equation}\label{mean}
       0\le h f(j/h)-g_h(j)\le C\sqrt{h\log(2+h)}
                            \qquad (0\le j\le dh).
\end{equation}
To see this, divide a passage to $2j$ of duration $2h$
into halves. Each of the two tables differs from its
means by at most $C\sqrt{h\log(2+h)}$ in expected maximum
absolute value, again by bounded differences on time layers,
since a changed layer costs at most a fixed constant.
By concavity the sum of means at any intermediate station
is at most $2g_h(j)$. Add $\log(1+dh)$ for the log sum,
then sum on successive doublings after division by length.
This gives \eqref{mean}. The shape is also the limit
of the score rate in probability.

All contacts are interior. Indeed by Jensen's inequality
the limit shape at $u\in(0,1)$ dominates the linear
interpolation of the two one-step means on steps zero and
one plus the binary entropy of $u$, just by using those
two steps as in M. This excludes finite supports at zero,
and reflection excludes the other end. The interior margin
is uniform by compactness. Therefore
\begin{equation}\label{freemean}
        -C\sqrt{h\log(2+h)}\le\E U_h(x)\le0 .
\end{equation}
The lower bound uses \eqref{mean} at a rounded contact,
where $f$ is locally Lipschitz by concavity.
The upper bound follows from superadditivity of expected
free values as in M, (3.1), since $h^{-1}\E U_h(x)\to0$
by \eqref{mean} and bounded differences. The same arguments
hold in the other orientation, transposing the matrices
and reflecting space. The radius in (I) may have to increase
by $d$.


\subsection{The scales used in M}

Take $\xi=1/16$. Write
\begin{align}
 b_h&=\min_{0\le y\le dh}\E K_h(y)^-,&
 S_t&=t^\xi+\max_{1\le h\le t} b_h,\nonumber\\
 I_t&=\{y:\PP(K_t(y)\ge-K_* S_t)\ge p_*\},&
 w_t&=1+\max I_t-\min I_t,\nonumber\\
 W_t&=t|\{x:\psi_m(x)\le S_t/t\}|,&
 a_t&=S_t/W_t,\qquad u_t=W_t/t .
 \label{scales}
\end{align}
Here $x^-=\max(-x,0)$, the bars in the last line
give length, and parameters $p_*>0$ small and $K_*$
large are as in M, Lemma 4.2.
We first justify the following inputs to the proof in M.
\begin{proposition}\label{first}
M, Propositions 4.3, 4.5 and 5.1 hold.
In particular $w_t\asymp W_t$, $c S_t\le W_t\le Ct$,
and for $s\ge S_t$ and fixed $p>0$,
\begin{equation}\label{tail}
 \PP\{K_t(y)\ge-s\}\ge p
    \ \Longrightarrow\
 \PP\{K_t(y)<-us\}\le C e^{-c u^\theta}\quad(u\ge1)
\end{equation}
with $\theta>0$. The free score has bounded moments of
every fixed order in units $S_t$.
\end{proposition}

\begin{proof}[Proof of the upper estimates]
Use M, Lemmas 4.1--4.2. The arguments on the running
maximum and the hull are unchanged by allowing all steps
up to $d$ and using an entire layer at a time. In particular
the ordering needed for M, (4.5), follows from the minors
of the product. Stopping at an earliest finish or a latest
start uses independence of the untouched layers. The
two estimates for a crossing in a strip therefore hold
in M, (4.6), in the frame of speed $c_t/t$ with $c_t$
the least minimizer for $b_t$.

For the high score inside a fixed strip in the proof of
M, Proposition 4.3, let $H$ have the meaning there, a large
fixed multiple of $S_t$. Start at time zero. Stop at the
earliest time by which some piece in the strip has log score
over $H/3$, and restart on the succeeding layers. Each
success costs at most $\epsilon$ in conditional probability
by M, Lemma 4.2. The score of any piece between successive
cuts is at most $H/3+C$, by the one-layer bound including
$\log(d+1)$. A score above $jH$ requires at least $j$
successes. Otherwise the piece splits over at most $j$
intervals, at cost $O(\log t)$ per cut for the station
sum. This proves M, (4.9). To pass from strip to strip
increase the line spacing in M by $2d$, allowing the
extra overshoot. For a prescribed list the disjoint
witnesses to the lower bounds on the successive charges
use disjoint time layers, including in a sum restricted
between two cuts. Thus M, Lemma 19.1, applies to the
i.i.d.\ uniforms. The entropy at cut lists is unchanged.
This proves the charge estimate M, (4.8). It bounds
scores divided by $S_t$ plus a fixed positive multiple
of the moving diameter divided by $w_t$ by a variable
with exponential upper tail, simultaneously on pieces
with one end in a prescribed moving interval of width
$w_t$. For sums take the score restricted to paths
with at least the specified diameter.
\end{proof}

