
\section{Translating a random part of a row}\label{cuts}

We give an identity for positive temperature. It replaces
the comparison of line integrals in M, Section 7.
Fix the starts $0,j$ and a price $s\in\R$ on the second
start. For every time $l$, on the increasing list of
columns $x$ with $D_x=A_x+e^sB_x>0$ put
\[
                         p_x=e^s B_x/D_x .
\]
This is a nondecreasing list, by the ordered minors.
Choose a cut $K$ on that list, allowing the empty left
or right part, with
\[
                         \PP_K(x>K)=p_x .
\]
Here the cut law uses the given prefix through time $l$.
We represent each cut by the last station on the left,
using $-\infty$ for empty left. For $|a|\le1$ define
\begin{equation}\label{fun}
 I_l(a)=\E_K\log\left(
       \sum_{x\le K} D_x h_l(x)
       +e^a\sum_{x>K}D_x h_l(x+R)\right).
\end{equation}
In particular with $b(s)=\log(1+e^s)$ and
$H_j(s)=\E b(s+U_N(j)-U_N(0))$,
\begin{equation}\label{ends}
                  \E I_0(a)=\E U_N(0)+H_{j+R}(s+a).
\end{equation}
For $j$ as in Lemma~\ref{closeend},
\begin{equation}\label{endres}
 \left|\E I_{N-2}(a)-\E U_N(0)-H_j(s)-a H_j'(s)\right|
                               \le C N^{-\delta}.
\end{equation}
To see this write
$\mu_x=D_x/\sum_y D_y$ and $\bar p=\sum_x\mu_x p_x$
at this later cut. Use a uniform $u$ for the cut, putting
$x$ on the right if $u<p_x$. Putting all stations on the
right for $u<\bar p$, all on the left otherwise, changes
an expected fraction
\[
            \sum_x\mu_x |p_x-\bar p|
                =\bar p(1-\bar p)\|\pi_A-\pi_B\|_1
\]
of the mass. The remaining two-layer values $h_l$
are bounded above and below by positive constants,
so the same error up to a fixed factor applies to
the expected logarithm. Given the prefix, the common
translation of the remaining values preserves their law.
With all stations unshifted the full expected log sum
is $\E U_N(0)+H_j(s)$. Its price derivative before
expectation is the average of the $p_x$ with weights
$D_x h_l(x)$, differing from $\bar p$ by at most
$C\sum_x\mu_x|p_x-\bar p|$. The derivative is bounded
by one. Apply Lemma~\ref{closeend} to obtain \eqref{endres}.

\begin{proposition}\label{cutgain}
Uniformly for $j$ as in Lemma~\ref{closeend}, $s\in\R$,
$|a|\le1$, $0\le l<N-2$, the gains
\[
                g_l(a)=\E [I_l(a)-I_{l+1}(a)]
\]
satisfy
\[
                 0\le g_l(a)\le \Lambda g_l(0)
                                             +O(N^{-10}).
\]
\end{proposition}

\subsection{Two contributions}

Condition on the prefix and fix a cut $K$ at time $l$.
Use $h(y)=h_{l+1}(y)$ and $T=T_l$.
With the same realization of $T$ for both parts of
the cut, put
\begin{align*}
 c_y^-&=\sum_{x\le K}D_x T(x,y),&
 c_y^+&=\sum_{x>K}D_x T(x,y),&
 c_y&=c_y^-+c_y^+ .
\end{align*}
For $c_y>0$ the list $q_y=c_y^+/c_y$ is nondecreasing by
the ordered minors of $T$, summing over one row on each
side. Use a new cut $J$ of the children with
$\PP_J(y>J)=q_y$.
Averaging this law over $K$ gives the cut law at time
$l+1$. In fact $c_y$ is the updated $D_y$, independent
of $K$ when $T$ is given, and
$\E_K c_y^+=\sum_x e^s B_x T(x,y)$.
Write
\[
 Z_J(a)=\sum_{y\le J}c_y h(y)
          +e^a\sum_{y>J}c_y h(y+R),\qquad
 Z(a)=\E_J Z_J(a).
\]
In particular the expected logarithm of $Z_J(a)$
averaged over the two cuts is the expected value in
\eqref{fun} at $l+1$.

The logarithm of $Z(a)$ first gives the Jensen difference
\begin{equation}\label{Jterm}
                   B(a)=\log Z(a)-\E_J\log Z_J(a)\ge0 .
