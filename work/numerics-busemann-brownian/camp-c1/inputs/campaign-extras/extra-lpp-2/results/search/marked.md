# An exact transfer for two discrete hazards

**Checked finite identity.** This is a search for a spatial central limit theorem of a growth front. The identities below do not give such a theorem.

Take independent vertex holding times $H$ with
$$
 w_1=\mathbb P(H=1)=q,\qquad
 w_j=\mathbb P(H=j)=(1-q)r(1-r)^{j-2}\quad(j\ge2),
 \qquad 0<q<1,\quad 0<r\le1 .
$$
The growth recursion in physical time is completion at a vertex after a delay $H$ starting when the later predecessor has completed. In the binary front this means that an active pair $10$ changes to $01$ after the specified delay. An active pair stays active until it flips, as other active pairs are disjoint. At an integer time either the pair is newly active, with probability $q$ to flip on the next tick, or it has failed before, with conditional probability $r$ to flip. All such trials are independent given the earlier history. The finite ring version below uses exactly these parallel transition rules.

For $r<1$ the law has all moments and no top atom. It is geometric when $q=r$ and is not an affine geometric or exponential when $q\ne r$. Subtracting $1$ from every holding time changes all passage values by the deterministic path length. This gives the alternative law with a mass $q$ at zero and a positive geometric tail. The centered Busemann increments would be unchanged in any direction in which the limits exist. The physical-time fronts below use the **positive** holding time $H$.

## One update

In a cyclic word $w$ of $N\ge3$ bits mark a subset of the active pairs $10$ as ready to flip at the next tick. Use four matrices $D,E,S,P$ of the same order, denoting respectively an unpaired $1$, an unpaired $0$, a ready $10$ and an unready $10$. Weight every marked word by the trace of the product, using the contracted letters in cyclic order. There is no $DE$ adjacency. If all weights are nonnegative and their sum is positive one can normalize them to a law.

**Lemma.** One tick, including resampling the marks, takes these weights to trace weights of matrices of twice the order given by
$$
 D'=\begin{pmatrix}D&0\\1&0\end{pmatrix},\quad
 E'=\begin{pmatrix}E&S\\0&0\end{pmatrix},\qquad
 X'(u,v)=\begin{pmatrix}vP&uDS\\uE&uS\end{pmatrix},
 \qquad S'=X'(q,r),\quad P'=X'(1-q,1-r).
 \tag{MT1}
$$
The entry $1$ denotes the identity of the original order.

**Proof.** In a fixed output word choose an arbitrary subset of $01$ whose pairs are to be undone to recover the ready input pairs. They are disjoint. This specifies the previous bits and all their marks. Its unready active pairs are exactly the output $10$ untouched by any chosen $01$. Indeed the new $10$ produced by undoing a chosen $01$ uses both of its bits, so no other input active pair uses either. Conversely these are precisely all possibilities for an input. In the output contraction each chosen $01$ straddles a cut between two letters. Use the block index $1$ at each such cut, $0$ otherwise. Assign the restored $S$ to the earlier letter at that cut. A lone $1$ can have an incoming chosen cut only, and gives the identity when it does. A lone $0$ can have an outgoing chosen cut only, and gives $S$ when it does. An output $10$ with no chosen cut was $P$ and must use the old trial with parameter $r$. With only the outgoing cut it contributes $DS$, with only the incoming cut $E$, and with both cuts $S$. In all three cases it uses the new trial with parameter $q$. This gives the displayed matrices. Cyclic tracing sums once over all the choices, with the right weight in each case. $\square$

## A conserved matrix and a renewal identity

Write $X=S+P$, $R=X-DE+ED$ and $\iota(A)=\left(\begin{smallmatrix}A&0\\0&0\end{smallmatrix}\right)$. Then
$$
 X'-D'E'=\iota(P-DE),\qquad E'D'=\iota(ED+S),\qquad
 R'=\iota(R).
 \tag{MT2}
$$
These follow by multiplying out (MT1). The same calculation gives
$$
 S'=qD'E'+(r-q)\iota(DE)-rE'D'+r\iota(R).
 \tag{MT3}
$$
In fact the upper left entry on the right is $qDE+(r-q)DE-r(ED+S)+rR=rP$, and the other entries are those in (MT1). Put $A_t=E_tD_t$, $B_t=D_t E_t$ after $t$ ticks. Consequently for $t\ge1$,
$$
 A_{t+1}=(1-r)\iota(A_t)+q\iota(B_t)+(r-q)\iota^2(B_{t-1})
        +r\iota^{t+1}(R_0).
$$
Iteration or induction, starting with $A_1=\iota(A_0+S_0)$, yields
$$
 A_{t+1}=\sum_{j=1}^{t} w_j \iota^j(B_{t+1-j})
   +\iota^{t+1}\bigl[(1-r)^t (A_0+S_0)
       +(r-q)(1-r)^{t-1} B_0+(1-(1-r)^t)R_0\bigr]
 \tag{MT4}
$$
for $t\ge1$, with $0^0=1$. In the induction the second coefficient after the initial $q$ is $q(1-r)+r-q=(1-q)r$. For $t=1$ only the $q$ term occurs outside the bracket. Thus the renewal coefficients recover the vertex law exactly.

One further cancellation concerns the bit counts. Use formal variables $x,y$ for bits $1,0$ and let
$$
 T=\begin{pmatrix} xD+yE & xy(X-DE)\\ 1&0\end{pmatrix}.
$$
The sum of all marked word weights at length $N$ with bit counts indicated by $x,y$ is $\operatorname{tr}(T^N)$. To see this, the second block can occur only between two first blocks, giving a dimer $10$ with matrix $xy(X-DE)$. All other choices are single bits. For each binary word these options amount to choosing a subset of its disjoint $10$ positions for dimers, retaining $DE$ for every other $10$. Summation replaces each $DE$ by $X$. The trace handles the labeled cyclic boundary without choosing a new origin. Block elimination gives the exact identity
$$
 \det(1-T)=\det\big((1-yE)(1-xD)-xyR\big).
 \tag{MT5}
$$
In particular deleting $R$ just because (MT2) embeds it into a smaller fraction of the matrix space would be unjustified. Its contribution to the determinant could survive.

For a finite check run `python3 results/search/marked.py` from the workspace. It uses exact rational arithmetic with noncommuting matrices, compares every marked output weight to direct one-tick enumeration, and checks (MT2) for $R$. The missing issues include control as the order doubles, an infinite stationary spatial law, the central limit theorem and identification with a directional Busemann process.
