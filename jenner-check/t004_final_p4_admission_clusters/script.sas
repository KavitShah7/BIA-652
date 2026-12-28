data admission;
  input admit gre gpa rank;
datalines;
1 600 3.56 4
1 600 2.9 1
1 400 3.56 1
1 600 3.27 2
0 800 2.82 2
1 600 3.76 2
0 800 3.48 2
0 700 2.64 2
0 700 3.16 4
1 700 3.41 4
1 300 3.17 1
0 200 2.81 1
1 500 3.64 1
0 300 3.1 3
1 800 3.09 4
1 200 2.85 4
1 200 3.07 1
0 400 3.08 1
0 300 3.11 4
0 800 3.89 3
0 800 2.71 3
1 200 3.04 2
1 700 3.1 1
0 200 3.54 2
0 400 3.78 3
1 400 3.18 4
0 700 2.51 4
1 700 2.57 4
1 400 2.7 1
0 800 3.65 4
1 800 3.25 3
0 700 3.18 2
0 300 3.54 2
0 700 3.96 4
1 300 2.87 4
0 600 2.92 3
0 700 3.27 3
0 200 3.13 3
1 400 2.83 1
1 500 2.69 2
;
run;

*  Hierarchical clustering methodology;
proc cluster data = admission outtree = Tree method = AVERAGE;
var gre gpa;
run;

proc tree data = Tree noprint ncl=2 out=H_cluster;
run;

* k-means  clustering methodology;
proc fastclus data=admission out=k_meanscluster maxclusters=2 ;
var gre gpa;
run;
