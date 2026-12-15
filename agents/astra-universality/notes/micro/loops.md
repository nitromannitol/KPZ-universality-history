# Moving a translation through independent rows

Let the model use rows $1,\ldots,N$ with independent random entries in each row, identically distributed over columns $i\in\mathbb Z$ in that row. Measure outputs $H_j$ at the top and take a deterministic lower boundary. At cut $r$ between rows $r,r+1$ use the gluing from upper stations to lower stations
$$
 x\mapsto x+{\bf1}_{x\ge i}.
$$
The continuous version uses the same formula on real stations. Allow the downward and upward uses of a link if the model has both. Centering at an output is always evaluated at its fixed original position. Write $Z_{r,i}$ for the vector of outputs. At cut zero the gluing means evaluating the initial profile at the shifted positions, and at cut $N$ it gives the motion of the output profile, adding the appropriate deterministic linear part back if needed. Use no change of toll on the links. In particular a zero-cost circuit remains possible in an undirected graph without introducing a negative cycle.

**Proved.** There is an exact identity for expectations of line integrals on the outputs, with terms from a single cell. It needs no Markov property of individual profiles. For the geometric assertion below, require translation equivariance of the row rules. Suppose that outside a bounded neighborhood of the vertical line at $i$ a row can be translated with its random entries and incident ports on the right, unchanged on the left. This holds for local edges by translating the stations themselves. For rules permitting arbitrary jumps it requires the possibility of cutting the trajectories on this line and treating the intervening piece as part of the neighborhood. All sums can first be taken over finite ranges, retaining the two end terms. The identity assumes integrability of its finite list of terms.

The idea of moving a translation along a seam is in the unified manuscript, Proposition M9.1. The following version uses exchangeability of the random entries and a choice of interpolation applicable at both temperatures.

## Proof

**Proved.** Given vertices $X^a$ in the space of scores, use on an edge or a triangle the interpolation
$$
 X(t)=\mathcal A_a(X^a+\log t_a)-\mathcal A_a(\log t_a),\qquad t_a\ge0,\qquad \sum t_a=1.
$$
Here $\mathcal A$ means maximum or log sum of exponentials, computed coordinate by coordinate, with $\log 0=-\infty$. Write $L(X,Y)$ for the integral of a fixed continuously differentiable one-form on this edge directed from $X$ to $Y$. Each coordinate is monotone between the two ends and the integral reverses sign on interchanging the ends. In the maximum case, subdivide the simplex by the largest $t_a$ and by the maximizing coordinates. The maps are piecewise smooth and Lipschitz since each used $t_a$ is bounded below by a positive number depending on the finitely many vertex differences.

At cut $r$ write $I_r=\sum_i\mathbb E L(Z_{r,i+1},Z_{r,i})$. Fix row $r+1$ and let superscript $i$ mean replace its entries by $\eta'_j=\eta_{j+{\bf1}_{j\ge i}}$ throughout, keeping the other rows intact. Write $X_i=Z_{r,i}^{i}$, $Y_i=Z_{r+1,i}$, $U_i=Z_{r,i}^{i+1}$. For each $i$ form the oriented loop
$$
 X_{i+1},\quad U_i,\quad X_i,\quad Y_i,\quad Y_{i+1},\quad X_{i+1}.
 \tag{Lo1}
$$
The first edge has the expected integral of the $i$ term in $I_r$. On the second edge, the two arrays with superscripts $i$ and $i+1$ differ at entry $i$ only, where the alternatives are independent of one another and of all used other entries. Its expected integral vanishes by antisymmetry. The fourth edge gives minus the $i$ term of $I_{r+1}$. The other two edges telescope exactly. Thus on $a\le i\le b$ the sum of expected loop integrals equals
$$
 I_r-I_{r+1}+\mathbb E L(X_a,Y_a)-\mathbb E L(X_{b+1},Y_{b+1}).
