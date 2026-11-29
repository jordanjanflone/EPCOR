options obs=100; /* cap input rows for the captured run */

/* Sample annual-impact data standing in for the saved scenario database the script reads */
libname rc ".";

data rc.annual_impacts_scenario1;
  length district $4 meter_size $8;
  input premise_id district $ meter_size $ proposed_br_rev rev_diff pct_diff;
  meter_size = translate(meter_size, ' ', '_');
  datalines;
1 AF 5/8 275.62 18.54 0.0721
2 AF 5/8 348.75 32.27 0.1020
3 AF 5/8 359.40 -72.17 -0.1672
4 AF 5/8 190.03 34.11 0.2187
5 AF 5/8 244.62 -22.09 -0.0828
6 AF 3/4 619.05 21.01 0.0351
7 AF 3/4 546.50 20.10 0.0382
8 AF 3/4 383.02 -54.56 -0.1247
9 AF 3/4 537.65 101.96 0.2340
10 AF 3/4 451.20 65.76 0.1706
11 AF 1 376.18 -75.95 -0.1680
12 AF 1 538.14 46.93 0.0955
13 AF 1 232.88 -52.69 -0.1845
14 AF 1 559.11 19.62 0.0364
15 AF 1 586.82 113.35 0.2394
16 SC 5/8 594.17 122.81 0.2605
17 SC 5/8 393.43 65.70 0.2005
18 SC 5/8 443.83 93.75 0.2678
19 SC 5/8 462.97 -82.52 -0.1513
20 SC 5/8 191.86 -19.32 -0.0915
21 SC 3/4 595.03 10.57 0.0181
22 SC 3/4 410.61 -21.38 -0.0495
23 SC 3/4 375.59 -2.67 -0.0071
24 SC 3/4 336.40 28.49 0.0925
25 SC 3/4 517.01 104.10 0.2521
26 SC 1 577.73 120.84 0.2645
27 SC 1 693.58 158.20 0.2955
28 SC 1 398.52 -53.55 -0.1185
29 SC 1 688.97 151.68 0.2823
30 SC 1 604.22 47.11 0.0846
;
run;
