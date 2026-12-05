Numerical. Rows show comparisons exceeding three estimated standard errors. The flat and rough starts here have independent future environments. Late minus early is a paired difference within a trajectory. Size comparisons use the same physical wavelength and include bands ending at or below one quarter of the smaller ring. S is normalized spectral power, D is its octave gain, and K is the direct lag contrast. Dlarge is the mean gain from wavelength band 512 through 4096. The Bernoulli variance gain is the raw window variance increase per octave from 128 to 1024 in one-site variance units. Spectral decay is the positive effective power between the same bands. A suffix of tuned denotes an adjusted tilt and one denotes the unit-tilt Bernoulli control.

| Law | Ring length | Comparison | Statistic | Difference ± one SE | Difference / SE |
|---|---|---|---|---|---|
| pareto5.5 | 8192 | flat minus rough | D256 | -0.00797 ± 0.00219 | -3.6 |
| pareto5.5 | 8192 | flat minus rough | K32-128 | -0.01260 ± 0.00169 | -7.5 |
| pareto5.5 | 8192 | flat minus rough | S256 | -0.01430 ± 0.00469 | -3.0 |
| weib0.5 | 8192 | flat minus rough | S64 | 0.00278 ± 0.00092 | 3.0 |
| exp | 8192 | flat minus rough | K16-64 | 0.00493 ± 0.00155 | 3.2 |
| exp | 8192 | late minus early | S512 | 0.02222 ± 0.00740 | 3.0 |
| ptail5_tuned | 8192 | flat minus rough | D512 | 0.01734 ± 0.00348 | 5.0 |
| ptail5_tuned | 8192 | flat minus rough | S256 | -0.00511 ± 0.00159 | -3.2 |
| ptail6_tuned | 8192 | flat minus rough | D512 | 0.01714 ± 0.00360 | 4.8 |
| pareto5.5_tuned | 8192 | flat minus rough | D512 | 0.03928 ± 0.01176 | 3.3 |
| pareto5.5_tuned | 8192 | flat minus rough | S256 | -0.01062 ± 0.00205 | -5.2 |
| pareto5.5_tuned | 8192 | late minus early | S1024 | 0.10291 ± 0.02494 | 4.1 |
| pareto6_tuned | 8192 | flat minus rough | D256 | 0.01082 ± 0.00271 | 4.0 |
| pareto6_tuned | 8192 | flat minus rough | D1024-128 | -0.09651 ± 0.00253 | -38.1 |
| pareto6_tuned | 8192 | flat minus rough | S256 | 0.00941 ± 0.00147 | 6.4 |
| weib0.5_tuned | 8192 | flat minus rough | S1024 | 0.05248 ± 0.00737 | 7.1 |
| ptail6 | 16384 | late minus early | S1024 | -0.02996 ± 0.00940 | -3.2 |
| ptail5 | 32768 | flat minus rough | S4096 | -0.12758 ± 0.02278 | -5.6 |
| ptail5 | 32768 | flat minus rough | Dlarge | -0.03965 ± 0.00540 | -7.3 |
| ptail5 | 32768 minus 16384 | matched wavelength | S1024 | 0.01330 ± 0.00412 | 3.2 |
| bern0.6 | 4096 | late minus early | variance_gain | 1.61994 ± 0.40464 | 4.0 |
| bern0.68 | 4096 | late minus early | spectral_decay | 0.00837 ± 0.00240 | 3.5 |
| bern0.7 | 8192 minus 4096 | matched wavelength | S64 | -0.00055 ± 0.00006 | -9.9 |
| bern0.7 | 8192 minus 4096 | matched wavelength | S128 | -0.00052 ± 0.00014 | -3.7 |
| bern0.7 | 8192 minus 4096 | matched wavelength | S256 | -0.00037 ± 0.00010 | -3.7 |
| bern0.7025 | 8192 | flat minus rough | spectral_decay | -0.02319 ± 0.00766 | -3.0 |
| bern0.7025 | 8192 | flat minus rough | S64 | -0.00032 ± 0.00008 | -3.8 |
| bern0.70548522 | 8192 | flat minus rough | S256 | -0.00017 ± 0.00005 | -3.5 |
| bern0.70548522 | 8192 | late minus early | S1024 | -0.00066 ± 0.00010 | -6.5 |
| bern0.70548522 | 8192 | late minus early | low | -0.00060 ± 0.00006 | -9.2 |
| bern0.70548522 | 8192 | late minus early | spectral_decay | 0.06018 ± 0.00895 | 6.7 |
| bern0.72 | 8192 | flat minus rough | low | 0.0000020 ± 0.0000004 | 4.9 |
| bern0.72 | 8192 | flat minus rough | S64 | 0.00006 ± 0.00001 | 9.4 |
| bern0.72 | 8192 | flat minus rough | S512 | 0.00002 ± 0.00001 | 3.5 |
| bern0.7045_one | 8192 | flat minus rough | intercept | 0.00085 ± 0.00021 | 4.0 |
| bern0.7045_one | 8192 | flat minus rough | variance_gain | 0.16934 ± 0.04368 | 3.9 |
| bern0.7045_one | 8192 | flat minus rough | S128 | 0.00031 ± 0.00008 | 3.7 |
| bern0.70548522 | 16384 minus 8192 | matched wavelength | S64 | -0.00017 ± 0.00005 | -3.3 |
| bern0.70548522 | 16384 minus 8192 | matched wavelength | S128 | -0.00023 ± 0.00007 | -3.4 |
| bern0.7045 | 16384 | flat minus rough | intercept | -0.00123 ± 0.00021 | -5.8 |
| bern0.7045 | 16384 | flat minus rough | variance_gain | -0.21565 ± 0.04619 | -4.7 |
| bern0.7045 | 16384 | flat minus rough | S2048 | -0.00090 ± 0.00024 | -3.8 |
| bern0.7045 | 16384 | late minus early | S512 | 0.00024 ± 0.00006 | 3.9 |
| bern0.7045 | 16384 minus 8192 | matched wavelength | S64 | -0.00036 ± 0.00009 | -3.8 |
| bern0.7045 | 16384 minus 8192 | matched wavelength | S128 | -0.00028 ± 0.00008 | -3.4 |
