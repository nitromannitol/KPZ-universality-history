/* Validate the nonexponential samplers used in the ring experiments. */
#include <stdio.h>
#include "rng_zig.h"

static int check(int law, double shape, int index) {
    const int samples = 2000000;
    const double u = log(50.);
    double cut[3] = { u, 2.*u, 3.*u }, probability[3];
    int count[3] = { 0 };
    model = law;
    par_a = law == M_PARETO ? -1./shape : shape;
    seed_rng((uint64_t)(910071+index)); zigset();
    for (int j=0; j<3; j++) {
        if (law == M_PTAIL) probability[j] = .02 * pow(j+1., -shape);
        else if (law == M_PARETO) { cut[j] = j+2.; probability[j] = pow(cut[j], -shape); }
        else { cut[j] = (j+1.)*(j+1.); probability[j] = exp(-(j+1.)); }
    }
    for (int i=0; i<samples; i++) {
        double w = draw();
        for (int j=0; j<3; j++) count[j] += w>cut[j];
    }
    int failed=0;
    for (int j=0; j<3; j++) {
        double p = probability[j], z=(count[j]-samples*p)/sqrt(samples*p*(1.-p));
        printf("%s %.1f threshold %.5f hits %d expected %.3f z %.3f\n",
            law==M_PTAIL?"ptail":(law==M_PARETO?"pareto":"weib-power"),shape,cut[j],count[j],samples*p,z);
        failed |= fabs(z)>5.;
    }
    return failed;
}

int main(void) {
    int bad=check(M_PTAIL,5.,0);
    bad |= check(M_PTAIL,6.,1);
    bad |= check(M_PARETO,5.5,2);
    bad |= check(M_PARETO,6.,3);
    bad |= check(M_WEIB,2.,4);
    return bad;
}
