/* Exponential FPP on Z^2 with i.i.d. Exp(1) EDGE weights: point-to-point passage
   time T(0, n e1), computed by Dijkstra restricted to the box
   [-h, n+h] x [-h, h]. Restriction can only increase T; h is chosen as a
   multiple of n^{2/3} and its effect is checked separately.
   Usage: fpp_exp n h nsamples seed outfile */
#include <stdio.h>
#include <stdlib.h>
#include "rng.h"
typedef struct { double d; int v; } item;
static item *heap; static long hsz;
static inline void push(double d, int v) {
    long i = hsz++;
    while (i > 0) { long p = (i - 1) / 2; if (heap[p].d <= d) break; heap[i] = heap[p]; i = p; }
    heap[i].d = d; heap[i].v = v;
}
static inline item pop(void) {
    item top = heap[0], last = heap[--hsz]; long i = 0;
    for (;;) {
        long c = 2 * i + 1; if (c >= hsz) break;
        if (c + 1 < hsz && heap[c + 1].d < heap[c].d) c++;
        if (heap[c].d >= last.d) break;
        heap[i] = heap[c]; i = c;
    }
    heap[i] = last; return top;
}
int main(int argc, char **argv) {
    if (argc != 6) { fprintf(stderr, "usage: %s n h nsamples seed outfile\n", argv[0]); return 1; }
    int n = atoi(argv[1]), h = atoi(argv[2]); long ns = atol(argv[3]);
    seed_rng(strtoull(argv[4], 0, 10));
    int W = n + 2 * h + 1, H = 2 * h + 1; long V = (long)W * H;
    double *ew = malloc(V * sizeof(double)); /* edge (x,y)-(x+1,y) */
    double *nw = malloc(V * sizeof(double)); /* edge (x,y)-(x,y+1) */
    double *dist = malloc(V * sizeof(double)); char *done = malloc(V);
    heap = malloc(4 * V * sizeof(item));
    double *out = malloc(ns * sizeof(double));
    int src = h * W + h, tgt = h * W + (h + n);   /* index = y*W + x */
    for (long s = 0; s < ns; s++) {
        for (long v = 0; v < V; v++) { ew[v] = exp_rv(); nw[v] = exp_rv(); dist[v] = 1e300; done[v] = 0; }
        hsz = 0; dist[src] = 0.0; push(0.0, src);
        while (hsz) {
            item it = pop(); int v = it.v;
            if (done[v]) continue;
            done[v] = 1;
            if (v == tgt) break;
            int x = v % W, y = v / W; double d = it.d, nd;
            if (x + 1 < W && !done[v + 1] && (nd = d + ew[v]) < dist[v + 1]) { dist[v + 1] = nd; push(nd, v + 1); }
            if (x > 0     && !done[v - 1] && (nd = d + ew[v - 1]) < dist[v - 1]) { dist[v - 1] = nd; push(nd, v - 1); }
            if (y + 1 < H && !done[v + W] && (nd = d + nw[v]) < dist[v + W]) { dist[v + W] = nd; push(nd, v + W); }
            if (y > 0     && !done[v - W] && (nd = d + nw[v - W]) < dist[v - W]) { dist[v - W] = nd; push(nd, v - W); }
        }
        out[s] = dist[tgt];
    }
    FILE *f = fopen(argv[5], "wb"); fwrite(out, sizeof(double), ns, f); fclose(f);
    return 0;
}
