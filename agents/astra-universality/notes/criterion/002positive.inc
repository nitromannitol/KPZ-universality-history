
\begin{lemma}\label{lem:positivebulk}
\proved For a bounded interval $I$ put
$\mathcal B(I)=\bigoplus_{x,y\in I}K(x,y)$.
Under the structural and independence assumptions and the weak test,
the positive moment in \eqref{ktests} is equivalent to
\begin{equation}\label{kpositive}
       \sum_{i\ge1} h_i^{9/2}
           \PP\{\mathcal B([-L_i,L_i])>h_i\}<\infty\,.
\end{equation}
The decision is unchanged by multiplying either the radius or
the threshold by any fixed positive number. Thus positive
integral weights are tested after integrating over \emph{both}
endpoints. The weak test still looks at every endpoint.
\end{lemma}

\begin{proof}
A score above $h_i$ in the square raises $B(K)$ above $h_i/2$
for large $i$, by the choice of $L_i$. For the reverse implication
we give the change of constants. For fixed $D,c>0$ we claim
summability with interval $[-D\sqrt{h_i},D\sqrt{h_i}]$ and
threshold $ch_i$ if \eqref{kpositive} holds.

For some $d,b>0$, $\PP(\mathcal B([-d,d])>-b)>0$.
Indeed the weak test supplies an almost sure lower bound over
the rows of a unit interval at some finite radius, by
\eqref{kwindow} and summability. The proof of the supply estimate
in Theorem~\ref{thm:kend}, now testing a whole square of fixed
radius, gives the following. In an interval of length $l$,
except with probability $O_a(l^{-a})$ for every $a$, the middle
third contains an interval $J$ of radius $d$ with
$\mathcal B(J)\ge-b-1$.

Let $I_-,I_+$ denote the left and right two thirds of $I$.
For transitions not counted on these two intervals both indices
lie outside the middle third and on opposite sides of it.
Uncross with a transition whose two indices lie in $J$, and
aggregate over the four positions as in \eqref{jumpover}.
Each of the two remaining contributions is at most
$\mathcal B(I_-)+\mathcal B(I_+)+b+1$. Thus on the indicated event
\[
        F(I)\leq F(I_-)+F(I_+),\qquad
        F(I)=\mathcal B(I)^++b+1+\log4\,.
\]
Take $m$ successive subdivisions with $m$ fixed. The required
events fail with probability decreasing faster than every power
of $h_i$. Each of the $2^m$ final intervals has radius
$D(2/3)^m\sqrt{h_i}$. Cover each by a translate of
$[-L_j,L_j]$ with $j$ the smallest sufficient index, allowing
an extra unit in rounding. Then
$h_j\le C D^2(2/3)^{2m}h_i$ for large $i$, with $|i-j|$ bounded
in terms of $D,m$. Choose $m$ so large that $C D^2(8/9)^m<c/2$.
Unless a final interval has score above $h_j$, summing its
bound and the additive constants gives at most $ch_i$ for large
$i$. This proves the claim by \eqref{kpositive} and stationarity.
The argument also starts from any fixed positive choices of
radius and threshold multipliers.

Finally split the plane into a central square of radius
$\sqrt{h_i}$ and the surrounding shells of radii
$2^k\sqrt{h_i},2^{k+1}\sqrt{h_i}$ for $k\ge0$. Use the claim
at $D=2$, $c=1/2$ and heights $4^k h_i$. The parabolic cost
on a shell is at least $4^k h_i$, so the log integral or
supremum over the plane is at most $h_i$ for large $i$ unless
one of the indicated events occurs. In the sum weighted by
$h_i^{9/2}$ the extra factors $4^{-9k/2}$ are summable.
This proves the moment bound.
\end{proof}

\begin{corollary}\label{cor:simpletoold}
\proved For forward products \textup{(T)} implies
$(\mathrm T_0)$. In fact $\E E(K)^{9/2}<\infty$.
\end{corollary}
\begin{proof}
The two terms in $X$ bound the absolute row and column
aggregates $R_J$ on two unit intervals offset by one.
Stationarity and a union bound on $[j,j+1)$ give
\[
 \PP(E(K)>h)\le
 2\sum_{j\in\Z}\PP\big(X>h+((|j|-1)^+)^2\big)
 \le C\E[(1+\sqrt X)\ind_{\{X>h\}}].
\]
Integrate against $(9/2)h^{7/2}\dd h$. For the positive
test in Lemma~\ref{lem:positivebulk}, $\mathcal B([-L_i,L_i])$
is bounded by
\[
    4L_i^2+\log(2L_i+1)+\sup_{|x|\le L_i}R_K(x).
\]
Its probability of exceeding $h_i$ is therefore at most
$C\sqrt{h_i}\,\PP(X>h_i/2)$ for large $i$.
The sum in \eqref{kpositive} is finite by (T).
\end{proof}
