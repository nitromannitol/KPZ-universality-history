# Finite observations for deciding which sign inequalities to test

**Numerical, no inference to the stationary law.** I tested whether the sign of a covariance extends to all threshold events, as would be useful in a blocking argument. The Bernoulli and two geometric-tail cases were selected to contrast a decreasing and an increasing ratio of successive atom probabilities. In the first check I expected different signs for those two classes. I then changed the code to form actual horizontal neighbors rather than parallel horizontal edges on a common antidiagonal.

The experiment uses a ring of 2048 heights, with signed differences $D_j$ initially zero and independent weights with $\mathbb P(W=0)=1-p$, $\mathbb P(W=k)=p(1-q)q^{k-1}$ for integers $k\geq1$. At each step form $H_j=W_j+D_j^+$ and $V_j=W_j+(-D_j)^+$, then set $D_j=H_j-V_{j+1}$ simultaneously, with cyclic indexing. These are the antidiagonal height updates for a flat starting line. For a horizontal edge at $j$ and update $t$, the horizontal edge $k$ steps farther east is at $j+k$ and update $t-k$. The statistics take all sites and every second update starting after the first quarter, over 20,000 updates in total. There are no error bars or bound on the approach to the infinite stationary law.

Reproduce [the raw output](signs.txt) from this workspace with

~~~sh
mkdir -p .work
g++ -std=c++17 -O3 results/search/signs.cpp -o .work/signs
for x in '0.4 0' '0.1 0.4' '0.8 0.3'
do
    .work/signs $x 20000
done
~~~

The four covariance lines are for $H,H$ horizontally, $V,H$ horizontally, $D,D$ on the same antidiagonal, and $H,V$ horizontally, at separations $0,1,2,3,4,8,16,32,64,128$. The indicator covariance matrices use the event of meeting or exceeding the threshold, and report the result times 1000. Matrix 0 uses two consecutive horizontal gaps with thresholds 1 through 5. Matrix 1 uses the two outgoing gaps at one vertex with the same thresholds. Matrix 2 uses successive signed differences on one antidiagonal with thresholds $-2,-1,0,1,2$.

The adjacent horizontal estimates in matrix 0 have one sign for each sampled parameter pair. For $(p,q)=(0.4,0)$ the threshold-1 covariance is about $-0.021$. For this same pair the signed differences have both signs in matrix 2. For $(0.1,0.4)$ the estimates in matrix 0 are positive. Even an exact sign statement at these thresholds would leave both the long-block estimates and the limiting variance to prove.