\end{equation}
Here
\[
 Z(a)=V+e^a W,\qquad
 V=\sum_y c_y^-h(y),\qquad W=\sum_y c_y^+h(y+R).
\]
To obtain \eqref{fun} at $l$ we must use $T(x+R,y+R)$
in place of $T(x,y)$ on the right of the cut.
Given $h$, the two resulting sums are independent with
the old marginal laws, by (I) and $R>2r$.
Thus, besides \eqref{Jterm} we get the contribution
\[
 D(a)=\E_l[\log(V+e^a W')-\log(V+e^a W)]
\]
with $W'$ an independent copy of $W$ over this layer.
We have
\begin{equation}\label{Dterm}
                      0\le D(a)\le e D(0).
\end{equation}
Indeed the difference is zero if one side is empty.
Otherwise integrate the mixed derivative of $\log(v+e^a w)$
over the two coordinate ranges from fixed positive lower
bounds. The additive terms in individual coordinates cancel.
This gives
\[
 D(a)=\iint \frac{e^a}{(v+e^a w)^2}
           \Cov_l(\ind_{\{V>v\}},\ind_{\{W>w\}})\dd v\dd w .
\]
The covariance is nonnegative by (I), and the density
factor changes by at most $e$. This proves \eqref{Dterm}.
Averaging the two contributions over the prefix, the cut
and all remaining data proves the nonnegativity assertion
of Proposition~\ref{cutgain}.


\subsection{The Jensen difference}

Keep $K,T$ fixed and denote the possible child cuts by
$k$, with probabilities $\lambda_k>0$. For two different
such cuts $k<k'$ the children moved from one side to
the other lie in at most $d$ consecutive columns.
Indeed any such $y$ has $0<q_y<1$ and therefore is
a child of a parent on each side of $K$, so
$K< y\le K+d$. Omit children with $c_y=0$.
Thus
\begin{equation}\label{localdiff}
 Z_{k'}(a)-Z_k(a)=P-e^a Q,\qquad
 P=\sum_{k<y\le k'} c_y h(y),\quad
 Q=\sum_{k<y\le k'} c_y h(y+R).
\end{equation}
Condition now off $T_{l+1}$ and use $\E_*$ for expectation
over that matrix. The two sums in \eqref{localdiff}
use disjoint input sets. Within each sum the terms are
associated. On the event for \eqref{singlevar}, since
$l+1\le N-2$, we have
\[
 \E_* (P-Q)^2\ge \Var_* P+\Var_* Q
    \ge\Lambda^{-1}\big((\E_*P)^2+(\E_*Q)^2\big).
\]
The last estimate sums the variances of at most $d$
individual terms in each sum. By (T), each such term,
and each positive sum of terms in the exposed row,
varies by at most a fixed factor over all redraws.
Consequently
\begin{equation}\label{twocuts}
 \E_* |Z_{k'}(a)-Z_k(a)|^2
       \le\Lambda \E_*|Z_{k'}(0)-Z_k(0)|^2.
\end{equation}

Here is the passage to logarithms, keeping the constants
uniform also when a cut is assigned very little probability.
For $z>0$ put $\Phi(z)=z-1-\log z$. Then
\[
                 B(a)=\sum_k\lambda_k
                    \Phi\big(Z_k(a)/Z(a)\big).
\]
Write $M=\E_* Z(0)$ and $m_k=\E_* Z_k(0)$.
The arguments of $\Phi$ are within fixed factors of
$m_k/M$, by (T) and $|a|\le1$. Put in a set $F$ the
indices with $m_k/M$ outside $[1/C_0,C_0]$, taking
$C_0$ so large that these arguments are outside
$[1/2,2]$ on $F$. For such $k$ the summand without its
weight is comparable to
$1+m_k/M+|\log(m_k/M)|$ for every $a$. Thus their
contribution to $B(a)$ is at most $C B(0)$. Put
$J_0=\sum_{k\in F}\lambda_k(1+m_k/M)\le2$, also bounded
by $CB(0)$.

For the other indices $\Phi$ is comparable to the squared
deviation from one. For $k\notin F$, write
$Z_k(a)-Z(a)$ as the weighted average of the pair
differences. Those with second index in $F$ contribute
at most $C M J_0$ in magnitude. Squaring, using Jensen
on the rest, gives
\[
 B(a)\le C B(0)+\frac C{M^2}
  \sum_{k,k'\notin F}\lambda_k\lambda_{k'}
                   |Z_k(a)-Z_{k'}(a)|^2.
\]
Take $\E_*$ and apply \eqref{twocuts}. At zero the sum
divided by $M^2$ is bounded by $C B(0)$ by subtracting
$Z(0)$ from both terms. This gives
$\E_* B(a)\le\Lambda\E_* B(0)$ on the event in use.
On the exceptional event $B(a)\le CN$ since the row
sums $h(y)$ have logarithms of size at most $CN$ and
the same coefficients $c_y$ occur for every cut.
All column ranges are inside $[-N^2,N^2]$ for large $N$.
The failure probability is rapid, so averaging and using
\eqref{Dterm} proves Proposition~\ref{cutgain}.

