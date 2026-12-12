# Finite queue diagnostic for the uncentered product in CK5

This is an experiment. It does not prove a power, identify the direction in the problem, or give a counterexample to (CK5). It is a reason to investigate signed cancellation.

In [cost.cpp](cost.cpp) each row of a periodic queue has new independent services $W_i$. The base horizontal profile $A_i$ starts flat with mean $\mu$. In reverse cyclic order apply
$$
 R_i=(H_{i+1}-A_i)^+,\quad D_i=(A_i-H_{i+1})^+,\quad
 H_i=W_i+R_i,\quad A_i'=W_i+D_i\,.
$$
A preliminary pass computes the workload entering the row with periodic boundary conditions. Each sampled row has total service below $n(\mu-q)$, as checked in the code. A single pass starting with workload zero computes the periodic entering workload because the total drift is negative and all workloads are nonnegative. The upper and lower profiles are indexed by a continuous shift of total horizontal mass in $[0,nq]$ from the base. Each starts with a random permutation of $n$ changes of mass $q$ at individual sites. Each change is interpolated linearly. A positive infinitesimal change passes left through sites with $R_i>0$, reducing the workload there, and stops at the first site with $R_i=0$. A negative change passes through sites with $D_i=0$ and consumes a positive $D_i$ at the first available site. Thus each infinitesimal change has a single new location. Larger changes split into pieces when necessary.

Every tenth row after the burn-in, for every $i$ and $2\le j<\min(512,n/4)$, the code measures the negative charge received at $i$ before the first negative charge anywhere in $(i-j,i)$, and the positive charge received at $i-j$ before the first positive charge anywhere in that interval. These two nonnegative numbers are finite queue analogues of $U_j,V_j$ in (CK3), using continuous changes with no simultaneous jumps. The output averages over positions, sampled rows and distances in one dyadic interval. Its final column is the sum over distances of the mean product. Rows and positions are dependent. No error bars or limit comparisons have been established.

The commands run from this directory were

```sh
g++ -O3 -std=c++17 cost.cpp -o cost
./cost unif 1024 0.8 0.18 3000 5000 78131 > cost-u1.txt
./cost unif 4096 0.8 0.18 20000 10000 17731 > cost-u4.txt
./cost unif 2048 1.2 0.5 15000 8000 78912 > cost-us.txt
./cost exp 2048 2.0 0.75 15000 8000 14862 > cost-e2.txt
```

For [uniform services with $n=4096$](cost-u4.txt), the dyadic sums at $r=32,64,128,256$ are $0.324,0.320,0.304,0.258$. Compare the scale $r^{-1+\gamma}$ needed in (CK5). There is little decay in this range. The smaller [uniform run](cost-u1.txt), [larger mean](cost-us.txt) and [exponential control](cost-e2.txt) also show slow decay before the finite-ring upper cutoff. The means are chosen for exploration only. These uncentered products can be large relative to signed covariances.
