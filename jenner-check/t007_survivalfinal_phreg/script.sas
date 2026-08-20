/* Mock survival-cohort data, shaped like the whas500 columns
   survivalfinal.sas reads from a local .sas7bdat path that isn't
   available here (id, age, gender, hr, sysbp, bmi, chf, lenfol, fstat). */
data heart;
input id age gender hr sysbp bmi chf lenfol fstat;
datalines;
1 65 0 89 152 25.4 0 2178 0
2 88 1 84 120 24.0 0 2172 0
3 77 0 83 147 22.1 1 351  1
4 81 1 65 123 26.6 0 2183 0
5 78 0 74 116 24.4 0 1210 0
6 82 1 100 132 22.9 1 2015 0
7 66 0 88 130 25.4 0 1990 0
8 81 1 70 143 25.9 0 280  1
9 52 0 100 154 23.2 1 995  1
10 82 1 100 149 23.9 0 2201 0
11 61 0 87 106 28.5 0 2189 0
12 71 1 68 156 27.5 0 273  1
13 75 0 100 106 21.6 1 2210 0
14 63 1 95 121 32.9 0 2154 0
15 76 0 79 118 27.5 1 502  1
16 82 1 60 122 22.3 0 2183 0
17 63 0 108 130 27.5 1 158  1
18 60 1 84 152 30.6 0 2186 0
19 84 0 76 121 24.4 1 350  1
20 66 1 89 128 26.4 0 2172 0
run;

*1.i;
proc print data=heart;
run;

*1.ii;
proc univariate data = heart(where=(fstat=1));
var lenfol;
cdfplot lenfol;
run;

proc corr data = heart plots(maxpoints=none)=matrix(histogram);
var lenfol id age gender hr sysbp bmi chf;
run;

*1.iii & 1.iv;
proc lifetest data=heart(where=(fstat=1)) plots=survival(atrisk);
time lenfol*fstat(0);
run;

*2.i;
proc phreg data = heart plots(overlay)=(survival);
model lenfol*fstat(0) = id age gender hr sysbp bmi chf;
run;

*2.ii;
Proc phreg data=heart;
model lenfol*fstat(0)=id age gender hr sysbp bmi chf/rl;
baseline out=a survival=s;
run;
