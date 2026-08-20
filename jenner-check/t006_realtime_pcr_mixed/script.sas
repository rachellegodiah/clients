/* Mock qPCR data, shaped to match the columns realtime (1).sas reads via
   PROC IMPORT (ct, rna) -- the original script imports this from a local
   CSV path that isn't available here. */
data rt;
input ct rna;
datalines;
23.71 8300
23.50 8300
23.23 8300
25.96 1660
26.25 1660
26.10 1660
24.10 4000
24.55 4000
27.02 830
27.30 830
run;

*create new variable, lRNA (logRNA), from beginning RNA concentration;

data rt2;
set rt;
lrna=log(rna)/log(10);
Proc print data=rt2;
run;


*Estimation of PCR Efficiency for Each Gene and Sample Combination-
 Obtaining fixed effects equation for CT;

Proc mixed Data= rt2;
Model Ct=lrna /Cl Alpha=0.05;
Run;

Proc Glm Data=rt2 Order=Data;
Model Ct = lrna;
Run;

Proc mixed Data=rt2 Order=Data;
model Ct = lrna /CL solution Alpha=0.05;
Run;



*Estimation of TargetRNA after obtaining fixed effects equation;

data target;
input ct;
datalines;
31.94
32.16
31.41
30.759
31.02
32.44
;
run;

data targetrna;
set target;
top =(ct-40.72844);
bottom=(-4.203);
targetrna= 10**(top/bottom);
run;

proc print data=targetrna;
run;


*Calculating average Ct values for CT fixed effects equation;

Data av;
input sample $1-2 ct 4-8;
datalines;
c1 23.71
c1 23.50
c1 23.23
c2 25.96
c2 26.25
c2 26.10
;
run;

proc print data=av;
run;

ods excel file="./output/ctav.csv";

proc means data=av;
var ct;
class sample;
output out=s mean=avg;
run;

ods excel close;

*Inputing RNA, log RNA;

data rtav;
input sample $1-2 ct 4-8;
datalines;
c1 23.48
c2 26.10
;
run;

data rtav1;
set rtav;
if sample= 'c1' then rna='8300';
if sample='c2' then rna='1660';
lrna=log(rna)/log(10);
run;

proc print data= rtav1;
run;