$$
At either infinite end where the entire row is unchanged or translated, $X_i$ and $Y_i$ agree after relabeling the intermediate row on the part that can affect the observations. Passing to the infinite interval requires vanishing end terms and convergence of the sum. These are separate localization issues.

**Proved.** In (Lo1) map the intermediate row in $X_i$ to the row of $Y_i$ by the shift at $i$. All other rows have their same coordinates in both graphs. The interface with the preceding row now agrees with the ordinary interface in $Y_i$ away from the cut column. Above, the shifted intermediate row also agrees with the shifted gluing in $Y_i$. Thus all five experiments are identical outside a single neighborhood in the same chart. In the third experiment $U_i$ the row noise differs at just one cell from the mapped one. This argument is independent of the number of returns a route makes to the gluing. The comparison with an ordinary graph without a gluing is a separate question.

**Proved.** Fill the loop by three oriented triangles from one vertex. For a one-form $f\,dX_j$, Stokes' formula uses the sum of $\partial_k f$ times the projected area element on $(X_k,X_j)$. If the ranges of those two coordinates at the loop vertices are at most $B$, the absolute projected area per triangle counted with multiplicity is at most $6B^2$. For the sum, exponentiating both coordinates gives an affine map of the simplex, of rank two and injective or with vanishing area. For the maximum, fix the index $a$ with largest $t_a$. In the two logarithmic ratios to this index, each output is the maximum of a constant and two affine functions with gradients the two coordinate vectors. A nonzero determinant requires the two distinct coordinate vectors, giving at most six injective pieces over the three choices of $a$. These computations also prove the formula for the piecewise smooth maximum interpolation by cancellation of shared edges.

## Which paths are necessary

**Proved.** Suppose the five experiments agree outside a patch and an output can be written as
$$
 X^a_j=\mathcal A\left(A_j,\ \big(P^a_s+K_{sj}\big)_{s\in S}\right).
 \tag{Lo2}
$$
The first term means avoidance and the others label the last exits from the patch. A supremum can replace a maximum when attained. A logarithmic sum here is over a finite list. The representation follows by cutting at the last exit, with unrestricted histories to its port and exterior suffixes. In the maximum problem one may use walks with repetitions when every closed walk has nonpositive score. A common boundary and unchanged avoiders are essential.

The interpolation has precisely the same expression with $P^a_s$ replaced by $P_s(t)$ under the same interpolation, and with the $A_j$ unchanged. For maxima with finite exit sets, at almost every parameter with nonzero projected area the two winning histories therefore use two exits whose parameter gradients are distinct and nonzero. The suffixes must be disjoint. Indeed splicing at an intersection cannot improve either option, hence gives equality in both. This is a tie with distinct gradients on at least one observation, excluded almost everywhere by piecewise smoothness. This argument uses an exterior graph on which the spliced walks are admissible. For an infinite list the same reasoning applies when the two branches have distinct vertex gradients for the interpolated totals, there are finitely many interpolation vertices, and the pure totals for each of these vertices attain their optima.

For sums on an acyclic graph write the two unnormalized outputs as the fixed avoiding weights plus linear combinations of $e^{P_s^a}$ with coefficients $e^{K_{sj}}$. Their two derivatives before taking logarithms are sums over exits of the same derivatives of prefix weights, with these two coefficient vectors. In the determinant, the coefficient for $s,s'$ is the corresponding two by two minor of the exterior matrix. Its absolute value is at most the sum of the weights of disjoint exterior pairs in the two orders. Exchange tails at their first meeting to cancel all other terms. This avoids charging a shared exterior path once in each order.

**Open in this note.** Quantitative counts, equality of loop weights after changing exterior data, the treatment of the two boundary cuts, and the spatial variance lower estimate for a generic rule remain to be derived. A straight segment in score coordinates would not give (Lo2) under interpolation. For example, $X_1=\max(0,P)$ and $X_2=\max(0,P-1)$ at $P=0,1,2$ give a triangle of area $1/2$ under straight segments despite having only one exit.

